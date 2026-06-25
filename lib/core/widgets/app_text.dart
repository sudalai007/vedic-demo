import 'package:flutter/material.dart';

/// AppText is a wrapper around the standard Text widget that ensures typography consistency.
class AppText extends StatelessWidget {
  final String text;
  final TextStyle? style;
  final Color? color;
  final double? fontSize;
  final FontWeight? fontWeight;
  final TextAlign? textAlign;
  final TextOverflow? overflow;
  final int? maxLines;

  const AppText(
    this.text, {
    super.key,
    this.style,
    this.color,
    this.fontSize,
    this.fontWeight,
    this.textAlign,
    this.overflow,
    this.maxLines,
  });

  factory AppText.headlineLarge(String text, {Color? color, TextAlign? textAlign, TextOverflow? overflow, int? maxLines, FontWeight? fontWeight}) =>
      AppText(text, style: const TextStyle(), fontSize: 30, fontWeight: fontWeight ?? FontWeight.bold, color: color, textAlign: textAlign, overflow: overflow, maxLines: maxLines);

  factory AppText.headlineMedium(String text, {Color? color, TextAlign? textAlign, TextOverflow? overflow, int? maxLines, FontWeight? fontWeight}) =>
      AppText(text, style: const TextStyle(), fontSize: 22, fontWeight: fontWeight ?? FontWeight.w600, color: color, textAlign: textAlign, overflow: overflow, maxLines: maxLines);

  factory AppText.titleLarge(String text, {Color? color, TextAlign? textAlign, TextOverflow? overflow, int? maxLines, FontWeight? fontWeight}) =>
      AppText(text, style: const TextStyle(), fontSize: 18, fontWeight: fontWeight ?? FontWeight.w600, color: color, textAlign: textAlign, overflow: overflow, maxLines: maxLines);

  factory AppText.titleMedium(String text, {Color? color, TextAlign? textAlign, TextOverflow? overflow, int? maxLines, FontWeight? fontWeight}) =>
      AppText(text, style: const TextStyle(), fontSize: 15, fontWeight: fontWeight ?? FontWeight.w500, color: color, textAlign: textAlign, overflow: overflow, maxLines: maxLines);

  factory AppText.bodyLarge(String text, {Color? color, TextAlign? textAlign, TextOverflow? overflow, int? maxLines, FontWeight? fontWeight}) =>
      AppText(text, style: const TextStyle(), fontSize: 15, fontWeight: fontWeight ?? FontWeight.normal, color: color, textAlign: textAlign, overflow: overflow, maxLines: maxLines);

  factory AppText.bodyMedium(String text, {Color? color, TextAlign? textAlign, TextOverflow? overflow, int? maxLines, FontWeight? fontWeight}) =>
      AppText(text, style: const TextStyle(), fontSize: 13, fontWeight: fontWeight ?? FontWeight.normal, color: color, textAlign: textAlign, overflow: overflow, maxLines: maxLines);

  factory AppText.bodySmall(String text, {Color? color, TextAlign? textAlign, TextOverflow? overflow, int? maxLines, FontWeight? fontWeight}) =>
      AppText(text, style: const TextStyle(), fontSize: 11, fontWeight: fontWeight ?? FontWeight.normal, color: color, textAlign: textAlign, overflow: overflow, maxLines: maxLines);

  @override
  Widget build(BuildContext context) {
    // Resolve base style from Theme textTheme
    TextStyle resolvedStyle = style ?? Theme.of(context).textTheme.bodyMedium ?? const TextStyle();
    
    // Apply overriding font options
    return Text(
      text,
      textAlign: textAlign,
      overflow: overflow,
      maxLines: maxLines,
      style: resolvedStyle.copyWith(
        color: color,
        fontSize: fontSize,
        fontWeight: fontWeight,
      ),
    );
  }
}
