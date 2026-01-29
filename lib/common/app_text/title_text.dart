import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hourly/common/app_colors.dart';

class TitleText extends StatelessWidget {
  final String text;
  const TitleText({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: GoogleFonts.roboto(
        textStyle: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: AppColors.titleText,
        ),
      ),
    );
  }
}
