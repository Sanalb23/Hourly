import 'package:flutter/services.dart';

void copyToClipboard(String text) async {
  await Clipboard.setData(ClipboardData(text: text));
}
