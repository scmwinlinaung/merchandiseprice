import 'package:flutter/material.dart';

extension ContextExtensions on BuildContext {
  get queryData => MediaQuery.of(this);
  get width => queryData.size.width;
  get height => queryData.size.height;
}
