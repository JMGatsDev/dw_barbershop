// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_adm_vm.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(HomeAdmVm)
final homeAdmVmProvider = HomeAdmVmProvider._();

final class HomeAdmVmProvider
    extends $AsyncNotifierProvider<HomeAdmVm, HomeAdmState> {
  HomeAdmVmProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'homeAdmVmProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$homeAdmVmHash();

  @$internal
  @override
  HomeAdmVm create() => HomeAdmVm();
}

String _$homeAdmVmHash() => r'8d8fffaff5bb549b34b98fedf93f4549655bfc4d';

abstract class _$HomeAdmVm extends $AsyncNotifier<HomeAdmState> {
  FutureOr<HomeAdmState> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<HomeAdmState>, HomeAdmState>;
    final element = ref.element as $ClassProviderElement<
        AnyNotifier<AsyncValue<HomeAdmState>, HomeAdmState>,
        AsyncValue<HomeAdmState>,
        Object?,
        Object?>;
    return element.handleCreate(ref, build);
  }
}
