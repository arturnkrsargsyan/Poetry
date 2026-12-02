import 'package:flutter/widgets.dart';
import 'package:poetro_app/app/app_bloc_providers.dart';
import 'package:poetro_app/di/injection.dart';
import 'package:poetro_app/presentation/app.dart';

void main() {
  configureDependencies();

  runApp(const AppBlocProviders(child: PoetroApp()));
}
