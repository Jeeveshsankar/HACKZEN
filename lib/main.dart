import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'app/app.dart';
import 'core/services/backend_service.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  backendService.init();
  runApp(const ProviderScope(child: HackZenApp()));
}
