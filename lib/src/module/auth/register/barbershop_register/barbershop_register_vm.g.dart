// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'barbershop_register_vm.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(BarbershopRegisterVm)
final barbershopRegisterVmProvider = BarbershopRegisterVmProvider._();

final class BarbershopRegisterVmProvider
    extends $NotifierProvider<BarbershopRegisterVm, BarbershopRegisterState> {
  BarbershopRegisterVmProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'barbershopRegisterVmProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$barbershopRegisterVmHash();

  @$internal
  @override
  BarbershopRegisterVm create() => BarbershopRegisterVm();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BarbershopRegisterState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BarbershopRegisterState>(value),
    );
  }
}

String _$barbershopRegisterVmHash() =>
    r'df71ea3481d843c04044a5ccdc366ca471709b97';

abstract class _$BarbershopRegisterVm
    extends $Notifier<BarbershopRegisterState> {
  BarbershopRegisterState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<BarbershopRegisterState, BarbershopRegisterState>;
    final element = ref.element as $ClassProviderElement<
        AnyNotifier<BarbershopRegisterState, BarbershopRegisterState>,
        BarbershopRegisterState,
        Object?,
        Object?>;
    return element.handleCreate(ref, build);
  }
}
