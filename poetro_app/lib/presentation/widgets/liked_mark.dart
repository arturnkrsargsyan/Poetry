import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poetro_app/app/favorite_poems/favorite_poems_fetcher/favorite_poems_fetcher_cubit.dart';
import 'package:poetro_app/domain/entities/poem_entity.dart';
import 'package:poetro_app/presentation/theme/app_colors.dart';

/// Whether [poem] is liked, from the app-wide favorites. Rebuilds the
/// caller only when this poem's own answer changes.
bool isLiked(BuildContext context, PoemEntity poem) => context.select(
  (FavoritePoemsFetcherCubit cubit) => cubit.state.contains(poem) ?? false,
);

/// Small filled plum heart, followed by a gap; nothing when not liked.
class LikedMark extends StatelessWidget {
  final PoemEntity poem;

  const LikedMark({super.key, required this.poem});

  @override
  Widget build(BuildContext context) {
    if (!isLiked(context, poem)) return const SizedBox.shrink();

    return const Padding(
      padding: EdgeInsets.only(right: 6),
      child: Icon(
        Icons.favorite,
        size: 14,
        color: AppColors.plum,
        semanticLabel: 'Favorite',
      ),
    );
  }
}
