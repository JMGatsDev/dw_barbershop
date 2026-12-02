// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_register_vm.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(UserRegisterVm)
final userRegisterVmProvider = UserRegisterVmProvider._();

final class UserRegisterVmProvider
    extends $NotifierProvider<UserRegisterVm, UserRegisterStateStatus> {
  UserRegisterVmProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'userRegisterVmProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$userRegisterVmHash();

  @$internal
  @override
  UserRegisterVm create() => UserRegisterVm();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(UserRegisterStateStatus value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<UserRegisterStateStatus>(value),
    );
  }
}

String _$userRegisterVmHash() => r'27e570454fd3d968627b22ce02c39c338bad131e';

abstract class _$UserRegisterVm extends $Notifier<UserRegisterStateStatus> {
  UserRegisterStateStatus build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<UserRegisterStateStatus, UserRegisterStateStatus>;
    final element = ref.element as $ClassProviderElement<
        AnyNotifier<UserRegisterStateStatus, UserRegisterStateStatus>,
        UserRegisterStateStatus,
        Object?,
        Object?>;
    return element.handleCreate(ref, build);
  }
}
