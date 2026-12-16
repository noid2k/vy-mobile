import 'package:flutter/material.dart';
import 'package:vy_mobile/app.dart';
import 'package:vy_mobile/core/di/injection.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();
  runApp(const VyApp());
}
