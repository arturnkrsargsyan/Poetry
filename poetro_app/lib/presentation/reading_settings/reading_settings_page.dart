import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poetro_app/app/reading_settings/reading_settings_fetcher/reading_settings_fetcher_cubit.dart';
import 'package:poetro_app/app/reading_settings/reading_settings_performer/reading_settings_performer_bloc.dart';
import 'package:poetro_app/di/injection.dart';
import 'package:poetro_app/presentation/reading_settings/poem_text_style.dart';
import 'package:poetro_app/presentation/reading_settings/widgets/reading_settings_controls.dart';
import 'package:poetro_app/presentation/toast/toast_manager.dart';

/// The reading settings as a page, with a sample stanza that follows every
/// change.
class ReadingSettingsPage extends StatelessWidget {
  const ReadingSettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ReadingSettingsPerformerBloc>(),
      child:
          BlocListener<
            ReadingSettingsPerformerBloc,
            ReadingSettingsPerformerState
          >(
            listener: (_, state) =>
                state.mapOrNull(failure: (f) => toasts.error(f.message)),
            child: Scaffold(
              appBar: AppBar(title: const Text('Reading settings')),
              body: ListView(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
                children: const [
                  _Preview(),
                  SizedBox(height: 28),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8),
                    child: ReadingSettingsControls(),
                  ),
                ],
              ),
            ),
          ),
    );
  }
}

/// A stanza set exactly as poems will be.
class _Preview extends StatelessWidget {
  const _Preview();

  static const _stanza = [
    'Hope is the thing with feathers',
    'That perches in the soul,',
    'And sings the tune without the words,',
    'And never stops at all,',
  ];

  @override
  Widget build(BuildContext context) {
    final style = context.select(
      (ReadingSettingsFetcherCubit cubit) => cubit.state.settings.poemLineStyle,
    );

    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
        // Animates size, spacing and font changes instead of jumping.
        child: AnimatedDefaultTextStyle(
          duration: const Duration(milliseconds: 180),
          style: style,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [for (final line in _stanza) Text(line)],
          ),
        ),
      ),
    );
  }
}
