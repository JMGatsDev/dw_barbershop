// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'splash_vm.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(SplashVm)
final splashVmProvider = SplashVmProvider._();

final class SplashVmProvider
    extends $AsyncNotifierProvider<SplashVm, SplashState> {
  SplashVmProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'splashVmProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$splashVmHash();

  @$internal
  @override
  SplashVm create() => SplashVm();
}

String _$splashVmHash() => r'2edf84afe1b7398e9f6204ad5e59830190891e42';

abstract class _$SplashVm extends $AsyncNotifier<SplashState> {
  FutureOr<SplashState> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<SplashState>, SplashState>;
    final element = ref.element as $ClassProviderElement<
        AnyNotifier<AsyncValue<SplashState>, SplashState>,
        AsyncValue<SplashState>,
        Object?,
        Object?>;
    return element.handleCreate(ref, build);
  }
}
