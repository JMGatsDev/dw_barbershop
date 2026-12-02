// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'barbershop_register_vm.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Cadastro da barbearia. Com [barbershop] preenchido, a tela edita essa
/// barbearia em vez de criar uma nova.

@ProviderFor(BarbershopRegisterVm)
final barbershopRegisterVmProvider = BarbershopRegisterVmFamily._();

/// Cadastro da barbearia. Com [barbershop] preenchido, a tela edita essa
/// barbearia em vez de criar uma nova.
final class BarbershopRegisterVmProvider
    extends $NotifierProvider<BarbershopRegisterVm, BarbershopRegisterState> {
  /// Cadastro da barbearia. Com [barbershop] preenchido, a tela edita essa
  /// barbearia em vez de criar uma nova.
  BarbershopRegisterVmProvider._(
      {required BarbershopRegisterVmFamily super.from,
      required BarbershopModel? super.argument})
      : super(
          retry: null,
          name: r'barbershopRegisterVmProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$barbershopRegisterVmHash();

  @override
  String toString() {
    return r'barbershopRegisterVmProvider'
        ''
        '($argument)';
  }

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

  @override
  bool operator ==(Object other) {
    return other is BarbershopRegisterVmProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$barbershopRegisterVmHash() =>
    r'bb7097c6e7cb572500446d03ecb9faa59f3c80d6';

/// Cadastro da barbearia. Com [barbershop] preenchido, a tela edita essa
/// barbearia em vez de criar uma nova.

final class BarbershopRegisterVmFamily extends $Family
    with
        $ClassFamilyOverride<
            BarbershopRegisterVm,
            BarbershopRegisterState,
            BarbershopRegisterState,
            BarbershopRegisterState,
            BarbershopModel?> {
  BarbershopRegisterVmFamily._()
      : super(
          retry: null,
          name: r'barbershopRegisterVmProvider',
          dependencies: null,
          $allTransitiveDependencies: null,
          isAutoDispose: true,
        );

  /// Cadastro da barbearia. Com [barbershop] preenchido, a tela edita essa
  /// barbearia em vez de criar uma nova.

  BarbershopRegisterVmProvider call(
    BarbershopModel? barbershop,
  ) =>
      BarbershopRegisterVmProvider._(argument: barbershop, from: this);

  @override
  String toString() => r'barbershopRegisterVmProvider';
}

/// Cadastro da barbearia. Com [barbershop] preenchido, a tela edita essa
/// barbearia em vez de criar uma nova.

abstract class _$BarbershopRegisterVm
    extends $Notifier<BarbershopRegisterState> {
  late final _$args = ref.$arg as BarbershopModel?;
  BarbershopModel? get barbershop => _$args;

  BarbershopRegisterState build(
    BarbershopModel? barbershop,
  );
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
    return element.handleCreate(
        ref,
        () => build(
              _$args,
            ));
  }
}
