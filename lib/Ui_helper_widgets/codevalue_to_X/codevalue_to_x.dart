import 'package:flutter/material.dart';

IconData codeValueToIcon(int code) {
  return IconData(code, fontFamily: 'MaterialIcons');
}

int IconToCodeValue({required IconData icon}) {
  return icon.codePoint;
}
