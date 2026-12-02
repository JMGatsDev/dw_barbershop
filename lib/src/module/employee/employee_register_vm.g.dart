// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'employee_register_vm.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(EmployeeRegisterVm)
final employeeRegisterVmProvider = EmployeeRegisterVmProvider._();

final class EmployeeRegisterVmProvider
    extends $NotifierProvider<EmployeeRegisterVm, EmployeeRegisterState> {
  EmployeeRegisterVmProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'employeeRegisterVmProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$employeeRegisterVmHash();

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
}

String _$employeeRegisterVmHash() =>
    r'3617e0520f50c585c0952770fe78c1d919893e07';

abstract class _$EmployeeRegisterVm extends $Notifier<EmployeeRegisterState> {
  EmployeeRegisterState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<EmployeeRegisterState, EmployeeRegisterState>;
    final element = ref.element as $ClassProviderElement<
        AnyNotifier<EmployeeRegisterState, EmployeeRegisterState>,
        EmployeeRegisterState,
        Object?,
        Object?>;
    return element.handleCreate(ref, build);
  }
}
