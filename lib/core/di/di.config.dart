// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i1;
import 'package:injectable/injectable.dart' as _i2;

import '../../data/datasource/ArticlesDataSource.dart' as _i6;
import '../../data/datasource/SourcesDataSource.dart' as _i4;
import '../../data/datasource_impl/ArticlesApiDataSourceImpl.dart' as _i7;
import '../../data/datasource_impl/SourcesDataSourceImpl.dart' as _i5;
import '../../data/repository_impl/ArticlesRepoImpl.dart' as _i11;
import '../../data/repository_impl/SourcesRepoImpl.dart' as _i9;
import '../../repository/ArticlesRepo.dart' as _i10;
import '../../repository/SourcesRepo.dart' as _i8;
import '../../ui/home/widgets/ArticlesList/viewModel/ArticlesViewModel.dart'
    as _i13;
import '../../ui/home/widgets/CategoryDetails/viewModel/CategoryDetailsViewModel.dart'
    as _i12;
import '../remote/network/ApiManager.dart' as _i3;

extension GetItInjectableX on _i1.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  _i1.GetIt init({
    String? environment,
    _i2.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i2.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    gh.singleton<_i3.ApiManager>(() => _i3.ApiManager());
    gh.factory<_i4.SourcesDataSource>(
        () => _i5.SourcesDataSourceApiImpl(gh<_i3.ApiManager>()));
    gh.factory<_i6.ArticlesDataSource>(
        () => _i7.ArticlesApiDataSourceImpl(gh<_i3.ApiManager>()));
    gh.factory<_i8.SourcesRepo>(
        () => _i9.SourcesRepoImpl(gh<_i4.SourcesDataSource>()));
    gh.factory<_i10.ArticlesRepo>(
        () => _i11.ArticlesRepoImpl(gh<_i6.ArticlesDataSource>()));
    gh.factory<_i12.CategoryDetailsViewModel>(
        () => _i12.CategoryDetailsViewModel(gh<_i8.SourcesRepo>()));
    gh.factory<_i13.ArticlesViewModel>(
        () => _i13.ArticlesViewModel(gh<_i10.ArticlesRepo>()));
    return this;
  }
}
