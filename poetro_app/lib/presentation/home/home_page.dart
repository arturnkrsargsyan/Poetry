import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poetro_app/app/home/random_poems_fetcher/random_poems_fetcher_cubit.dart';
import 'package:poetro_app/di/injection.dart';
import 'package:poetro_app/presentation/drawer/app_drawer.dart';
import 'package:poetro_app/presentation/home/widgets/random_poems_list.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<RandomPoemsFetcherCubit>(),
      child: const Scaffold(drawer: AppDrawer(), body: RandomPoemsList()),
    );
  }
}
