// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../../features/deck_creation/presentation/create_deck_store.dart'
    as _i946;
import '../../features/library/data/library_repository.dart' as _i1032;
import '../../features/library/presentation/library_store.dart' as _i621;
import '../../features/stats/presentation/stats_store.dart' as _i407;
import '../../features/study/presentation/study_store.dart' as _i969;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i407.StatsStore>(() => _i407.StatsStore());
    gh.lazySingleton<_i969.StudyStore>(() => _i969.StudyStore());
    gh.lazySingleton<_i1032.LibraryRepository>(
      () => _i1032.LibraryRepositoryImpl(),
    );
    gh.lazySingleton<_i621.LibraryStore>(
      () => _i621.LibraryStore(gh<_i1032.LibraryRepository>()),
    );
    gh.lazySingleton<_i946.CreateDeckStore>(
      () => _i946.CreateDeckStore(gh<_i621.LibraryStore>()),
    );
    return this;
  }
}
