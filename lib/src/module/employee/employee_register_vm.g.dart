// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'employee_register_vm.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Cadastro de colaborador. Com [employee] preenchido, a tela edita esse
/// colaborador (ou o próprio adm, se ele atende) em vez de criar um novo.

@ProviderFor(EmployeeRegisterVm)
final employeeRegisterVmProvider = EmployeeRegisterVmFamily._();

/// Cadastro de colaborador. Com [employee] preenchido, a tela edita esse
/// colaborador (ou o próprio adm, se ele atende) em vez de criar um novo.
final class EmployeeRegisterVmProvider
    extends $NotifierProvider<EmployeeRegisterVm, EmployeeRegisterState> {
  /// Cadastro de colaborador. Com [employee] preenchido, a tela edita esse
  /// colaborador (ou o próprio adm, se ele atende) em vez de criar um novo.
  EmployeeRegisterVmProvider._(
      {required EmployeeRegisterVmFamily super.from,
      required UserModel? super.argument})
      : super(
          retry: null,
          name: r'employeeRegisterVmProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$employeeRegisterVmHash();

  @override
  String toString() {
    return r'employeeRegisterVmProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  EmployeeRegisterVm create() => EmployeeRegisterVm();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(EmployeeRegisterState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<EmployeeRegisterState>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is EmployeeRegisterVmProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$employeeRegisterVmHash() =>
    r'fb984e8b5ec2b4228241876e7765d0f22b2ed725';

/// Cadastro de colaborador. Com [employee] preenchido, a tela edita esse
/// colaborador (ou o próprio adm, se ele atende) em vez de criar um novo.

final class EmployeeRegisterVmFamily extends $Family
    with
        $ClassFamilyOverride<EmployeeRegisterVm, EmployeeRegisterState,
            EmployeeRegisterState, EmployeeRegisterState, UserModel?> {
  EmployeeRegisterVmFamily._()
      : super(
          retry: null,
          name: r'employeeRegisterVmProvider',
          dependencies: null,
          $allTransitiveDependencies: null,
          isAutoDispose: true,
        );

  /// Cadastro de colaborador. Com [employee] preenchido, a tela edita esse
  /// colaborador (ou o próprio adm, se ele atende) em vez de criar um novo.

  EmployeeRegisterVmProvider call(
    UserModel? employee,
  ) =>
      EmployeeRegisterVmProvider._(argument: employee, from: this);

  @override
  String toString() => r'employeeRegisterVmProvider';
}

/// Cadastro de colaborador. Com [employee] preenchido, a tela edita esse
/// colaborador (ou o próprio adm, se ele atende) em vez de criar um novo.

abstract class _$EmployeeRegisterVm extends $Notifier<EmployeeRegisterState> {
  late final _$args = ref.$arg as UserModel?;
  UserModel? get employee => _$args;

  EmployeeRegisterState build(
    UserModel? employee,
  );
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<EmployeeRegisterState, EmployeeRegisterState>;
    final element = ref.element as $ClassProviderElement<
        AnyNotifier<EmployeeRegisterState, EmployeeRegisterState>,
        EmployeeRegisterState,
        Object?,
        Object?>;
    return element.handleCreate(
        ref,
        () => build(
              _$args,
            ));
  }
}
