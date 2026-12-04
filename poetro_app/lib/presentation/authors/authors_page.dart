import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poetro_app/app/authors/authors_fetcher/authors_fetcher_cubit.dart';
import 'package:poetro_app/di/injection.dart';
import 'package:poetro_app/presentation/authors/widgets/authors_list.dart';
import 'package:poetro_app/presentation/widgets/feed_message.dart';
import 'package:poetro_app/presentation/widgets/skeleton_data.dart';
import 'package:skeletonizer/skeletonizer.dart';

/// Every poet in the library, A–Z, grouped by first letter.
class AuthorsPage extends StatelessWidget {
  const AuthorsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<AuthorsFetcherCubit>()..fetch(),
      child: Scaffold(
        appBar: AppBar(title: const Text('Authors')),
        body: BlocBuilder<AuthorsFetcherCubit, AuthorsFetcherState>(
          builder: (context, state) => state.maybeMap(
            failure: (_) => FeedMessage(
              title: "Couldn't load authors",
              body: 'Check your internet connection and try again.',
              actionLabel: 'Try again',
              onAction: context.read<AuthorsFetcherCubit>().fetch,
            ),
            orElse: () {
              final authors = state.mapOrNull(loaded: (s) => s.authors);
              return Skeletonizer(
                enabled: authors == null,
                child: AuthorsList(authors: authors ?? SkeletonData.authors),
              );
            },
          ),
        ),
      ),
    );
  }
}
