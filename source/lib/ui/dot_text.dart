import 'package:flutter/material.dart' hide Text;

import '../i18n.dart';

/// Nothing-Design: Punktmatrix-Schrift (Ndot 57, liegt in assets/fonts). Nur fuer grosse Akzente
/// (Titel, Zahlen, ab ~20 px); wird bei Platzmangel kleiner statt umzubrechen.
class DotText extends StatelessWidget {
  final String text;
  final double size;
  final Color? color;
  const DotText(this.text, {super.key, this.size = 30, this.color});

  @override
  Widget build(BuildContext context) => FittedBox(
    fit: BoxFit.scaleDown,
    alignment: Alignment.centerLeft,
    child: Text(
      text,
      maxLines: 1,
      softWrap: false,
      style: TextStyle(
        fontFamily: 'Ndot',
        fontSize: size,
        height: 1.0,
        letterSpacing: 0.5,
        color: color,
        fontWeight: FontWeight.w400,
      ),
    ),
  );
}
