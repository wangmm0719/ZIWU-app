# 本地 Android 构建环境说明（Linux / 中国网络）

> 记录日期：2026-12-13
> 适用：在本机（Alibaba Cloud Linux 3，x86_64）本地执行 `flutter build apk --release`
> 结论：本地构建已跑通，产物 4 个 APK，通用包约 93MB。

## 一、环境位置

| 组件 | 版本 | 路径 |
|:---|:---|:---|
| Flutter SDK | 3.47.0 | `/vda/flutter` |
| Dart SDK | 3.13.0 | 随 Flutter |
| JDK | Temurin 17.0.14 | `/vda/jdk-17.0.14+7` |
| Android SDK | 36.0.0（platform 34 / build-tools 34.0.0） | `/vda/android-sdk` |
| NDK | 28.2.13676358 | `/vda/android-sdk/ndk` |

> SDK 放在 `/vda`（98G 盘）而非 `/home/user`（40G 盘），因为 Gradle 构建峰值会额外占用 1~2G，
> `/home/user` 剩余空间不足时会出现 `设备上没有空间` / `Could not add entry ... executionHistory.bin`。

环境变量已写入 `~/.bashrc`：

```bash
export FLUTTER_ROOT=/vda/flutter
export PATH="$PATH:$FLUTTER_ROOT/bin"
export JAVA_HOME=/vda/jdk-17.0.14+7
export PATH="$JAVA_HOME/bin:$PATH"
export ANDROID_HOME=/vda/android-sdk
export PATH="$ANDROID_HOME/cmdline-tools/latest/bin:$ANDROID_HOME/platform-tools:$PATH"
```

## 二、构建命令

```bash
cd /home/user/NTU/nihaixia-app
flutter build apk --release
```

产物目录：`build/app/outputs/flutter-apk/`

| 文件 | 大小 | 说明 |
|:---|:---|:---|
| `app-release.apk` | ~93MB | 通用包 |
| `app-arm64-v8a-release.apk` | ~40MB | 主流真机 |
| `app-armeabi-v7a-release.apk` | ~38MB | 旧 32 位设备 |
| `app-x86_64-release.apk` | ~42MB | 模拟器 |

## 三、五个构建阻塞点与修复（重要）

### 1. 禁止设置 `CI=true`

`android/settings.gradle.kts` 中：

```kotlin
if (System.getenv("CI") == "true") {
    google(); mavenCentral(); gradlePluginPortal()   // 给海外 GitHub Runner 用
} else {
    maven("https://maven.aliyun.com/repository/google")  // 本地走阿里云
    ...
}
```

本机访问 `maven.google.com` **不通（HTTP 000）**。一旦 `CI=true`，构建会直连 Google Maven 并长时间卡住
（表现为 Gradle daemon 无输出、build 目录无新文件）。

**修复**：本地构建不要 `export CI=true`；先 `unset CI` 再构建。

### 2. sqlite3 原生库下载被 GitHub 断连

`sqlite3` 包的 build hook 会从 GitHub Releases 下载预编译 `.so`：

```
https://github.com/simolus3/sqlite3.dart/releases/download/sqlite3-3.9.3/libsqlite3.<abi>.android.so
```

本机直连会出现 `HttpException: Connection closed before full header was received`。

**修复**：把 `~/.pub-cache/hosted/pub.flutter-io.cn/sqlite3-3.9.3/lib/src/hook/compile/description.dart`
中的 `defaultUrlPattern` 前缀替换为 gh-proxy：

```
https://gh-proxy.com/https://github.com/simolus3/sqlite3.dart/releases/download/$RELEASE_TAG/$FILENAME
```

> 注意：真实文件名是 `libsqlite3.arm64.android.so` / `libsqlite3.arm.android.so` / `libsqlite3.x64.android.so`，
> 不是 `arm64-v8a`。修改 `pub-cache` 后若执行 `flutter pub cache repair` 会被覆盖，需要重新打补丁。

验证产品包内是否包含：`unzip -l app-universal-release.apk | grep libsqlite3.so`

### 3. 磁盘空间不足

症状：`java.io.IOException: 设备上没有空间`、`Could not add entry ':app:mergeReleaseNativeLibs' to cache executionHistory.bin`。

**修复**：
- 清理 `~/.gradle/caches/modules-2`、`~/.gradle/caches/transforms-*`、项目 `build/`、`android/.gradle/`
- 清理 conda 缓存 `~/miniconda3/pkgs/*`（曾占 6.2G）
- 收缩系统日志：`journalctl --vacuum-size=500M`（释放 1.6G）
- 把 SDK 迁到 `/vda`（37G 空闲）

### 4. 构建进程被终端超时杀掉（exit code -9）

长时间构建若挂在交互终端里，终端超时会把 Flutter/Gradle 客户端杀掉，daemon 日志停在
`The daemon has started executing the build` 再无输出。

**修复**：用 `setsid` 让构建脱离当前会话，并用日志文件跟踪：

```bash
cd /home/user/NTU/nihaixia-app
setsid flutter build apk --release > /tmp/build_apk.log 2>&1 &
disown
tail -f /tmp/build_apk.log
```

### 5. Flutter SDK 迁移后 Dart 编译报 SDK 库找不到

症状：

```
Error: Error when reading '../../flutter/packages/flutter/lib/material.dart': No such file or directory
Error: 'EventChannel' isn't a type.
```

原因：`.dart_tool/package_config.json` 里仍记录旧的 SDK 绝对路径。

**修复**：

```bash
flutter clean && flutter pub get
```

验证：`python3 -c "import json;print([p['rootUri'] for p in json.load(open('.dart_tool/package_config.json'))['packages'] if p['name']=='flutter'])"`
应输出 `file:///vda/flutter/packages/flutter`。

## 四、已知非阻塞警告

- `plugins that apply Kotlin Gradle Plugin (KGP): flutter_open_chinese_convert, package_info_plus, share_plus`
  —— Flutter 未来版本会强制要求插件迁移至 Built-in Kotlin，当前不影响构建。
- `Caught exception: Already watching path: /vda/flutter/packages/flutter_tools/gradle` —— 可忽略。

## 五、三端说明

| 平台 | 本地是否可出包 | 备注 |
|:---|:---|:---|
| Android | ✅ 已验证 | 见上文 |
| Web | ✅ `flutter build web` | 线上由 `.github/workflows/build-web.yml` 自动部署 |
| iOS | ❌ | 需要 macOS + Xcode + 签名证书，本地 Linux 无法产出 IPA |
