import 'package:flutter/material.dart';
import 'package:humhum_admin/models/data/admin.dart';

class ApplicationStore {
  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  Admin? admin;
}
