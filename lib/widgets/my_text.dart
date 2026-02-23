import 'package:flutter/material.dart';

class MyText extends StatelessWidget {
  final String text;
  final double? size;
  final FontWeight? weight;
  final Color? color;
  final double? height;
  final TextAlign? align;
  final FontStyle? style;

  const MyText({
    super.key,
    required this.text,
    this.size,
    this.weight,
    this.color,
    this.align,
    this.height, 
    this.style,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: align,
      style: TextStyle(
        fontSize: size,
        fontWeight: weight,
        color: color ?? Colors.black,
        height: height ?? 2,
        fontStyle: style ?? FontStyle.normal,
      ),
    );
  }
}
