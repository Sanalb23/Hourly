import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hourly/common/app_colors.dart';

class BigNumberText extends StatelessWidget {
  final String text;
  final Color? color;
  const BigNumberText({super.key, required this.text, this.color});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: GoogleFonts.roboto(
        textStyle: TextStyle(
          fontSize: 30,
          fontWeight: FontWeight.w700,
          color: color ?? AppColors.titleText,
        ),
      ),
    );
  }
}
