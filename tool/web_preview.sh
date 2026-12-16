#!/usr/bin/env bash
# ============================================================================
# 子午中医 App · Web 实时预览管理脚本
#
# 服务器无 GUI / 无 KVM，无法跑 Android 模拟器或 Waydroid。
# 采用「flutter build web --release + python 静态服务器」方案：
#   - 不依赖 Dart Debug Chrome 扩展，手机/电脑浏览器直接打开
#   - 构建产物是纯静态文件，HTTP 服务常驻，改代码后重新 build 再刷新页面即可
#
# 关键点：用 `setsid` 让 python 进程脱离当前 shell 的进程组，
#        否则 SSH / 终端会话一结束，进程会被系统回收（8080 端口时开时关）。
#
# 用法：
#   ./tool/web_preview.sh start     启动预览服务（80 + 8080 双端口）
#   ./tool/web_preview.sh stop      停止预览服务
#   ./tool/web_preview.sh restart   重启预览服务（stop + start）
#   ./tool/web_preview.sh status    查看服务与端口状态
#   ./tool/web_preview.sh rebuild   重新构建 web（约 50s）并确保服务在跑
#   ./tool/web_preview.sh build     仅构建 web
#   ./tool/web_preview.sh logs      看最近日志
#
# 首次使用前请确认 Flutter 在 PATH 中：
#   export PATH=/home/ubuntu/flutter/bin:$PATH
# ============================================================================
set -u

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
WEB_DIR="$PROJECT_DIR/build/web"
FLUTTER_BIN="${FLUTTER_BIN:-/home/ubuntu/flutter/bin/flutter}"
LOG_8080="/tmp/tcm_web_8080.log"
LOG_80="/tmp/tcm_web_80.log"

color() { printf "\033[%sm%s\033[0m\n" "$1" "$2"; }
info()  { color "0;36" "$*"; }
ok()    { color "0;32" "✅ $*"; }
err()   { color "0;31" "❌ $*"; }

port_listening() {
  # 端口是否在监听（不依赖 pid，80 端口由 root 启动时普通用户看不到 pid）
  ss -tln 2>/dev/null | grep -qE "[:.]$1 "
}

port_pids() {
  # 输出监听指定端口的 pid（80 端口需 sudo 才能看到 pid，可能为空）
  ss -tlnp 2>/dev/null | grep -E "[:.]$1 " | grep -oP 'pid=\K[0-9]+' | sort -u
}

# 启动单个端口的静态服务；$1=端口 $2=日志文件
start_port() {
  local port="$1" log="$2"
  if port_listening "$port"; then
    ok "端口 $port 已在监听 (pid $(port_pids "$port" | tr '\n' ' '))"
    return 0
  fi
  if [ ! -f "$WEB_DIR/index.html" ]; then
    err "缺少 $WEB_DIR/index.html，请先执行: $0 build"
    return 1
  fi
  # setsid 脱离会话 —— 这是进程不被系统回收的关键
  # 用 --directory 指定根目录，避免 cd 子 shell 残留导致调用方管道卡住
  if [ "$port" -lt 1024 ]; then
    sudo -n setsid python3 -m http.server "$port" --bind 0.0.0.0 --directory "$WEB_DIR" \
      >> "$log" 2>&1 < /dev/null &
  else
    setsid python3 -m http.server "$port" --bind 0.0.0.0 --directory "$WEB_DIR" \
      >> "$log" 2>&1 < /dev/null &
  fi
  disown 2>/dev/null || true
  sleep 1.5
  if port_listening "$port"; then
    ok "端口 $port 已启动 (pid $(port_pids "$port" | tr '\n' ' '))"
  else
    err "端口 $port 启动失败，查看日志: $log"
    return 1
  fi
}

cmd_start() {
  cmd_build_if_needed
  info "启动 Web 预览服务..."
  start_port 8080 "$LOG_8080"
  start_port 80 "$LOG_80"
  cmd_status
}

cmd_build_if_needed() {
  if [ ! -f "$WEB_DIR/index.html" ]; then
    info "未发现构建产物，先构建 web..."
    cmd_build
  fi
}

cmd_build() {
  info "构建 Flutter Web (release)..."
  ( cd "$PROJECT_DIR" && PATH="$(dirname "$FLUTTER_BIN"):$PATH" \
      "$FLUTTER_BIN" build web --release ) || { err "构建失败"; return 1; }
  ok "构建完成: $WEB_DIR"
}

cmd_rebuild() {
  cmd_build || return 1
  start_port 8080 "$LOG_8080"
  start_port 80 "$LOG_80"
  ok "重新构建完成，手机/电脑浏览器强制刷新即可看到最新界面"
}

cmd_stop() {
  for port in 8080 80; do
    if ! port_listening "$port"; then
      info "端口 $port 未运行"
      continue
    fi
    if [ "$port" -lt 1024 ]; then
      # [h] 写法避免 pkill 匹配到自身命令行
      sudo -n pkill -9 -f "[h]ttp.server $port --bind" 2>/dev/null \
        && ok "已停止端口 $port" || err "停止端口 $port 失败（需要 sudo 权限）"
    else
      pkill -9 -f "[h]ttp.server $port --bind" 2>/dev/null \
        && ok "已停止端口 $port" || err "停止端口 $port 失败"
    fi
  done
}

cmd_restart() {
  cmd_stop
  sleep 1
  cmd_start
}

cmd_status() {
  local ip
  ip="$(curl -s --max-time 4 ifconfig.me 2>/dev/null || echo '<服务器IP>')"
  echo ""
  info "=============================================="
  info "  子午中医 · Web 预览服务状态"
  info "=============================================="
  for port in 8080 80; do
    if port_listening "$port"; then
      code="$(curl -s -o /dev/null -w '%{http_code}' --max-time 4 "http://localhost:$port/index.html")"
      pid_show="$(port_pids "$port" | tr '\n' ' ')"
      ok "端口 $port 运行中  pid=${pid_show:-?}  HTTP $code"
    else
      err "端口 $port 未运行"
    fi
  done
  echo ""
  info "  访问地址（手机/电脑浏览器，建议无痕窗口）："
  if port_listening 80; then
    printf "     http://%s/        (80 端口，推荐)\n" "$ip"
  fi
  if port_listening 8080; then
    printf "     http://%s:8080/\n" "$ip"
  fi
  echo ""
  info "  改代码后： ./tool/web_preview.sh rebuild   然后浏览器刷新"
  info "  停止服务： ./tool/web_preview.sh stop"
  echo ""
}

cmd_logs() {
  for f in "$LOG_8080" "$LOG_80"; do
    echo "--- $f ---"
    tail -n 20 "$f" 2>/dev/null || echo "(无日志)"
  done
}

case "${1:-start}" in
  start)   cmd_start ;;
  stop)    cmd_stop ;;
  restart) cmd_restart ;;
  status)  cmd_status ;;
  build)   cmd_build ;;
  rebuild) cmd_rebuild ;;
  logs)    cmd_logs ;;
  *) sed -n '2,25p' "${BASH_SOURCE[0]}" ;;
esac
