import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poetro_app/app/reading_settings/reading_settings_performer/reading_settings_performer_bloc.dart';
import 'package:poetro_app/di/injection.dart';
import 'package:poetro_app/presentation/reading_settings/widgets/reading_settings_controls.dart';
import 'package:poetro_app/presentation/theme/app_colors.dart';
import 'package:poetro_app/presentation/toast/toast_manager.dart';

/// Opens the reading settings over the poem. The dimming is light, so the
/// poem behind stays readable and shows each change live.
Future<void> showReadingSettingsSheet(BuildContext context) =>
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      backgroundColor: AppColors.card,
      barrierColor: AppColors.ink.withValues(alpha: 0.08),
      builder: (_) => BlocProvider(
        create: (_) => getIt<ReadingSettingsPerformerBloc>(),
        child:
            BlocListener<
              ReadingSettingsPerformerBloc,
              ReadingSettingsPerformerState
            >(
              listener: (_, state) =>
                  state.mapOrNull(failure: (f) => toasts.error(f.message)),
              child: const SafeArea(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(24, 0, 24, 16),
                  child: ReadingSettingsControls(),
                ),
              ),
            ),
      ),
    );
