// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'employee_schedule_vm.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(EmployeeScheduleVm)
final employeeScheduleVmProvider = EmployeeScheduleVmFamily._();

final class EmployeeScheduleVmProvider
    extends $AsyncNotifierProvider<EmployeeScheduleVm, List<ScheduleModel>> {
  EmployeeScheduleVmProvider._(
      {required EmployeeScheduleVmFamily super.from,
      required (
        int,
        DateTime,
      )
          super.argument})
      : super(
          retry: null,
          name: r'employeeScheduleVmProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$employeeScheduleVmHash();

  @override
  String toString() {
    return r'employeeScheduleVmProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  EmployeeScheduleVm create() => EmployeeScheduleVm();

  @override
  bool operator ==(Object other) {
    return other is EmployeeScheduleVmProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$employeeScheduleVmHash() =>
    r'3fc9a09d0cb41baf62c6d7dbdcbbed37a5b25119';

final class EmployeeScheduleVmFamily extends $Family
    with
        $ClassFamilyOverride<
            EmployeeScheduleVm,
            AsyncValue<List<ScheduleModel>>,
            List<ScheduleModel>,
            FutureOr<List<ScheduleModel>>,
            (
              int,
              DateTime,
            )> {
  EmployeeScheduleVmFamily._()
      : super(
          retry: null,
          name: r'employeeScheduleVmProvider',
          dependencies: null,
          $allTransitiveDependencies: null,
          isAutoDispose: true,
        );

  EmployeeScheduleVmProvider call(
    int userId,
    DateTime date,
  ) =>
      EmployeeScheduleVmProvider._(argument: (
        userId,
        date,
      ), from: this);

  @override
  String toString() => r'employeeScheduleVmProvider';
}

abstract class _$EmployeeScheduleVm
    extends $AsyncNotifier<List<ScheduleModel>> {
  late final _$args = ref.$arg as (
    int,
    DateTime,
  );
  int get userId => _$args.$1;
  DateTime get date => _$args.$2;

  FutureOr<List<ScheduleModel>> build(
    int userId,
    DateTime date,
  );
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<List<ScheduleModel>>, List<ScheduleModel>>;
    final element = ref.element as $ClassProviderElement<
        AnyNotifier<AsyncValue<List<ScheduleModel>>, List<ScheduleModel>>,
        AsyncValue<List<ScheduleModel>>,
        Object?,
        Object?>;
    return element.handleCreate(
        ref,
        () => build(
              _$args.$1,
              _$args.$2,
            ));
  }
}
