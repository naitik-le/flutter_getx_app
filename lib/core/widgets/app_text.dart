import 'package:flutter/material.dart';
import '../extensions/size_extensions.dart';

enum AppTextType {
  display,
  h1,
  h2,
  h3,
  bodyLarge,
  bodyMedium,
  bodySmall,
  button,
  label,
}

class AppText extends StatelessWidget {
  final String text;
  final AppTextType type;
  final Color? color;
  final TextAlign? textAlign;
  final TextOverflow? overflow;
  final int? maxLines;
  final double? height;
  final FontWeight? fontWeight;

  const AppText(
    this.text, {
    super.key,
    this.type = AppTextType.bodyMedium,
    this.color,
    this.textAlign,
    this.overflow,
    this.maxLines,
    this.height,
    this.fontWeight,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    TextStyle? style;

    switch (type) {
      case AppTextType.display:
        style = theme.textTheme.displayLarge;
        break;
      case AppTextType.h1:
        style = theme.textTheme.titleLarge;
        break;
      case AppTextType.h2:
        style = theme.textTheme.titleMedium;
        break;
      case AppTextType.h3:
        style = theme.textTheme.titleSmall;
        break;
      case AppTextType.bodyLarge:
        style = theme.textTheme.bodyLarge;
        break;
      case AppTextType.bodyMedium:
        style = theme.textTheme.bodyMedium;
        break;
      case AppTextType.bodySmall:
        style = theme.textTheme.bodySmall;
        break;
      case AppTextType.button:
        style = theme.textTheme.labelLarge; // Fallback or button custom style
        break;
      case AppTextType.label:
        style = theme.textTheme.labelMedium;
        break;
    }

    if (style != null) {
      final double? responsiveFontSize = style.fontSize?.sp;
      style = style.copyWith(
        color: color,
        height: height,
        fontWeight: fontWeight,
        fontSize: responsiveFontSize,
      );
    }

    return Text(
      text,
      style: style,
      textAlign: textAlign,
      overflow: overflow,
      maxLines: maxLines,
    );
  }
}
