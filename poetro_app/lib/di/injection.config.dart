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

import '../app/home/random_poems_fetcher_cubit.dart' as _i818;
import '../app/poem_details/poem_fetcher_cubit.dart' as _i371;
import '../app/saved_poems/save_poem_performer_cubit.dart' as _i613;
import '../app/saved_poems/saved_poems_fetcher_cubit.dart' as _i12;
import '../data/local/app_database.dart' as _i276;
import '../data/local/poetry_local_data_source.dart' as _i214;
import '../data/remote/poetry_remote_data_source.dart' as _i675;
import '../data/repositories/poetry_repository_impl.dart' as _i1036;
import '../domain/repositories/poetry_repository.dart' as _i434;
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
  gh.lazySingleton<_i361.Dio>(() => registerModule.dio);
  gh.singleton<_i675.PoetryRemoteDataSource>(
    () => _i675.PoetryRemoteDataSource(gh<_i361.Dio>()),
  );
  gh.singleton<_i214.PoetryLocalDataSource>(
    () => _i214.PoetryLocalDataSource(gh<_i276.AppDatabase>()),
  );
  gh.singleton<_i434.IPoetryRepository>(
    () => _i1036.PoetryRepositoryImpl(
      gh<_i675.PoetryRemoteDataSource>(),
      gh<_i214.PoetryLocalDataSource>(),
    ),
  );
  gh.factory<_i818.RandomPoemsFetcherCubit>(
    () => _i818.RandomPoemsFetcherCubit(gh<_i434.IPoetryRepository>()),
  );
  gh.factory<_i371.PoemFetcherCubit>(
    () => _i371.PoemFetcherCubit(gh<_i434.IPoetryRepository>()),
  );
  gh.factory<_i613.SavePoemPerformerCubit>(
    () => _i613.SavePoemPerformerCubit(gh<_i434.IPoetryRepository>()),
  );
  gh.factory<_i12.SavedPoemsFetcherCubit>(
    () => _i12.SavedPoemsFetcherCubit(gh<_i434.IPoetryRepository>()),
  );
  return getIt;
}

class _$RegisterModule extends _i291.RegisterModule {}
