// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_element, unnecessary_cast

part of 'app_theme.dart';

// **************************************************************************
// TailorAnnotationsGenerator
// **************************************************************************

mixin _$AppThemeTailorMixin on ThemeExtension<AppTheme> {
  Color get primaryBlue;
  Color get white;
  Color get primarywhite;
  Color get black;

  @override
  AppTheme copyWith({
    Color? primaryBlue,
    Color? white,
    Color? primarywhite,
    Color? black,
  }) {
    return AppTheme(
      primaryBlue: primaryBlue ?? this.primaryBlue,
      white: white ?? this.white,
      primarywhite: primarywhite ?? this.primarywhite,
      black: black ?? this.black,
    );
  }

  @override
  AppTheme lerp(covariant ThemeExtension<AppTheme>? other, double t) {
    if (other is! AppTheme) return this as AppTheme;
    return AppTheme(
      primaryBlue: Color.lerp(primaryBlue, other.primaryBlue, t)!,
      white: Color.lerp(white, other.white, t)!,
      primarywhite: Color.lerp(primarywhite, other.primarywhite, t)!,
      black: Color.lerp(black, other.black, t)!,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AppTheme &&
            const DeepCollectionEquality()
                .equals(primaryBlue, other.primaryBlue) &&
            const DeepCollectionEquality().equals(white, other.white) &&
            const DeepCollectionEquality()
                .equals(primarywhite, other.primarywhite) &&
            const DeepCollectionEquality().equals(black, other.black));
  }

  @override
  int get hashCode {
    return Object.hash(
      runtimeType.hashCode,
      const DeepCollectionEquality().hash(primaryBlue),
      const DeepCollectionEquality().hash(white),
      const DeepCollectionEquality().hash(primarywhite),
      const DeepCollectionEquality().hash(black),
    );
  }
}

extension AppThemeBuildContextProps on BuildContext {
  AppTheme get appTheme => Theme.of(this).extension<AppTheme>()!;
  Color get primaryBlue => appTheme.primaryBlue;
  Color get white => appTheme.white;
  Color get primarywhite => appTheme.primarywhite;
  Color get black => appTheme.black;
}
