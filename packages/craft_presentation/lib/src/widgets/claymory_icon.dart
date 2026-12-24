import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/claymory_theme.dart';

/// Значки з узгодженого макета. Назва збігається з файлом в assets/icons.
enum ClaymoryIcons {
  shelf,
  work,
  box,
  more,
  add,
  minus,
  piece,
  idea,
  settings,
  chevron,
  back,
  close,
  check,
  stage,
}

/// Значок без власного підпису: назву для екранного читача дає кнопка.
class ClaymoryIcon extends StatelessWidget {
  const ClaymoryIcon(this.icon, {required this.color, this.size = 26, super.key});

  final ClaymoryIcons icon;
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: size,
      child: SvgPicture.asset(
        'assets/icons/${icon.name}.svg',
        package: assetPackage,
        excludeFromSemantics: true,
        colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
      ),
    );
  }
}
