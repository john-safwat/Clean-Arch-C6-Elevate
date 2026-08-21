// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:flutter/material.dart' as _i409;
import 'package:flutter/services.dart' as _i281;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

import '../../data/api/commerce_api_client.dart' as _i192;
import '../../data/datasource/contract/commerce_local_datasource.dart' as _i23;
import '../../data/datasource/impl/commerce_local_datasource_impl.dart'
    as _i454;
import '../../data/mapper/commerce_mapper.dart' as _i100;
import '../../data/repo/home_repo_impl.dart' as _i330;
import '../../domain/repo/home_repo.dart' as _i645;
import '../../domain/use_case/get_banners_use_case.dart' as _i803;
import '../../domain/use_case/get_categories_use_case.dart' as _i351;
import '../../presentation/home_cubit.dart' as _i1064;
import '../network/auth_interceptor.dart' as _i908;
import '../theme/app_colors.dart' as _i57;
import '../theme/app_theme.dart' as _i1025;
import '../utils/app_config_provider.dart' as _i624;
import '../utils/decoder.dart' as _i110;
import 'asset_bundle_module.dart' as _i44;
import 'network_module.dart' as _i567;
import 'storage_module.dart' as _i371;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final storageModule = _$StorageModule();
    final assetBundleModule = _$AssetBundleModule();
    final networkModule = _$NetworkModule();
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => storageModule.getSharedPref(),
      preResolve: true,
    );
    gh.factory<_i110.Decoder>(() => _i110.Decoder());
    gh.factory<_i100.CommerceMapper>(() => _i100.CommerceMapper());
    gh.singleton<_i409.AssetBundle>(
      () => assetBundleModule.provideAssetBundle(),
    );
    gh.singleton<_i361.Dio>(() => networkModule.provideDio());
    gh.factory<_i908.AuthInterceptor>(
      () => _i908.AuthInterceptor(gh<_i460.SharedPreferences>()),
    );
    gh.factory<_i624.AppConfigProvider>(
      () => _i624.AppConfigProvider(gh<_i460.SharedPreferences>()),
    );
    gh.factory<_i23.CommerceLocalDatasource>(
      () => _i454.CommerceLocalDatasourceImpl(
        gh<_i281.AssetBundle>(),
        gh<_i110.Decoder>(),
      ),
    );
    gh.singleton<_i192.CommerceApiClient>(
      () => _i192.CommerceApiClient(gh<_i361.Dio>()),
    );
    gh.factory<_i1025.AppTheme>(() => _i1025.AppTheme(gh<_i57.AppColors>()));
    gh.factory<_i645.HomeRepo>(
      () => _i330.HomeRepoImpl(
        gh<_i23.CommerceLocalDatasource>(),
        gh<_i100.CommerceMapper>(),
        gh<_i192.CommerceApiClient>(),
      ),
    );
    gh.factory<_i803.GetBannersUseCase>(
      () => _i803.GetBannersUseCase(gh<_i645.HomeRepo>()),
    );
    gh.factory<_i351.GetCategoriesUseCase>(
      () => _i351.GetCategoriesUseCase(gh<_i645.HomeRepo>()),
    );
    gh.factory<_i1064.HomeBloc>(
      () => _i1064.HomeBloc(
        gh<_i803.GetBannersUseCase>(),
        gh<_i351.GetCategoriesUseCase>(),
      ),
    );
    return this;
  }
}

class _$StorageModule extends _i371.StorageModule {}

class _$AssetBundleModule extends _i44.AssetBundleModule {}

class _$NetworkModule extends _i567.NetworkModule {}
