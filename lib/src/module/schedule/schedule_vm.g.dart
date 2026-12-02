// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'schedule_vm.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ScheduleVm)
final scheduleVmProvider = ScheduleVmProvider._();

final class ScheduleVmProvider
    extends $NotifierProvider<ScheduleVm, ScheduleState> {
  ScheduleVmProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'scheduleVmProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$scheduleVmHash();

  @$internal
  @override
  ScheduleVm create() => ScheduleVm();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ScheduleState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ScheduleState>(value),
    );
  }
}

String _$scheduleVmHash() => r'f20c8d50898e85230306d5cb38d07aac58e51ad7';

abstract class _$ScheduleVm extends $Notifier<ScheduleState> {
  ScheduleState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ScheduleState, ScheduleState>;
    final element = ref.element as $ClassProviderElement<
        AnyNotifier<ScheduleState, ScheduleState>,
        ScheduleState,
        Object?,
        Object?>;
    return element.handleCreate(ref, build);
  }
}
