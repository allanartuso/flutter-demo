// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i1;
import 'package:injectable/injectable.dart' as _i2;

import '../../../app/error_interceptor.dart' as _i16;
import '../../../libs/data-access/user/state/user_effects.dart' as _i13;
import '../../../libs/data-access/user/user_facade.dart' as _i14;
import '../../../libs/data-access/user/user_repository.dart' as _i7;
import '../../../libs/data-access/users/state/users_effects.dart' as _i10;
import '../../../libs/data-access/users/users_facade.dart' as _i11;
import '../../../libs/data-access/users/users_repository.dart' as _i8;
import '../../data-access/auth/auth_facade.dart' as _i15;
import '../../data-access/auth/auth_interceptor.dart' as _i17;
import '../../data-access/auth/auth_repository.dart' as _i9;
import '../../data-access/auth/google_auth.dart' as _i3;
import '../../data-access/auth/state/auth_effects.dart' as _i12;
import '../../data-access/rest/rest_service.dart' as _i6;
import '../../data-access/rest/secure_device_storage.dart' as _i4;
import 'app_config.dart' as _i5;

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
    gh.singleton<_i3.GoogleAuth>(() => _i3.GoogleAuth());
    gh.singleton<_i4.SecureDeviceStorage>(() => _i4.SecureDeviceStorage());
    gh.singleton<_i5.IConfig>(() => _i5.AppConfig());
    gh.singleton<_i6.HttpService>(() => _i6.HttpService(gh<_i5.IConfig>()));
    gh.singleton<_i7.UserRepository>(
        () => _i7.UserRepository(httpService: gh<_i6.HttpService>()));
    gh.singleton<_i8.UsersRepository>(
        () => _i8.UsersRepository(httpService: gh<_i6.HttpService>()));
    gh.singleton<_i9.AuthRepository>(
        () => _i9.AuthRepository(gh<_i6.HttpService>()));
    gh.singleton<_i10.UsersEffects>(
        () => _i10.UsersEffects(repository: gh<_i8.UsersRepository>()));
    gh.singleton<_i11.UsersFacade>(
        () => _i11.UsersFacade(effects: gh<_i10.UsersEffects>()));
    gh.singleton<_i12.AuthEffects>(() => _i12.AuthEffects(
          gh<_i3.GoogleAuth>(),
          gh<_i9.AuthRepository>(),
          gh<_i4.SecureDeviceStorage>(),
        ));
    gh.singleton<_i13.UserEffects>(
        () => _i13.UserEffects(repository: gh<_i7.UserRepository>()));
    gh.singleton<_i14.UserFacade>(
        () => _i14.UserFacade(effects: gh<_i13.UserEffects>()));
    gh.singleton<_i15.AuthFacade>(() => _i15.AuthFacade(
          gh<_i12.AuthEffects>(),
          gh<_i4.SecureDeviceStorage>(),
        ));
    gh.singleton<_i16.ErrorInterceptor>(
        () => _i16.ErrorInterceptor(gh<_i15.AuthFacade>()));
    gh.singleton<_i17.AuthInterceptor>(
        () => _i17.AuthInterceptor(gh<_i15.AuthFacade>()));
    return this;
  }
}
