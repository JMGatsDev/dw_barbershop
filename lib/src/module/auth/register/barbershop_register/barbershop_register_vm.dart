import 'package:dw_barbershop/src/core/exceptions/repository_exception.dart';
import 'package:dw_barbershop/src/core/funcionalProgram/either.dart';
import 'package:dw_barbershop/src/core/funcionalProgram/nil.dart';
import 'package:dw_barbershop/src/core/providers/application_provider.dart';
import 'package:dw_barbershop/src/model/barbershop_model.dart';
import 'package:dw_barbershop/src/module/auth/register/barbershop_register/barbershop_register_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'barbershop_register_vm.g.dart';

/// Cadastro da barbearia. Com [barbershop] preenchido, a tela edita essa
/// barbearia em vez de criar uma nova.
@riverpod
class BarbershopRegisterVm extends _$BarbershopRegisterVm {
  @override
  BarbershopRegisterState build(BarbershopModel? barbershop) =>
      switch (barbershop) {
        // Cópias das listas: a VM altera as listas do estado direto.
        BarbershopModel(:final openingDays, :final openingHours) =>
          BarbershopRegisterState(
            status: BarbershopRegisterStateStatus.initial,
            openingDays: [...openingDays],
            openingHours: [...openingHours],
          ),
        null => BarbershopRegisterState.initial(),
      };

  void addOrRemoveOpenDays(String weekDay) {
    final openingDays = state.openingDays;
    if (openingDays.contains(weekDay)) {
      openingDays.remove(weekDay);
    } else {
      openingDays.add(weekDay);
    }
    state = state.copyWith(openingDays: openingDays);
  }

  void addOrRemoveOpenHours(int Hours) {
    final openingHours = state.openingHours;
    if (openingHours.contains(Hours)) {
      openingHours.remove(Hours);
    } else {
      openingHours.add(Hours);
    }
    state = state.copyWith(openingHours: openingHours);
  }

  Future<void> registerBarbersop(String name, String email) async {
    final repository = ref.watch(barbershopRepositoryProvider);
    final BarbershopRegisterState(:openingDays, :openingHours) = state;

    final Either<RepositoryException, Nil> registerResult;
    if (barbershop case BarbershopModel(:final id)) {
      registerResult = await repository.updateBarbershop((
        id: id,
        name: name,
        email: email,
        openingDays: openingDays,
        openingHours: openingHours,
      ));
    } else {
      registerResult = await repository.saveBarbershop((
        name: name,
        email: email,
        openingDays: openingDays,
        openingHours: openingHours,
      ));
    }

    switch (registerResult) {
      case Success<RepositoryException, Nil>():
        ref.invalidate(getMyBarbershopProvider);
        state = state.copyWith(status: BarbershopRegisterStateStatus.success);
      case Failure<RepositoryException, Nil>():
        state = state.copyWith(status: BarbershopRegisterStateStatus.error);
    }
  }
}
