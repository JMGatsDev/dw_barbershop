// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_register_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(userRegisterAdmService)
final userRegisterAdmServiceProvider = UserRegisterAdmServiceProvider._();

final class UserRegisterAdmServiceProvider extends $FunctionalProvider<
    UserRegisterAdmService,
    UserRegisterAdmService,
    UserRegisterAdmService> with $Provider<UserRegisterAdmService> {
  UserRegisterAdmServiceProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'userRegisterAdmServiceProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$userRegisterAdmServiceHash();

  @$internal
  @override
  $ProviderElement<UserRegisterAdmService> $createElement(
          $ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  UserRegisterAdmService create(Ref ref) {
    return userRegisterAdmService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(UserRegisterAdmService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<UserRegisterAdmService>(value),
    );
  }
}

String _$userRegisterAdmServiceHash() =>
    r'3fc7cce87e9c4bffbc283df737d20246d9ac6a79';
