# 子午中医 · 配色规范（Color Specification v2）

> 适用范围：Flutter App（Android / iOS / Web）、PWA 启动页、官网（docs/index.html、docs/privacy.html）、
> 设计 Token（assets/design/design-tokens.*）。
> 唯一代码来源：`lib/theme/app_colors.dart`（App）、`docs/index.html :root`（官网）。

---

## 1. 设计理念与本次改版差异

| 维度 | v1（上一版） | v2（本规范） | 差异说明 |
|------|-------------|-------------|---------|
| 主色 | 青苔橄榄绿 `#4E6B3A`（H≈95°） | **青黛蓝 `#274C77`（H≈210°）** | 色相相差约 115°，冷暖对调，视觉差异明显 |
| 辅助色 | 低饱和暖棕 `#8A6A3F` | **朱砂红 `#A63D2F`（H≈7°）** | 与主色形成近似互补的强对比，用于强调/品牌渐变 |
| 第三色 | 紫调 `#6B5B95` | **古金 `#8A6A2F`** | 用于收藏、金色徽章等强调层 |
| 背景 | 暖米白 `#F7F5EE` | **冷瓷白 `#F5F7FA`** | 明度相近但色温由暖转冷，整体气质更清雅克制 |
| 暗色背景 | 墨绿黑 `#14170F` | **墨蓝黑 `#0F141B`** | 冷调夜空蓝黑，与主色同色系 |
| 中性文字 | 暖墨 `#22261D` | **蓝墨 `#17202B`** | 冷墨色，与瓷白背景保持 15:1 以上对比 |

**配色美学原则**：主色（蓝）+ 辅助色（朱砂红）构成冷暖互补；背景/表面/容器采用同冷调低饱和中性色形成
3 级层次（背景 → 表面 → 容器）；功能色（红/琥珀/绿/青）各自独立色相，避免与主色混淆；
整体饱和度控制在 40%~55%，明度按 50% / 95% / 12% 分布，满足"高级感"所需的色彩层次。

---

## 2. 核心色板（Token）

### 2.1 日间模式（Light）

| Token | HEX | RGB | 应用场景 |
|-------|-----|-----|---------|
| `primary` | `#274C77` | 39,76,119 | 主按钮底色、选中态、链接、图标高亮、Tab 指示器、进度条 |
| `onPrimary` | `#FFFFFF` | 255,255,255 | 主色上的文字/图标（按钮、FAB、徽章） |
| `primaryHover` | `#1F3E63` | 31,62,99 | 主按钮 hover / focus 状态 |
| `primaryPressed` | `#18314F` | 24,49,79 | 主按钮按下 / 激活状态 |
| `primaryDisabled` | `#BFC9D6` | 191,201,214 | 禁用按钮底色、禁用控件填充 |
| `onPrimaryDisabled` | `#3E4B5C` | 62,75,92 | 禁用按钮文字（对比度 5.3:1） |
| `primaryContainer` | `#D8E4F3` | 216,228,243 | 选中行背景、信息卡片、Chip 选中底色、高亮块 |
| `onPrimaryContainer` | `#10233D` | 16,35,61 | primaryContainer 上的文字/图标 |
| `secondary`（朱砂） | `#A63D2F` | 166,61,47 | 强调按钮/徽章、品牌渐变终点、提醒性强调 |
| `secondaryContainer` | `#F7DDD7` | 247,221,215 | 次级标签/分类徽章底色（如病名标签） |
| `onSecondaryContainer` | `#3D150F` | 61,21,15 | secondaryContainer 上的文字 |
| `tertiary`（古金） | `#8A6A2F` | 138,106,47 | 收藏、等级、点缀性图标 |
| `tertiaryContainer` | `#F3E2BE` | 243,226,190 | 金色强调块底色 |
| `background` | `#F5F7FA` | 245,247,250 | 页面底色（Scaffold） |
| `surface` | `#FFFFFF` | 255,255,255 | 卡片、对话框、BottomSheet、输入框底色 |
| `surfaceContainerLow` | `#EEF2F7` | 238,242,247 | 次级容器、搜索框底、分组背景 |
| `surfaceContainerHighest` | `#E3E9F1` | 227,233,241 | 引用块、代码块、填充型控件 |
| `surfaceHover` | `#EFF3F9` | 239,243,249 | 列表项/卡片 hover、菜单 hover 背景 |
| `surfacePressed` | `#E2EAF5` | 226,234,245 | 列表项/卡片按下、激活态背景 |
| `onSurface` | `#17202B` | 23,32,43 | 正文主文字、标题、图标 |
| `onSurfaceVariant` | `#556070` | 85,96,112 | 次级说明文字、标签、占位符、非激活图标 |
| `outline` | `#7C8898` | 124,136,152 | 输入框描边（聚焦前）、图标弱描边、分隔线强调 |
| `outlineVariant` | `#CDD5E0` | 205,213,224 | 卡片边框、分割线、输入框默认边框 |

### 2.2 夜间模式（Dark）

| Token | HEX | RGB | 应用场景 |
|-------|-----|-----|---------|
| `primary` | `#8FB4E8` | 143,180,232 | 主按钮底色、选中态、链接、图标高亮 |
| `onPrimary` | `#0E2140` | 14,33,64 | 主色上的文字/图标（按钮、FAB） |
| `primaryHover` | `#A3C4F0` | 163,196,240 | 主按钮 hover / focus |
| `primaryPressed` | `#B8D2F5` | 184,210,245 | 主按钮 pressed |
| `primaryDisabled` | `#3E4E63` | 62,78,99 | 禁用按钮底色 |
| `onPrimaryDisabled` | `#B4C2D2` | 180,194,210 | 禁用按钮文字 |
| `primaryContainer` | `#1E3A5F` | 30,58,95 | 选中行背景、信息卡片、Chip 选中底色 |
| `onPrimaryContainer` | `#D6E4F7` | 214,228,247 | primaryContainer 上的文字 |
| `secondary`（朱砂） | `#E6A79B` | 230,167,155 | 强调色、品牌渐变终点 |
| `secondaryContainer` | `#5C241C` | 92,36,28 | 次级标签底色 |
| `onSecondaryContainer` | `#F9DDD7` | 249,221,215 | 标签文字 |
| `tertiary`（古金） | `#D9B978` | 217,185,120 | 收藏/强调图标 |
| `tertiaryContainer` | `#4F3B12` | 79,59,18 | 金色强调块底色 |
| `background` | `#0F141B` | 15,20,27 | 页面底色 |
| `surface` | `#161D27` | 22,29,39 | 卡片、对话框、BottomSheet |
| `surfaceContainerLow` | `#121821` | 18,24,33 | 次级容器、搜索框底 |
| `surfaceContainerHighest` | `#242E3C` | 36,46,60 | 引用块、代码块 |
| `surfaceHover` | `#202A37` | 32,42,55 | 列表项 hover 背景 |
| `surfacePressed` | `#293545` | 41,53,69 | 列表项按下/激活背景 |
| `onSurface` | `#E6ECF3` | 230,236,243 | 正文、标题、图标 |
| `onSurfaceVariant` | `#B4BECC` | 180,190,204 | 次级文字、说明文字 |
| `outline` | `#8894A6` | 136,148,166 | 描边、图标弱化 |
| `outlineVariant` | `#3B4757` | 59,71,87 | 卡片边框、分割线 |

### 2.3 功能/状态色（语义固定）

| 语义 | Light 前景 / 容器 | Dark 前景 / 容器 | 应用场景 |
|------|------------------|------------------|---------|
| danger / 错误 | `#B3261E` / `#F9DEDC` | `#F2B8B5` / `#8C1D18` | 删除、错误提示、大凶、表单校验失败 |
| warning / 警告 | `#8A5A00` / `#FBE7C0` | `#F2C46D` / `#5A3E00` | 注意事项、中关、风险提示、待处理 |
| success / 成功 | `#1F6E4A` / `#CDE9DC` | `#7FD1AC` / `#1B4D38` | 完成、通过、大吉、已保存 |
| info / 信息 | `#0E6B74` / `#D0E8EA` | `#7CCBD6` / `#0E4A52` | 提示条、帮助、平安签、辅助说明 |

### 2.4 六经专用色（业务语义色）

| 六经 | Light | Dark | 应用场景 |
|------|-------|------|---------|
| 太阳 | `#B45309` | `#E9B872` | 六经标签、辨证结果徽章、进度条 |
| 阳明 | `#B91C1C` | `#F09A9A` | 同上 |
| 少阳 | `#9A3412` | `#EA9F6E` | 同上 |
| 太阴 | `#0F766E` | `#7FD0C8` | 同上 |
| 少阴 | `#7E22CE` | `#C4A7F2` | 同上 |
| 厥阴 | `#334155` | `#A9B8CC` | 同上 |

- 各经 `container` = 该色 12% alpha 叠加在 `surface`（light）或 `surface`（dark）上。
- 工具页分区色：`tcmZone` Light `#0F766E` / Dark `#6FC7BC`；`metaphysicsZone` Light `#6D28D9` / Dark `#B79BE8`。

### 2.5 五行图表色（五运六气可视化）

| 五行 | Light | Dark |
|------|-------|------|
| 木 | `#2E7D4F` | `#6FC08F` |
| 火 | `#C0392B` | `#E6857A` |
| 土 | `#C9972F` | `#E4BC6E` |
| 金 | `#8A97A6` | `#BCC7D4` |
| 水 | `#2B6CB0` | `#7FB3E0` |
| 兜底 | `#8894A6` | `#B4BECC` |

---

## 3. 交互状态规范

| 状态 | 实心按钮（Filled / Elevated） | 描边/文字/图标按钮 | 列表项/卡片/菜单 |
|------|------------------------------|-------------------|-----------------|
| Normal | 底 `primary`，字 `onPrimary` | 前景 `primary`，背景透明 | 背景 `surface` / 透明 |
| Hover / Focus | 底 `primaryHover`，字 `onPrimary` | 前景 `primaryHover` | 背景 `surfaceHover` |
| Pressed / Active | 底 `primaryPressed`，字 `onPrimary` | 前景 `primaryPressed` | 背景 `surfacePressed` |
| Selected（激活/选中） | 底 `primary`，字 `onPrimary` | 底 `primaryContainer`，字 `onPrimaryContainer` | 底 `primaryContainer`（或 `secondaryContainer` 分类标签） |
| Disabled | 底 `primaryDisabled`，字 `onPrimaryDisabled` | 前景 `onSurfaceVariant` @45% 透明 | 前景 `onSurfaceVariant` @45% |

> 以上状态已在 `lib/main.dart` 通过 `WidgetStateProperty` 写入
> `filledButtonTheme / elevatedButtonTheme / outlinedButtonTheme / textButtonTheme`
> 以及 `dividerTheme / inputDecorationTheme`，页面无需单独写状态色。

---

## 4. 组件级应用映射

| 组件 | 背景 | 文字/图标 | 边框/描边 |
|------|------|----------|----------|
| 页面 Scaffold | `background` | `onSurface` | — |
| AppBar | `background`（或 `surface`） | `onSurface` / `onSurfaceVariant` | `outlineVariant` 底边 |
| Card / 列表卡片 | `surface`（或 `surfaceContainerLow`） | `onSurface` / `onSurfaceVariant` | `outlineVariant` |
| 对话框 / BottomSheet | `surface` | `onSurface` | `outlineVariant` 顶部圆角 |
| 输入框 TextField | `surface` / `surfaceContainerLow` | 文本 `onSurface`；占位符 `onSurfaceVariant` | 默认 `outlineVariant`；聚焦 `primary` 2px |
| 主按钮 / FAB | 见第 3 节状态表 | `onPrimary` | 无 |
| Chip / 标签 | 类别色 `container` | 对应 `on*Container` | 无/该类色 22% |
| 分割线 Divider | — | — | `outlineVariant` |
| 图标（默认） | — | `onSurfaceVariant` | — |
| 图标（激活/选中） | — | `primary` | — |
| 图标（危险操作） | — | `danger` | — |
| 引用块（Markdown） | `surfaceContainerHighest` | `onSurface` | 左侧 3px `primary` |
| 代码块 | `surfaceContainerHighest` | `onSurface` | — |
| 链接 | — | `primary`（下划线） | — |
| 搜索高亮 | — | 命中文字 `primary` / 底色 `primaryContainer` | — |
| 导出长图（chart_export） | `#FFFFFF` | `#17202B` | — |
| Web 启动遮罩（web/index.html） | `#F5F7FA` | `#274C77` / 次级 `#6B7787` | 转圈轨道 `#D8E1EC` |
| PWA manifest | `background_color #F5F7FA` | — | `theme_color #274C77` |

---

## 5. 官网（GitHub Pages）CSS 变量映射

`docs/index.html` / `docs/privacy.html`：

| CSS 变量 | Light | Dark | 说明 |
|----------|-------|------|------|
| `--bg` | `#F5F7FA` | `#0F141B` | 页面背景 |
| `--card` | `#FFFFFF` | `#161D27` | 卡片/截图框 |
| `--ink` | `#17202B` | `#E6ECF3` | 主文字 |
| `--muted` | `#556070` | `#B4BECC` | 次级文字 |
| `--line` | `#D7DFE9` | `#2A3442` | 分割线/边框 |
| `--brand` | `#274C77` | `#8FB4E8` | 品牌主色/导航 CTA/公告条 |
| `--brand-soft` | `#E3EBF5` | `#1B2A3F` | 标签底色 |
| `--accent` | `#A63D2F` | `#E6A79B` | 按钮渐变终点 / hover |
| 下载区深色背景 | `#0D1621 → #172A3F → #2B4666` | 同左 | 恒定深蓝渐变（不随主题切换） |

六经胶囊（`.m1`~`.m6`）渐变使用 2.4 六经色（白字对比度均 ≥4.5:1）。

---

## 6. WCAG 2.1 对比度验证

| 组合 | 对比度 | 等级 |
|------|-------|------|
| Light：`onSurface` / `background` | 15.31:1 | AAA |
| Light：`onSurface` / `surface` | 16.43:1 | AAA |
| Light：`onSurfaceVariant` / `surface` | 6.38:1 | AA |
| Light：`primary` / `surface`（文字/图标） | 8.80:1 | AAA |
| Light：`onPrimary` / `primary` | 8.80:1 | AAA |
| Light：`onPrimary` / `primaryHover` | 10.90:1 | AAA |
| Light：`onPrimary` / `primaryPressed` | 13.20:1 | AAA |
| Light：`onPrimaryDisabled` / `primaryDisabled` | 5.30:1 | AA |
| Light：`onPrimaryContainer` / `primaryContainer` | 12.27:1 | AAA |
| Light：`onSecondaryContainer` / `secondaryContainer` | 12.40:1 | AAA |
| Light：`danger` / `surface` | 6.54:1 | AA |
| Light：`warning` / `surface` | 5.93:1 | AA |
| Light：`success` / `surface` | 6.20:1 | AA |
| Light：`info` / `surface` | 6.22:1 | AA |
| Light：`outline` / `surface`（非文本 UI） | 3.60:1 | AA（UI ≥3:1） |
| Dark：`onSurface` / `background` | 15.54:1 | AAA |
| Dark：`onSurface` / `surface` | 14.25:1 | AAA |
| Dark：`onSurfaceVariant` / `surface` | 9.02:1 | AAA |
| Dark：`primary` / `surface` | 7.96:1 | AAA |
| Dark：`onPrimary` / `primary` | 7.53:1 | AAA |
| Dark：`onPrimary` / `primaryHover` | 8.94:1 | AAA |
| Dark：`onPrimary` / `primaryPressed` | 10.36:1 | AAA |
| Dark：`onPrimaryDisabled` / `primaryDisabled` | 4.68:1 | AA |
| Dark：`onPrimaryContainer` / `primaryContainer` | 8.93:1 | AAA |
| Dark：`onSecondaryContainer` / `secondaryContainer` | 9.48:1 | AAA |
| Dark：`danger` / `surface` | 9.93:1 | AAA |
| Dark：`warning` / `surface` | 10.40:1 | AAA |
| Dark：`success` / `surface` | 9.38:1 | AAA |
| Dark：`info` / `surface` | 9.18:1 | AAA |
| Dark：`outline` / `surface`（非文本 UI） | 5.51:1 | AA |

结论：所有文字对比度 ≥4.5:1（绝大多数达 AAA），非文本 UI 边界 ≥3:1，禁用态文字仍保持 ≥4.68:1。

---

## 7. 多端与多分辨率一致性

1. **色彩空间**：全部使用 sRGB HEX（8 位），Flutter（Skia/Impeller）与浏览器渲染结果一致；未使用 P3/广色域色彩。
2. **设备密度**：颜色不随 `devicePixelRatio` 改变，Android mdpi~xxxhdpi / iOS 1x~3x / Web DPR 1~3 均取同一 token；仅尺寸与图标按倍率缩放。
3. **主题切换**：日/夜由 `ThemeMode + AppColors.light/dark` 驱动；Web/官网由 `prefers-color-scheme` 驱动；两套使用相同 token 命名与层次关系。
4. **验证方法**：
   - Flutter 端：`flutter test test/markdown_doc_contrast_test.dart test/highlighted_text_contrast_test.dart test/yunqi_screen_nocolor_test.dart`（比例断言 + 禁止页面硬编码色）。
   - 浏览器端：Chrome DevTools 切换 iPhone SE(375px) / Pixel 7(412px) / iPad(768px) / 桌面(1440px) 与 `prefers-color-scheme: dark`，核对背景/文字/按钮/图标色一致且无溢出错位。
   - 官网：`https://wangmm0719.github.io/ZIWU-app/` 深/浅色下检查变量生效（`--brand: #274c77` / `#8fb4e8`）。

---

## 8. 落地文件清单

| 文件 | 作用 |
|------|------|
| `lib/theme/app_colors.dart` | 全部语义/状态/六经色 token（Light + Dark） |
| `lib/main.dart` | ColorScheme 映射 + 按钮/输入/分割线状态主题 |
| `lib/screens/yunqi_charts.dart` | 五行图表亮/暗色板 |
| `lib/utils/chart_export.dart` | 导出长图底色/文字色 |
| `lib/screens/{dream,guansha,sanshan_lingqian,yuxiaji_omen,llm_ask}_screen.dart` | 状态/吉凶色改为主题语义色，无裸色值 |
| `web/index.html`、`web/manifest.json` | 启动遮罩与 PWA 主题色 |
| `docs/index.html`、`docs/privacy.html` | 官网亮/暗色 CSS 变量与组件状态色 |
| `assets/design/design-tokens.css` / `.json` | 跨端设计 token 文档与变量 |
| `docs/images/readme_banner.svg`、`readme_features.svg` | 品牌 SVG 重新着色 |
