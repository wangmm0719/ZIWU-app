import 'package:flutter/material.dart';

/// 语义化设计 Token（Design Tokens）——App 内颜色唯一来源。
///
/// 设计依据：「青黛蓝 #274C77 + 朱砂红 #A63D2F」新中式配色。
/// 中性系为冷瓷白 / 墨蓝黑（去纯白纯黑）；状态系含 container 与
/// hover / pressed / disabled / active 交互态；六经专用色 light 深 shade /
/// dark 亮 shade。所有正文前景色对比度 ≥4.5:1（WCAG AA），禁用态 ≥4:1。
///
/// 使用方式：`Theme.of(context).extension<AppColors>()!`，或
/// `context.colors`（见 [AppColorsContext]）。不要在页面内写裸颜色字面量。
@immutable
class AppColors extends ThemeExtension<AppColors> {
  // ---- 主色系（青黛蓝） ----
  final Color primary;
  final Color onPrimary;
  final Color primaryContainer;
  final Color onPrimaryContainer;

  // ---- 中性系（冷瓷白 / 墨蓝黑） ----
  final Color background;
  final Color surface;
  final Color surfaceContainerHighest;
  final Color surfaceContainerLow;
  final Color onSurface;
  final Color onSurfaceVariant;
  final Color outline;
  final Color outlineVariant;

  // ---- 交互状态色（normal / hover / pressed / disabled / active） ----
  final Color primaryHover;
  final Color primaryPressed;
  final Color primaryDisabled;
  final Color onPrimaryDisabled;
  final Color surfaceHover;
  final Color surfacePressed;

  // ---- 状态系 ----
  final Color danger;
  final Color onDanger;
  final Color dangerContainer;
  final Color warning;
  final Color warningContainer;
  final Color success;
  final Color successContainer;
  final Color info;
  final Color infoContainer;

  // ---- 六经专用色（light 深 shade / dark 亮 shade） ----
  final Color meridianTaiyang;
  final Color meridianTaiyangContainer;
  final Color onMeridianTaiyang;
  final Color meridianYangming;
  final Color meridianYangmingContainer;
  final Color onMeridianYangming;
  final Color meridianShaoyang;
  final Color meridianShaoyangContainer;
  final Color onMeridianShaoyang;
  final Color meridianTaiyin;
  final Color meridianTaiyinContainer;
  final Color onMeridianTaiyin;
  final Color meridianShaoyin;
  final Color meridianShaoyinContainer;
  final Color onMeridianShaoyin;
  final Color meridianJueyin;
  final Color meridianJueyinContainer;
  final Color onMeridianJueyin;

  // ---- 工具页分区色（通用 / 中医青瓷 / 玄学紫） ----
  final Color tcmZone;
  final Color metaphysicsZone;

  const AppColors({
    required this.primary,
    required this.onPrimary,
    required this.primaryContainer,
    required this.onPrimaryContainer,
    required this.background,
    required this.surface,
    required this.surfaceContainerHighest,
    required this.surfaceContainerLow,
    required this.onSurface,
    required this.onSurfaceVariant,
    required this.outline,
    required this.outlineVariant,
    required this.primaryHover,
    required this.primaryPressed,
    required this.primaryDisabled,
    required this.onPrimaryDisabled,
    required this.surfaceHover,
    required this.surfacePressed,
    required this.danger,
    required this.onDanger,
    required this.dangerContainer,
    required this.warning,
    required this.warningContainer,
    required this.success,
    required this.successContainer,
    required this.info,
    required this.infoContainer,
    required this.meridianTaiyang,
    required this.meridianTaiyangContainer,
    required this.onMeridianTaiyang,
    required this.meridianYangming,
    required this.meridianYangmingContainer,
    required this.onMeridianYangming,
    required this.meridianShaoyang,
    required this.meridianShaoyangContainer,
    required this.onMeridianShaoyang,
    required this.meridianTaiyin,
    required this.meridianTaiyinContainer,
    required this.onMeridianTaiyin,
    required this.meridianShaoyin,
    required this.meridianShaoyinContainer,
    required this.onMeridianShaoyin,
    required this.meridianJueyin,
    required this.meridianJueyinContainer,
    required this.onMeridianJueyin,
    required this.tcmZone,
    required this.metaphysicsZone,
  });

  /// 六经 container = 该色 12% alpha 叠加在底色上（light 白底 / dark 深底）。
  static Color _tint(Color c, {required bool dark}) {
    final bg = dark ? const Color(0xFF161D27) : const Color(0xFFFFFFFF);
    return Color.alphaBlend(c.withValues(alpha: 0.12), bg);
  }

  static final AppColors light = AppColors(
    primary: const Color(0xFF274C77),
    onPrimary: const Color(0xFFFFFFFF),
    primaryContainer: const Color(0xFFD8E4F3),
    onPrimaryContainer: const Color(0xFF10233D),
    background: const Color(0xFFF5F7FA),
    surface: const Color(0xFFFFFFFF),
    surfaceContainerHighest: const Color(0xFFE3E9F1),
    surfaceContainerLow: const Color(0xFFEEF2F7),
    onSurface: const Color(0xFF17202B),
    onSurfaceVariant: const Color(0xFF556070),
    outline: const Color(0xFF7C8898),
    outlineVariant: const Color(0xFFCDD5E0),
    primaryHover: const Color(0xFF1F3E63),
    primaryPressed: const Color(0xFF18314F),
    primaryDisabled: const Color(0xFFBFC9D6),
    onPrimaryDisabled: const Color(0xFF3E4B5C),
    surfaceHover: const Color(0xFFEFF3F9),
    surfacePressed: const Color(0xFFE2EAF5),
    danger: const Color(0xFFB3261E),
    onDanger: const Color(0xFFFFFFFF),
    dangerContainer: const Color(0xFFF9DEDC),
    warning: const Color(0xFF8A5A00),
    warningContainer: const Color(0xFFFBE7C0),
    success: const Color(0xFF1F6E4A),
    successContainer: const Color(0xFFCDE9DC),
    info: const Color(0xFF0E6B74),
    infoContainer: const Color(0xFFD0E8EA),
    meridianTaiyang: const Color(0xFFB45309),
    meridianTaiyangContainer: _tint(const Color(0xFFB45309), dark: false),
    onMeridianTaiyang: const Color(0xFF17202B),
    meridianYangming: const Color(0xFFB91C1C),
    meridianYangmingContainer: _tint(const Color(0xFFB91C1C), dark: false),
    onMeridianYangming: const Color(0xFF17202B),
    meridianShaoyang: const Color(0xFF9A3412),
    meridianShaoyangContainer: _tint(const Color(0xFF9A3412), dark: false),
    onMeridianShaoyang: const Color(0xFF17202B),
    meridianTaiyin: const Color(0xFF0F766E),
    meridianTaiyinContainer: _tint(const Color(0xFF0F766E), dark: false),
    onMeridianTaiyin: const Color(0xFF17202B),
    meridianShaoyin: const Color(0xFF7E22CE),
    meridianShaoyinContainer: _tint(const Color(0xFF7E22CE), dark: false),
    onMeridianShaoyin: const Color(0xFF17202B),
    meridianJueyin: const Color(0xFF334155),
    meridianJueyinContainer: _tint(const Color(0xFF334155), dark: false),
    onMeridianJueyin: const Color(0xFF17202B),
    tcmZone: const Color(0xFF0F766E),
    metaphysicsZone: const Color(0xFF6D28D9),
  );

  static final AppColors dark = AppColors(
    primary: const Color(0xFF8FB4E8),
    onPrimary: const Color(0xFF0E2140),
    primaryContainer: const Color(0xFF1E3A5F),
    onPrimaryContainer: const Color(0xFFD6E4F7),
    background: const Color(0xFF0F141B),
    surface: const Color(0xFF161D27),
    surfaceContainerHighest: const Color(0xFF242E3C),
    surfaceContainerLow: const Color(0xFF121821),
    onSurface: const Color(0xFFE6ECF3),
    onSurfaceVariant: const Color(0xFFB4BECC),
    outline: const Color(0xFF8894A6),
    outlineVariant: const Color(0xFF3B4757),
    primaryHover: const Color(0xFFA3C4F0),
    primaryPressed: const Color(0xFFB8D2F5),
    primaryDisabled: const Color(0xFF3E4E63),
    onPrimaryDisabled: const Color(0xFFB4C2D2),
    surfaceHover: const Color(0xFF202A37),
    surfacePressed: const Color(0xFF293545),
    danger: const Color(0xFFF2B8B5),
    onDanger: const Color(0xFF601410),
    dangerContainer: const Color(0xFF8C1D18),
    warning: const Color(0xFFF2C46D),
    warningContainer: const Color(0xFF5A3E00),
    success: const Color(0xFF7FD1AC),
    successContainer: const Color(0xFF1B4D38),
    info: const Color(0xFF7CCBD6),
    infoContainer: const Color(0xFF0E4A52),
    meridianTaiyang: const Color(0xFFE9B872),
    meridianTaiyangContainer: _tint(const Color(0xFFE9B872), dark: true),
    onMeridianTaiyang: const Color(0xFFE6ECF3),
    meridianYangming: const Color(0xFFF09A9A),
    meridianYangmingContainer: _tint(const Color(0xFFF09A9A), dark: true),
    onMeridianYangming: const Color(0xFFE6ECF3),
    meridianShaoyang: const Color(0xFFEA9F6E),
    meridianShaoyangContainer: _tint(const Color(0xFFEA9F6E), dark: true),
    onMeridianShaoyang: const Color(0xFFE6ECF3),
    meridianTaiyin: const Color(0xFF7FD0C8),
    meridianTaiyinContainer: _tint(const Color(0xFF7FD0C8), dark: true),
    onMeridianTaiyin: const Color(0xFFE6ECF3),
    meridianShaoyin: const Color(0xFFC4A7F2),
    meridianShaoyinContainer: _tint(const Color(0xFFC4A7F2), dark: true),
    onMeridianShaoyin: const Color(0xFFE6ECF3),
    meridianJueyin: const Color(0xFFA9B8CC),
    meridianJueyinContainer: _tint(const Color(0xFFA9B8CC), dark: true),
    onMeridianJueyin: const Color(0xFFE6ECF3),
    tcmZone: const Color(0xFF6FC7BC),
    metaphysicsZone: const Color(0xFFB79BE8),
  );

  /// 六经名 → 主色（UI 层共用，替代散落的硬编码色）。
  Color meridianColor(String name) {
    switch (name) {
      case '太阳':
        return meridianTaiyang;
      case '阳明':
        return meridianYangming;
      case '少阳':
        return meridianShaoyang;
      case '太阴':
        return meridianTaiyin;
      case '少阴':
        return meridianShaoyin;
      case '厥阴':
        return meridianJueyin;
      default:
        return warning;
    }
  }

  /// 六经名 → container 色。
  Color meridianContainer(String name) {
    switch (name) {
      case '太阳':
        return meridianTaiyangContainer;
      case '阳明':
        return meridianYangmingContainer;
      case '少阳':
        return meridianShaoyangContainer;
      case '太阴':
        return meridianTaiyinContainer;
      case '少阴':
        return meridianShaoyinContainer;
      case '厥阴':
        return meridianJueyinContainer;
      default:
        return surfaceContainerHighest;
    }
  }

  @override
  AppColors copyWith({
    Color? primary,
    Color? onPrimary,
    Color? primaryContainer,
    Color? onPrimaryContainer,
    Color? background,
    Color? surface,
    Color? surfaceContainerHighest,
    Color? surfaceContainerLow,
    Color? onSurface,
    Color? onSurfaceVariant,
    Color? outline,
    Color? outlineVariant,
    Color? primaryHover,
    Color? primaryPressed,
    Color? primaryDisabled,
    Color? onPrimaryDisabled,
    Color? surfaceHover,
    Color? surfacePressed,
    Color? danger,
    Color? onDanger,
    Color? dangerContainer,
    Color? warning,
    Color? warningContainer,
    Color? success,
    Color? successContainer,
    Color? info,
    Color? infoContainer,
    Color? meridianTaiyang,
    Color? meridianTaiyangContainer,
    Color? onMeridianTaiyang,
    Color? meridianYangming,
    Color? meridianYangmingContainer,
    Color? onMeridianYangming,
    Color? meridianShaoyang,
    Color? meridianShaoyangContainer,
    Color? onMeridianShaoyang,
    Color? meridianTaiyin,
    Color? meridianTaiyinContainer,
    Color? onMeridianTaiyin,
    Color? meridianShaoyin,
    Color? meridianShaoyinContainer,
    Color? onMeridianShaoyin,
    Color? meridianJueyin,
    Color? meridianJueyinContainer,
    Color? onMeridianJueyin,
    Color? tcmZone,
    Color? metaphysicsZone,
  }) {
    return AppColors(
      primary: primary ?? this.primary,
      onPrimary: onPrimary ?? this.onPrimary,
      primaryContainer: primaryContainer ?? this.primaryContainer,
      onPrimaryContainer: onPrimaryContainer ?? this.onPrimaryContainer,
      background: background ?? this.background,
      surface: surface ?? this.surface,
      surfaceContainerHighest:
          surfaceContainerHighest ?? this.surfaceContainerHighest,
      surfaceContainerLow: surfaceContainerLow ?? this.surfaceContainerLow,
      onSurface: onSurface ?? this.onSurface,
      onSurfaceVariant: onSurfaceVariant ?? this.onSurfaceVariant,
      outline: outline ?? this.outline,
      outlineVariant: outlineVariant ?? this.outlineVariant,
      primaryHover: primaryHover ?? this.primaryHover,
      primaryPressed: primaryPressed ?? this.primaryPressed,
      primaryDisabled: primaryDisabled ?? this.primaryDisabled,
      onPrimaryDisabled: onPrimaryDisabled ?? this.onPrimaryDisabled,
      surfaceHover: surfaceHover ?? this.surfaceHover,
      surfacePressed: surfacePressed ?? this.surfacePressed,
      danger: danger ?? this.danger,
      onDanger: onDanger ?? this.onDanger,
      dangerContainer: dangerContainer ?? this.dangerContainer,
      warning: warning ?? this.warning,
      warningContainer: warningContainer ?? this.warningContainer,
      success: success ?? this.success,
      successContainer: successContainer ?? this.successContainer,
      info: info ?? this.info,
      infoContainer: infoContainer ?? this.infoContainer,
      meridianTaiyang: meridianTaiyang ?? this.meridianTaiyang,
      meridianTaiyangContainer:
          meridianTaiyangContainer ?? this.meridianTaiyangContainer,
      onMeridianTaiyang: onMeridianTaiyang ?? this.onMeridianTaiyang,
      meridianYangming: meridianYangming ?? this.meridianYangming,
      meridianYangmingContainer:
          meridianYangmingContainer ?? this.meridianYangmingContainer,
      onMeridianYangming: onMeridianYangming ?? this.onMeridianYangming,
      meridianShaoyang: meridianShaoyang ?? this.meridianShaoyang,
      meridianShaoyangContainer:
          meridianShaoyangContainer ?? this.meridianShaoyangContainer,
      onMeridianShaoyang: onMeridianShaoyang ?? this.onMeridianShaoyang,
      meridianTaiyin: meridianTaiyin ?? this.meridianTaiyin,
      meridianTaiyinContainer:
          meridianTaiyinContainer ?? this.meridianTaiyinContainer,
      onMeridianTaiyin: onMeridianTaiyin ?? this.onMeridianTaiyin,
      meridianShaoyin: meridianShaoyin ?? this.meridianShaoyin,
      meridianShaoyinContainer:
          meridianShaoyinContainer ?? this.meridianShaoyinContainer,
      onMeridianShaoyin: onMeridianShaoyin ?? this.onMeridianShaoyin,
      meridianJueyin: meridianJueyin ?? this.meridianJueyin,
      meridianJueyinContainer:
          meridianJueyinContainer ?? this.meridianJueyinContainer,
      onMeridianJueyin: onMeridianJueyin ?? this.onMeridianJueyin,
      tcmZone: tcmZone ?? this.tcmZone,
      metaphysicsZone: metaphysicsZone ?? this.metaphysicsZone,
    );
  }

  @override
  AppColors lerp(AppColors? other, double t) {
    if (other == null) return this;
    Color l(Color a, Color b) => Color.lerp(a, b, t)!;
    return AppColors(
      primary: l(primary, other.primary),
      onPrimary: l(onPrimary, other.onPrimary),
      primaryContainer: l(primaryContainer, other.primaryContainer),
      onPrimaryContainer: l(onPrimaryContainer, other.onPrimaryContainer),
      background: l(background, other.background),
      surface: l(surface, other.surface),
      surfaceContainerHighest:
          l(surfaceContainerHighest, other.surfaceContainerHighest),
      surfaceContainerLow: l(surfaceContainerLow, other.surfaceContainerLow),
      onSurface: l(onSurface, other.onSurface),
      onSurfaceVariant: l(onSurfaceVariant, other.onSurfaceVariant),
      outline: l(outline, other.outline),
      outlineVariant: l(outlineVariant, other.outlineVariant),
      primaryHover: l(primaryHover, other.primaryHover),
      primaryPressed: l(primaryPressed, other.primaryPressed),
      primaryDisabled: l(primaryDisabled, other.primaryDisabled),
      onPrimaryDisabled: l(onPrimaryDisabled, other.onPrimaryDisabled),
      surfaceHover: l(surfaceHover, other.surfaceHover),
      surfacePressed: l(surfacePressed, other.surfacePressed),
      danger: l(danger, other.danger),
      onDanger: l(onDanger, other.onDanger),
      dangerContainer: l(dangerContainer, other.dangerContainer),
      warning: l(warning, other.warning),
      warningContainer: l(warningContainer, other.warningContainer),
      success: l(success, other.success),
      successContainer: l(successContainer, other.successContainer),
      info: l(info, other.info),
      infoContainer: l(infoContainer, other.infoContainer),
      meridianTaiyang: l(meridianTaiyang, other.meridianTaiyang),
      meridianTaiyangContainer:
          l(meridianTaiyangContainer, other.meridianTaiyangContainer),
      onMeridianTaiyang: l(onMeridianTaiyang, other.onMeridianTaiyang),
      meridianYangming: l(meridianYangming, other.meridianYangming),
      meridianYangmingContainer:
          l(meridianYangmingContainer, other.meridianYangmingContainer),
      onMeridianYangming: l(onMeridianYangming, other.onMeridianYangming),
      meridianShaoyang: l(meridianShaoyang, other.meridianShaoyang),
      meridianShaoyangContainer:
          l(meridianShaoyangContainer, other.meridianShaoyangContainer),
      onMeridianShaoyang: l(onMeridianShaoyang, other.onMeridianShaoyang),
      meridianTaiyin: l(meridianTaiyin, other.meridianTaiyin),
      meridianTaiyinContainer:
          l(meridianTaiyinContainer, other.meridianTaiyinContainer),
      onMeridianTaiyin: l(onMeridianTaiyin, other.onMeridianTaiyin),
      meridianShaoyin: l(meridianShaoyin, other.meridianShaoyin),
      meridianShaoyinContainer:
          l(meridianShaoyinContainer, other.meridianShaoyinContainer),
      onMeridianShaoyin: l(onMeridianShaoyin, other.onMeridianShaoyin),
      meridianJueyin: l(meridianJueyin, other.meridianJueyin),
      meridianJueyinContainer:
          l(meridianJueyinContainer, other.meridianJueyinContainer),
      onMeridianJueyin: l(onMeridianJueyin, other.onMeridianJueyin),
      tcmZone: l(tcmZone, other.tcmZone),
      metaphysicsZone: l(metaphysicsZone, other.metaphysicsZone),
    );
  }
}

/// 便捷读取：`context.colors.primary` 等。
extension AppColorsContext on BuildContext {
  AppColors get colors => Theme.of(this).extension<AppColors>()!;
}
