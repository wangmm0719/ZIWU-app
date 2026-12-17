import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'data/acupuncture_repository.dart';
import 'data/acupoint_repository.dart';
import 'data/changelog_repository.dart';
import 'data/formula_oral_hint_repository.dart';
import 'data/formula_repository.dart';
import 'data/herb_repository.dart';
import 'data/settings_repository.dart';
import 'data/ziwei_rules_repository.dart';
import 'screens/home_screen.dart';
import 'theme/app_colors.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // 并行加载：8 个仓库互不依赖（各自只读自己的 JSON），串行 await 会把 8 次
  // 往返叠加成首屏等待。Web 端 HTTP/2 多路复用，并发明显快于串行。
  await Future.wait([
    FormulaRepository.load(),
    FormulaOralHintRepository.load(),
    HerbRepository.load(),
    AcupunctureRepository.load(),
    AcupointRepository.load(),
    ChangelogRepository.load(),
    SettingsRepository.instance.load(),
    // 紫微解读层外置规则；加载失败会在仓库内部静默降级为内建默认值，不影响启动。
    ZiweiRulesRepository.load(),
  ]);
  runApp(const NiHaishaApp());
}


/// 由 AppColors token 派生完整 Material 3 ColorScheme，保证组件默认色与品牌色板一致。
ColorScheme _schemeFor(AppColors c) {
  final dark = c == AppColors.dark;
  return ColorScheme.fromSeed(
    seedColor: c.primary,
    brightness: dark ? Brightness.dark : Brightness.light,
  ).copyWith(
    primary: c.primary,
    onPrimary: c.onPrimary,
    primaryContainer: c.primaryContainer,
    onPrimaryContainer: c.onPrimaryContainer,
    // 辅助色：朱砂红（与青黛蓝主色形成冷暖互补）
    secondary: dark ? const Color(0xFFE6A79B) : const Color(0xFFA63D2F),
    onSecondary: dark ? const Color(0xFF4A160F) : const Color(0xFFFFFFFF),
    secondaryContainer: dark ? const Color(0xFF5C241C) : const Color(0xFFF7DDD7),
    onSecondaryContainer: dark ? const Color(0xFFF9DDD7) : const Color(0xFF3D150F),
    // 第三色：古金（用于收藏/强调）
    tertiary: dark ? const Color(0xFFD9B978) : const Color(0xFF8A6A2F),
    onTertiary: dark ? const Color(0xFF3D2C0A) : const Color(0xFFFFFFFF),
    tertiaryContainer: dark ? const Color(0xFF4F3B12) : const Color(0xFFF3E2BE),
    onTertiaryContainer: dark ? const Color(0xFFF3E2BE) : const Color(0xFF2E2208),
    surface: c.surface,
    onSurface: c.onSurface,
    onSurfaceVariant: c.onSurfaceVariant,
    surfaceContainerLowest: dark ? const Color(0xFF0B1016) : const Color(0xFFFFFFFF),
    surfaceContainerLow: c.surfaceContainerLow,
    surfaceContainerHighest: c.surfaceContainerHighest,
    outline: c.outline,
    outlineVariant: c.outlineVariant,
    error: c.danger,
    onError: c.onDanger,
    errorContainer: c.dangerContainer,
    onErrorContainer: dark ? const Color(0xFFFDE2E0) : const Color(0xFF410002),
    surfaceTint: c.primary,
  );
}

/// 交互态：按钮背景（normal / hover / pressed / disabled）。
WidgetStateProperty<Color> _primaryBg(AppColors c) =>
    WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.disabled)) return c.primaryDisabled;
      if (states.contains(WidgetState.pressed)) return c.primaryPressed;
      if (states.contains(WidgetState.hovered) ||
          states.contains(WidgetState.focused)) return c.primaryHover;
      return c.primary;
    });

/// 交互态：实心按钮前景。
WidgetStateProperty<Color> _primaryFg(AppColors c) =>
    WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.disabled)) return c.onPrimaryDisabled;
      return c.onPrimary;
    });

/// 交互态：描边/文字按钮前景（hover/pressed/disabled）。
WidgetStateProperty<Color> _textFg(AppColors c) =>
    WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.disabled)) {
        return c.onSurfaceVariant.withValues(alpha: 0.45);
      }
      if (states.contains(WidgetState.pressed)) return c.primaryPressed;
      if (states.contains(WidgetState.hovered) ||
          states.contains(WidgetState.focused)) return c.primaryHover;
      return c.primary;
    });

class NiHaishaApp extends StatelessWidget {
  const NiHaishaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: SettingsRepository.instance,
      builder: (context, _) {
        final settings = SettingsRepository.instance;
        return MaterialApp(
          title: '子午中医',
          debugShowCheckedModeBanner: false,
          themeMode: settings.themeMode,
          theme: ThemeData(
            colorScheme: _schemeFor(AppColors.light),
            scaffoldBackgroundColor: AppColors.light.background,
            useMaterial3: true,
            // ⛔ 关闭 Zoom 转场快照：快照机制会在设备动画缩放异常/手势取消时
            // 把进场页冻结在半透明帧（子午流注屏「打开模糊一大片」根因）。
            pageTransitionsTheme: const PageTransitionsTheme(
              builders: {
                TargetPlatform.android: ZoomPageTransitionsBuilder(
                  allowSnapshotting: false,
                  allowEnterRouteSnapshotting: false,
                ),
              },
            ),
            filledButtonTheme: FilledButtonThemeData(
              style: ButtonStyle(
                backgroundColor: _primaryBg(AppColors.light),
                foregroundColor: _primaryFg(AppColors.light),
              ),
            ),
            elevatedButtonTheme: ElevatedButtonThemeData(
              style: ButtonStyle(
                backgroundColor: _primaryBg(AppColors.light),
                foregroundColor: _primaryFg(AppColors.light),
              ),
            ),
            outlinedButtonTheme: OutlinedButtonThemeData(
              style: ButtonStyle(foregroundColor: _textFg(AppColors.light)),
            ),
            textButtonTheme: TextButtonThemeData(
              style: ButtonStyle(foregroundColor: _textFg(AppColors.light)),
            ),
            dividerTheme:
                DividerThemeData(color: AppColors.light.outlineVariant),
            inputDecorationTheme: InputDecorationTheme(
              border: OutlineInputBorder(
                  borderSide: BorderSide(color: AppColors.light.outlineVariant)),
              enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: AppColors.light.outlineVariant)),
              focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                      color: AppColors.light.primary, width: 2)),
            ),
            extensions: [AppColors.light],
          ),
          darkTheme: ThemeData(
            colorScheme: _schemeFor(AppColors.dark),
            scaffoldBackgroundColor: AppColors.dark.background,
            useMaterial3: true,
            pageTransitionsTheme: const PageTransitionsTheme(
              builders: {
                TargetPlatform.android: ZoomPageTransitionsBuilder(
                  allowSnapshotting: false,
                  allowEnterRouteSnapshotting: false,
                ),
              },
            ),
            filledButtonTheme: FilledButtonThemeData(
              style: ButtonStyle(
                backgroundColor: _primaryBg(AppColors.dark),
                foregroundColor: _primaryFg(AppColors.dark),
              ),
            ),
            elevatedButtonTheme: ElevatedButtonThemeData(
              style: ButtonStyle(
                backgroundColor: _primaryBg(AppColors.dark),
                foregroundColor: _primaryFg(AppColors.dark),
              ),
            ),
            outlinedButtonTheme: OutlinedButtonThemeData(
              style: ButtonStyle(foregroundColor: _textFg(AppColors.dark)),
            ),
            textButtonTheme: TextButtonThemeData(
              style: ButtonStyle(foregroundColor: _textFg(AppColors.dark)),
            ),
            dividerTheme:
                DividerThemeData(color: AppColors.dark.outlineVariant),
            inputDecorationTheme: InputDecorationTheme(
              border: OutlineInputBorder(
                  borderSide: BorderSide(color: AppColors.dark.outlineVariant)),
              enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: AppColors.dark.outlineVariant)),
              focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                      color: AppColors.dark.primary, width: 2)),
            ),
            extensions: [AppColors.dark],
          ),
          home: HomeScreen(textScaleFactor: settings.textScaleFactor),
          // 字号缩放必须放在 builder（包住整个 Navigator）：只包 home 的话，
          // push 出去的详情页/设置页和弹窗都拿不到用户字号，调到 200% 也只有
          // 首页四个 tab 变大（issue #4 相关反馈的根因）。
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context).copyWith(
              textScaler: TextScaler.linear(settings.textScaleFactor),
            ),
            child: child!,
          ),
          localizationsDelegates: const [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: const [
            Locale('zh', 'CN'),
            Locale('en', 'US'),
          ],
          locale: const Locale('zh', 'CN'),
        );
      },
    );
  }
}
