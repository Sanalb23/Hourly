import 'package:flutter/material.dart';

extension ThemeExtensions on BuildContext {
  TextTheme get tt => Theme.of(this).textTheme;

  Size get screenSize => MediaQuery.of(this).size;
}
