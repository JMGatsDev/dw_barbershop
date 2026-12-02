// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_employee_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(getTotalSchedulesToday)
final getTotalSchedulesTodayProvider = GetTotalSchedulesTodayFamily._();

final class GetTotalSchedulesTodayProvider
    extends $FunctionalProvider<AsyncValue<int>, int, FutureOr<int>>
    with $FutureModifier<int>, $FutureProvider<int> {
  GetTotalSchedulesTodayProvider._(
      {required GetTotalSchedulesTodayFamily super.from,
      required int super.argument})
      : super(
          retry: null,
          name: r'getTotalSchedulesTodayProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$getTotalSchedulesTodayHash();

  @override
  String toString() {
    return r'getTotalSchedulesTodayProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<int> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<int> create(Ref ref) {
    final argument = this.argument as int;
    return getTotalSchedulesToday(
      ref,
      argument,
    );
  }

  @override
  bool operator ==(Object other) {
    return other is GetTotalSchedulesTodayProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$getTotalSchedulesTodayHash() =>
    r'7e30f2ae2cb4d8c8238f5ff6edb48c3884c1c93e';

final class GetTotalSchedulesTodayFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<int>, int> {
  GetTotalSchedulesTodayFamily._()
      : super(
          retry: null,
          name: r'getTotalSchedulesTodayProvider',
          dependencies: null,
          $allTransitiveDependencies: null,
          isAutoDispose: true,
        );

  GetTotalSchedulesTodayProvider call(
    int userId,
  ) =>
      GetTotalSchedulesTodayProvider._(argument: userId, from: this);

  @override
  String toString() => r'getTotalSchedulesTodayProvider';
}
