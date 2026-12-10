import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// theme mode
final themeModeProvider = StateProvider<ThemeMode>((ref) => ThemeMode.system);
