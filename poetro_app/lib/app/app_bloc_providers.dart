import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:poetro_app/app/saved_poems/saved_poems_bloc.dart';
import 'package:poetro_app/di/injection.dart';

/// Blocs shared across several screens. Screen-only blocs are provided by
/// their page instead.
class AppBlocProviders extends StatelessWidget {
  final Widget child;

  const AppBlocProviders({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<SavedPoemsBloc>(create: (_) => getIt<SavedPoemsBloc>()),
      ],
      child: child,
    );
  }
}
