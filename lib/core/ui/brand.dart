import 'package:flutter/material.dart';

/// The square logo mark (launcher icon, About).
const brandLogoAsset = 'assets/images/app_logo.png';

/// Accent colours of the DispatchPay design: each tile, card and icon badge
/// picks one. Material's scheme stays the base; these only tint.
enum BrandAccent {
  green(Color(0xFF14A06B), Color(0xFF5DD39E)),
  orange(Color(0xFFF2801E), Color(0xFFFFAA5C)),
  blue(Color(0xFF1F6FEB), Color(0xFF7EB0FF)),
  purple(Color(0xFF6E4BD8), Color(0xFFB39DFF)),
  red(Color(0xFFE5484D), Color(0xFFFF8A8E)),
  navy(Color(0xFF0E2A63), Color(0xFFA9C1F5));

  const BrandAccent(this._light, this._dark);

  final Color _light;
  final Color _dark;

  /// The solid accent: icons, badges, numbers that carry the accent.
  Color of(BuildContext context) => Theme.of(context).brightness == Brightness.dark ? _dark : _light;

  /// A faint wash of the accent over the surface, for card backgrounds.
  Color wash(BuildContext context, {double strength = 0.10}) {
    final surface = Theme.of(context).colorScheme.surface;
    return Color.alphaBlend(of(context).withValues(alpha: strength), surface);
  }
}

/// The logo with the product name (from assets/images/splashScreen.png,
/// trimmed), as in the app bar and side menu of the design.
const brandWordmarkAsset = 'assets/images/logo_wordmark.png';

/// The DispatchPay wordmark at [height]. Its navy letters need a light
/// ground, so in dark mode it sits on a white rounded plate.
class BrandWordmark extends StatelessWidget {
  const BrandWordmark({super.key, required this.name, this.height = 30});

  /// The product name, read out by screen readers.
  final String name;
  final double height;

  @override
  Widget build(BuildContext context) {
    final ratio = MediaQuery.devicePixelRatioOf(context);
    final logo = Image.asset(
      brandWordmarkAsset,
      height: height,
      cacheHeight: (height * ratio).round(),
      semanticLabel: name,
      filterQuality: FilterQuality.medium,
    );
    if (Theme.of(context).brightness == Brightness.light) return logo;
    return DecoratedBox(
      decoration: BoxDecoration(color: Colors.transparent, borderRadius: BorderRadius.circular(8)),
      child: Padding(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3), child: logo),
    );
  }
}

/// A round tinted badge holding an icon, as on the design's cards and tiles.
class AccentBadge extends StatelessWidget {
  const AccentBadge({super.key, required this.icon, required this.accent, this.size = 44, this.solid = false});

  final IconData icon;
  final BrandAccent accent;
  final double size;

  /// Filled with the accent (white icon) rather than a pale wash.
  final bool solid;

  @override
  Widget build(BuildContext context) {
    final color = accent.of(context);
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(shape: BoxShape.circle, color: solid ? color : color.withValues(alpha: 0.14)),
      child: Icon(icon, size: size * 0.52, color: solid ? Colors.white : color),
    );
  }
}
