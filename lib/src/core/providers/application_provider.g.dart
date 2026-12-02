// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'application_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(restClient)
final restClientProvider = RestClientProvider._();

final class RestClientProvider
    extends $FunctionalProvider<RestClient, RestClient, RestClient>
    with $Provider<RestClient> {
  RestClientProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'restClientProvider',
          isAutoDispose: false,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$restClientHash();

  @$internal
  @override
  $ProviderElement<RestClient> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  RestClient create(Ref ref) {
    return restClient(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RestClient value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RestClient>(value),
    );
  }
}

String _$restClientHash() => r'9ac7d91d216dbfa8d4c4a1dfc24e01b38bf3f0a5';

@ProviderFor(userRepository)
final userRepositoryProvider = UserRepositoryProvider._();

final class UserRepositoryProvider
    extends $FunctionalProvider<UserRepository, UserRepository, UserRepository>
    with $Provider<UserRepository> {
  UserRepositoryProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'userRepositoryProvider',
          isAutoDispose: false,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$userRepositoryHash();

  @$internal
  @override
  $ProviderElement<UserRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  UserRepository create(Ref ref) {
    return userRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(UserRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<UserRepository>(value),
    );
  }
}

String _$userRepositoryHash() => r'1090ee38f89dfb23cb1bb567462b99372ac93cc8';

@ProviderFor(userLoginService)
final userLoginServiceProvider = UserLoginServiceProvider._();

final class UserLoginServiceProvider extends $FunctionalProvider<
    UserLoginService,
    UserLoginService,
    UserLoginService> with $Provider<UserLoginService> {
  UserLoginServiceProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'userLoginServiceProvider',
          isAutoDispose: false,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$userLoginServiceHash();

  @$internal
  @override
  $ProviderElement<UserLoginService> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  UserLoginService create(Ref ref) {
    return userLoginService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(UserLoginService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<UserLoginService>(value),
    );
  }
}

String _$userLoginServiceHash() => r'3b64f21b060001f1ea39249a947d41e285091f7c';

@ProviderFor(getMe)
final getMeProvider = GetMeProvider._();

final class GetMeProvider extends $FunctionalProvider<AsyncValue<UserModel>,
        UserModel, FutureOr<UserModel>>
    with $FutureModifier<UserModel>, $FutureProvider<UserModel> {
  GetMeProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'getMeProvider',
          isAutoDispose: false,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$getMeHash();

  @$internal
  @override
  $FutureProviderElement<UserModel> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<UserModel> create(Ref ref) {
    return getMe(ref);
  }
}

String _$getMeHash() => r'754137d5d72ac0ed42f828fb1c86cc560ec99c15';

@ProviderFor(barbershopRepository)
final barbershopRepositoryProvider = BarbershopRepositoryProvider._();

final class BarbershopRepositoryProvider extends $FunctionalProvider<
    BarbershopRepository,
    BarbershopRepository,
    BarbershopRepository> with $Provider<BarbershopRepository> {
  BarbershopRepositoryProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'barbershopRepositoryProvider',
          isAutoDispose: false,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$barbershopRepositoryHash();

  @$internal
  @override
  $ProviderElement<BarbershopRepository> $createElement(
          $ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  BarbershopRepository create(Ref ref) {
    return barbershopRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BarbershopRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BarbershopRepository>(value),
    );
  }
}

String _$barbershopRepositoryHash() =>
    r'd5d2591acd359235e52e85bffb3932bc68db1d12';

@ProviderFor(getMyBarbershop)
final getMyBarbershopProvider = GetMyBarbershopProvider._();

final class GetMyBarbershopProvider extends $FunctionalProvider<
        AsyncValue<BarbershopModel>, BarbershopModel, FutureOr<BarbershopModel>>
    with $FutureModifier<BarbershopModel>, $FutureProvider<BarbershopModel> {
  GetMyBarbershopProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'getMyBarbershopProvider',
          isAutoDispose: false,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$getMyBarbershopHash();

  @$internal
  @override
  $FutureProviderElement<BarbershopModel> $createElement(
          $ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<BarbershopModel> create(Ref ref) {
    return getMyBarbershop(ref);
  }
}

String _$getMyBarbershopHash() => r'34818126ae69e7bf9e9d8b210fb06757aa260b6b';

@ProviderFor(logout)
final logoutProvider = LogoutProvider._();

final class LogoutProvider
    extends $FunctionalProvider<AsyncValue<void>, void, FutureOr<void>>
    with $FutureModifier<void>, $FutureProvider<void> {
  LogoutProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'logoutProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$logoutHash();

  @$internal
  @override
  $FutureProviderElement<void> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<void> create(Ref ref) {
    return logout(ref);
  }
}

String _$logoutHash() => r'54d1820f5da4daa7f48a61a71c9f920a4a379bfc';

@ProviderFor(scheduleRepository)
final scheduleRepositoryProvider = ScheduleRepositoryProvider._();

final class ScheduleRepositoryProvider extends $FunctionalProvider<
    ScheduleRepository,
    ScheduleRepository,
    ScheduleRepository> with $Provider<ScheduleRepository> {
  ScheduleRepositoryProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'scheduleRepositoryProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$scheduleRepositoryHash();

  @$internal
  @override
  $ProviderElement<ScheduleRepository> $createElement(
          $ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ScheduleRepository create(Ref ref) {
    return scheduleRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ScheduleRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ScheduleRepository>(value),
    );
  }
}

String _$scheduleRepositoryHash() =>
    r'e710b1b89f35a010d06b11e3638e1161543a13be';
