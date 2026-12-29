import 'package:material_ui/material_ui.dart';

abstract final class AppLayout {
  static const gutter = 20.0;
  static const inset = EdgeInsets.symmetric(horizontal: gutter);
  static const gap = SizedBox(height: 16);
  static const sectionGap = SizedBox(height: 24);
  static const corners = BorderRadius.all(Radius.circular(14));
  static const featureCorners = BorderRadius.all(Radius.circular(22));
}
