import 'package:asyncstate/asyncstate.dart';
import 'package:dw_barbershop/src/core/exceptions/repository_exception.dart';
import 'package:dw_barbershop/src/core/funcionalProgram/either.dart';
import 'package:dw_barbershop/src/core/funcionalProgram/nil.dart';
import 'package:dw_barbershop/src/core/providers/application_provider.dart';
import 'package:dw_barbershop/src/model/barbershop_model.dart';
import 'package:dw_barbershop/src/model/user_model.dart';
import 'package:dw_barbershop/src/module/employee/employee_register_state.dart';
import 'package:dw_barbershop/src/repositories/user/user_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'employee_register_vm.g.dart';

/// Cadastro de colaborador. Com [employee] preenchido, a tela edita esse
/// colaborador (ou o próprio adm, se ele atende) em vez de criar um novo.
@riverpod
class EmployeeRegisterVm extends _$EmployeeRegisterVm {
  @override
  EmployeeRegisterState build(UserModel? employee) {
    // Cópias das listas: a VM altera as listas do estado direto.
    final (workDays, workHours) = switch (employee) {
      UserModelEmployee(:final workDays, :final workHours) => (
          [...workDays],
          [...workHours]
        ),
      UserModelAdm(:final workDays, :final workHours) => (
          [...?workDays],
          [...?workHours]
        ),
      null => (<String>[], <int>[]),
    };
    return EmployeeRegisterState.initial()
        .copyWith(workDays: workDays, workHours: workHours);
  }

  void setRegisterAdm(bool isRegisterAdm) {
    state = state.copyWith(registerAdm: isRegisterAdm);
  }

  void addOrRemoveWorkDays(String weekDay) {
    final EmployeeRegisterState(:workDays) = state;
    if (workDays.contains(weekDay)) {
      workDays.remove(weekDay);
    } else {
      workDays.add(weekDay);
    }
    state = state.copyWith(workDays: workDays);
  }

  void addOrRemoveWorkHours(int hour) {
    final EmployeeRegisterState(:workHours) = state;
    if (workHours.contains(hour)) {
      workHours.remove(hour);
    } else {
      workHours.add(hour);
    }
    state = state.copyWith(workHours: workHours);
  }

  Future<void> register({
    String? name,
    String? email,
    String? password,
  }) async {
    final EmployeeRegisterState(:registerAdm, :workDays, :workHours) = state;

    final asyncLoaderHandler = AsyncLoaderHandler()..start();
    final UserRepository(
      :registerAdminAsEmployee,
      :registerEmployee,
      :updateEmployee
    ) = ref.read(userRepositoryProvider);
    final Either<RepositoryException, Nil> resultRegister;

    if (employee case UserModel(:final id)) {
      resultRegister = await updateEmployee((
        id: id,
        name: name!,
        email: email!,
        workDays: workDays,
        workHours: workHours,
      ));
    } else if (registerAdm) {
      final data = (workDays: workDays, workHours: workHours);
      resultRegister = await registerAdminAsEmployee(data);
    } else {
      final BarbershopModel(:id) =
          await ref.read(getMyBarbershopProvider.future);
      final data = (
        barbershopId: id,
        name: name!,
        email: email!,
        password: password!,
        workDays: workDays,
        workHours: workHours
      );
      resultRegister = await registerEmployee(data);
    }

    switch (resultRegister) {
      case Success():
        state = state.copyWith(status: EmployeeRegisterStateStatus.success);

      case Failure():
        state = state.copyWith(status: EmployeeRegisterStateStatus.error);
    }
    asyncLoaderHandler.close();
  }
}
