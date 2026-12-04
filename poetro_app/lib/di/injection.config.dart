// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

import '../app/authors/author_poems_fetcher/author_poems_fetcher_cubit.dart'
    as _i467;
import '../app/authors/authors_fetcher/authors_fetcher_cubit.dart' as _i902;
import '../app/favorite_poems/favorite_poems_fetcher/favorite_poems_fetcher_cubit.dart'
    as _i310;
import '../app/favorite_poems/toggle_favorite_poem_performer/toggle_favorite_poem_performer_cubit.dart'
    as _i442;
import '../app/home/random_poems_fetcher/random_poems_fetcher_cubit.dart'
    as _i437;
import '../app/poem_details/single_poem_fetcher/single_poem_fetcher_cubit.dart'
    as _i44;
import '../app/reading_history/clear_reading_history_performer/clear_reading_history_performer_cubit.dart'
    as _i303;
import '../app/reading_history/reading_history_fetcher/reading_history_fetcher_cubit.dart'
    as _i518;
import '../app/reading_history/record_read_poem_performer/record_read_poem_performer_cubit.dart'
    as _i15;
import '../app/reading_history/remove_read_poem_performer/remove_read_poem_performer_cubit.dart'
    as _i1010;
import '../app/reading_settings/reading_settings_fetcher/reading_settings_fetcher_cubit.dart'
    as _i860;
import '../app/reading_settings/reading_settings_performer/reading_settings_performer_bloc.dart'
    as _i322;
import '../app/search/poem_search_fetcher/poem_search_fetcher_cubit.dart'
    as _i687;
import '../data/local/app_database.dart' as _i276;
import '../data/remote/api_client.dart' as _i117;
import '../data/remote/api_inspector/api_call_store.dart' as _i875;
import '../data/remote/api_inspector/api_inspector_switch.dart' as _i438;
import '../data/repositories/favorite_poem_repository_impl.dart' as _i369;
import '../data/repositories/poem_repository_impl.dart' as _i185;
import '../data/repositories/reading_history_repository_impl.dart' as _i1058;
import '../data/repositories/reading_settings_repository_impl.dart' as _i682;
import '../domain/repositories/favorite_poem_repository.dart' as _i294;
import '../domain/repositories/poem_repository.dart' as _i1003;
import '../domain/repositories/reading_history_repository.dart' as _i295;
import '../domain/repositories/reading_settings_repository.dart' as _i858;
import '../presentation/toast/toast_manager.dart' as _i483;
import 'register_module.dart' as _i291;

// initializes the registration of main-scope dependencies inside of GetIt
_i174.GetIt $initGetIt(
  _i174.GetIt getIt, {
  String? environment,
  _i526.EnvironmentFilter? environmentFilter,
}) {
  final gh = _i526.GetItHelper(getIt, environment, environmentFilter);
  final registerModule = _$RegisterModule();
  gh.singleton<_i276.AppDatabase>(() => _i276.AppDatabase());
  gh.singleton<_i875.ApiCallStore>(() => _i875.ApiCallStore());
  gh.singleton<_i483.ToastManager>(() => _i483.ToastManager());
  gh.lazySingleton<_i460.SharedPreferencesAsync>(() => registerModule.prefs);
  gh.singleton<_i858.IReadingSettingsRepository>(
    () =>
        _i682.ReadingSettingsRepositoryImpl(gh<_i460.SharedPreferencesAsync>()),
  );
  gh.singleton<_i438.ApiInspectorSwitch>(
    () => _i438.ApiInspectorSwitch(
      gh<_i460.SharedPreferencesAsync>(),
      gh<_i875.ApiCallStore>(),
    ),
  );
  gh.factory<_i860.ReadingSettingsFetcherCubit>(
    () => _i860.ReadingSettingsFetcherCubit(
      gh<_i858.IReadingSettingsRepository>(),
    ),
  );
  gh.factory<_i322.ReadingSettingsPerformerBloc>(
    () => _i322.ReadingSettingsPerformerBloc(
      gh<_i858.IReadingSettingsRepository>(),
    ),
  );
  gh.lazySingleton<_i361.Dio>(
    () => registerModule.dio(
      gh<_i875.ApiCallStore>(),
      gh<_i438.ApiInspectorSwitch>(),
    ),
  );
  gh.singleton<_i295.IReadingHistoryRepository>(
    () => _i1058.ReadingHistoryRepositoryImpl(gh<_i276.AppDatabase>()),
  );
  gh.singleton<_i294.IFavoritePoemRepository>(
    () => _i369.FavoritePoemRepositoryImpl(gh<_i276.AppDatabase>()),
  );
  gh.factory<_i310.FavoritePoemsFetcherCubit>(
    () => _i310.FavoritePoemsFetcherCubit(gh<_i294.IFavoritePoemRepository>()),
  );
  gh.factory<_i442.ToggleFavoritePoemPerformerCubit>(
    () => _i442.ToggleFavoritePoemPerformerCubit(
      gh<_i294.IFavoritePoemRepository>(),
    ),
  );
  gh.singleton<_i117.ApiClient>(() => _i117.ApiClient(gh<_i361.Dio>()));
  gh.singleton<_i1003.IPoemRepository>(
    () => _i185.PoemRepositoryImpl(gh<_i117.ApiClient>()),
  );
  gh.factory<_i303.ClearReadingHistoryPerformerCubit>(
    () => _i303.ClearReadingHistoryPerformerCubit(
      gh<_i295.IReadingHistoryRepository>(),
    ),
  );
  gh.factory<_i518.ReadingHistoryFetcherCubit>(
    () =>
        _i518.ReadingHistoryFetcherCubit(gh<_i295.IReadingHistoryRepository>()),
  );
  gh.factory<_i15.RecordReadPoemPerformerCubit>(
    () => _i15.RecordReadPoemPerformerCubit(
      gh<_i295.IReadingHistoryRepository>(),
    ),
  );
  gh.factory<_i1010.RemoveReadPoemPerformerCubit>(
    () => _i1010.RemoveReadPoemPerformerCubit(
      gh<_i295.IReadingHistoryRepository>(),
    ),
  );
  gh.factory<_i467.AuthorPoemsFetcherCubit>(
    () => _i467.AuthorPoemsFetcherCubit(gh<_i1003.IPoemRepository>()),
  );
  gh.factory<_i902.AuthorsFetcherCubit>(
    () => _i902.AuthorsFetcherCubit(gh<_i1003.IPoemRepository>()),
  );
  gh.factory<_i437.RandomPoemsFetcherCubit>(
    () => _i437.RandomPoemsFetcherCubit(gh<_i1003.IPoemRepository>()),
  );
  gh.factory<_i44.SinglePoemFetcherCubit>(
    () => _i44.SinglePoemFetcherCubit(gh<_i1003.IPoemRepository>()),
  );
  gh.factory<_i687.PoemSearchFetcherCubit>(
    () => _i687.PoemSearchFetcherCubit(gh<_i1003.IPoemRepository>()),
  );
  return getIt;
}

class _$RegisterModule extends _i291.RegisterModule {}
