import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poetro_app/app/home/random_poems_fetcher/random_poems_fetcher_cubit.dart';
import 'package:poetro_app/di/injection.dart';
import 'package:poetro_app/presentation/drawer/app_drawer.dart';
import 'package:poetro_app/presentation/home/widgets/random_poems_list.dart';
import 'package:poetro_app/presentation/router/app_routes.dart';
import 'package:poetro_app/presentation/theme/app_colors.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<RandomPoemsFetcherCubit>(),
      child: Scaffold(
        extendBody: true,
        drawer: const AppDrawer(),
        backgroundColor: AppColors.backgroundColor,
        appBar: AppBar(
          backgroundColor: AppColors.backgroundColor,
          title: const Text('Home Screen'),
          actions: [
            IconButton(
              onPressed: () => context.push(AppRoutes.favoritePoems.fullPath),
              icon: const Icon(Icons.bookmark),
            ),
            IconButton(onPressed: () {}, icon: const Icon(Icons.search)),
          ],
        ),
        body: const RandomPoemsList(),
      ),
    );
  }
}
