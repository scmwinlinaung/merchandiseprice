import 'package:flutter/material.dart';

extension ContextExtensions on BuildContext {
  get queryData => MediaQuery.of(this);
  get screenWidth => queryData.size.width;
  get screenHeight => queryData.size.height;
}
