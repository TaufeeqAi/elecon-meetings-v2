// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i558;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:local_auth/local_auth.dart' as _i152;

import 'core/di/register_module.dart' as _i854;
import 'core/network/api_client.dart' as _i871;
import 'core/network/interceptors/auth_interceptor.dart' as _i1023;
import 'core/network/interceptors/cors_interceptor.dart' as _i97;
import 'core/network/websockets/websocket_manager.dart' as _i471;
import 'core/storage/secure_storage.dart' as _i682;
import 'features/auth/data/datasources/auth_local_datasource.dart' as _i1043;
import 'features/auth/data/datasources/auth_remote_datasource.dart' as _i588;
import 'features/auth/data/repositories/auth_repository_impl.dart' as _i111;
import 'features/auth/domain/repositories/auth_repository.dart' as _i1015;
import 'features/auth/domain/usecases/login_usecase.dart' as _i206;
import 'features/auth/domain/usecases/refresh_token_usecase.dart' as _i723;
import 'features/auth/domain/usecases/register_usecase.dart' as _i693;

extension GetItInjectableX on _i174.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    final registerModule = _$RegisterModule();
    gh.lazySingleton<_i361.Dio>(() => registerModule.dio);
    gh.lazySingleton<_i558.FlutterSecureStorage>(
        () => registerModule.secureStorage);
    gh.lazySingleton<_i152.LocalAuthentication>(
        () => registerModule.localAuthentication);
    gh.lazySingleton<_i97.CorsInterceptor>(
        () => registerModule.corsInterceptor);
    gh.lazySingleton<_i871.ApiClient>(() => _i871.ApiClient());
    gh.factory<_i682.SecureStorage>(
        () => _i682.SecureStorageImpl(gh<_i558.FlutterSecureStorage>()));
    gh.factory<_i588.AuthRemoteDataSource>(
        () => _i588.AuthRemoteDataSourceImpl(apiClient: gh<_i871.ApiClient>()));
    gh.factory<_i1043.AuthLocalDataSource>(() => _i1043.AuthLocalDataSourceImpl(
          secureStorage: gh<_i682.SecureStorage>(),
          auth: gh<_i152.LocalAuthentication>(),
        ));
    gh.factory<_i1023.AuthInterceptor>(
        () => _i1023.AuthInterceptor(gh<_i682.SecureStorage>()));
    gh.factory<_i471.WebSocketManager>(
        () => _i471.WebSocketManager(gh<_i682.SecureStorage>()));
    gh.factory<_i1015.AuthRepository>(() => _i111.AuthRepositoryImpl(
          remoteDataSource: gh<_i588.AuthRemoteDataSource>(),
          localDataSource: gh<_i1043.AuthLocalDataSource>(),
        ));
    gh.factory<_i206.LoginUseCase>(
        () => _i206.LoginUseCase(gh<_i1015.AuthRepository>()));
    gh.factory<_i723.RefreshTokenUseCase>(
        () => _i723.RefreshTokenUseCase(gh<_i1015.AuthRepository>()));
    gh.factory<_i693.RegisterUseCase>(
        () => _i693.RegisterUseCase(gh<_i1015.AuthRepository>()));
    return this;
  }
}

class _$RegisterModule extends _i854.RegisterModule {}
