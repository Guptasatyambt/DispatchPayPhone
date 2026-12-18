import 'package:flutter/material.dart';

const _seed = Color(0xFF0B6E4F);

ThemeData buildTheme(Brightness brightness) {
  final light = brightness == Brightness.light;
  var scheme = ColorScheme.fromSeed(seedColor: _seed, brightness: brightness);
  if (light) {
    // A white app, as in the design: the page, bars and sheets are plain
    // white; cards keep their borders and washes to stand apart.
    scheme = scheme.copyWith(surface: Colors.white, surfaceContainerLowest: Colors.white);
  }
  final background = light ? Colors.white : scheme.surface;
  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    scaffoldBackgroundColor: background,
    visualDensity: VisualDensity.standard,
    // The Payments design language (milestone 23): rounded fields, pill
    // chips and white bordered cards, so every form and list reads alike.
    inputDecorationTheme: InputDecorationTheme(
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: scheme.outlineVariant),
      ),
    ),
    chipTheme: ChipThemeData(
      shape: const StadiumBorder(),
      side: BorderSide(color: scheme.outlineVariant),
    ),
    cardTheme: CardThemeData(
      color: scheme.surfaceContainerLowest,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: scheme.outlineVariant.withValues(alpha: 0.6)),
      ),
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: background,
      foregroundColor: scheme.onSurface,
      surfaceTintColor: Colors.transparent,
      scrolledUnderElevation: light ? 1 : null,
      shadowColor: light ? Colors.black26 : null,
    ),
    bottomAppBarTheme: BottomAppBarThemeData(
      color: background,
      surfaceTintColor: Colors.transparent,
      elevation: light ? 8 : null,
      shadowColor: light ? Colors.black26 : null,
    ),
    drawerTheme: DrawerThemeData(backgroundColor: background, surfaceTintColor: Colors.transparent),
    bottomSheetTheme: BottomSheetThemeData(backgroundColor: background, surfaceTintColor: Colors.transparent),
    dialogTheme: DialogThemeData(backgroundColor: background, surfaceTintColor: Colors.transparent),
    popupMenuTheme: PopupMenuThemeData(color: background, surfaceTintColor: Colors.transparent),
    listTileTheme: const ListTileThemeData(contentPadding: EdgeInsets.symmetric(horizontal: 16)),
  );
}
