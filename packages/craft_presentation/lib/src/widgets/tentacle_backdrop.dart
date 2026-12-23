import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/claymory_theme.dart';

/// Тло екрана: щупальця в кутах завжди лежать під вмістом.
class TentacleBackdrop extends StatelessWidget {
  const TentacleBackdrop({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final theme = isDark ? 'dark' : 'light';
    final systemBars = isDark
        ? SystemUiOverlayStyle.light
        : SystemUiOverlayStyle.dark;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: systemBars.copyWith(
        statusBarColor: Colors.transparent,
        systemNavigationBarColor: Theme.of(context).colorScheme.surface,
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Positioned(
            top: 0,
            right: 0,
            child: _Tentacle(name: 'tentacle_top_$theme', width: 190, height: 230),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            child: _Tentacle(
              name: 'tentacle_bottom_$theme',
              width: 312,
              height: 214,
            ),
          ),
          child,
        ],
      ),
    );
  }
}

class _Tentacle extends StatelessWidget {
  const _Tentacle({
    required this.name,
    required this.width,
    required this.height,
  });

  final String name;
  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      'assets/art/$name.svg',
      package: assetPackage,
      width: width,
      height: height,
      excludeFromSemantics: true,
    );
  }
}
