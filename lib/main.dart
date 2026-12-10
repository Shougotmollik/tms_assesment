import 'package:flutter/material.dart';
import 'package:ten_ms_assessment/app/app_bootstrap.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(await bootstrapApp());
}
