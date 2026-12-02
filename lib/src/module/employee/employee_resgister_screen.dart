import 'dart:developer';

import 'package:dw_barbershop/src/core/providers/application_provider.dart';
import 'package:dw_barbershop/src/core/ui/constants.dart';
import 'package:dw_barbershop/src/core/ui/helpers/messages.dart';
import 'package:dw_barbershop/src/core/ui/widgets/barbershop_loader.dart';
import 'package:dw_barbershop/src/core/ui/widgets/hours_panel.dart';
import 'package:dw_barbershop/src/core/ui/widgets/section_card.dart';
import 'package:dw_barbershop/src/core/ui/widgets/weekdays_panel.dart';
import 'package:dw_barbershop/src/model/barbershop_model.dart';
import 'package:dw_barbershop/src/model/user_model.dart';
import 'package:dw_barbershop/src/module/employee/employee_register_state.dart';
import 'package:dw_barbershop/src/module/employee/employee_register_vm.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:validatorless/validatorless.dart';

import '../../core/ui/widgets/avatar_widget.dart';

class EmployeeResgisterScreen extends ConsumerStatefulWidget {
  const EmployeeResgisterScreen({super.key, this.employee});

  /// Colaborador a editar. Nulo no cadastro.
  final UserModel? employee;

  @override
  ConsumerState<EmployeeResgisterScreen> createState() =>
      _EmployeeResgisterScreenState();
}

class _EmployeeResgisterScreenState
    extends ConsumerState<EmployeeResgisterScreen> {
  bool registerAdm = false;

  final formKey = GlobalKey<FormState>();
  late final nameController =
      TextEditingController(text: widget.employee?.name);
  late final emailController =
      TextEditingController(text: widget.employee?.email);
  final passwordController = TextEditingController();

  bool get isEditing => widget.employee != null;
  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void _toggleRegisterAdm(EmployeeRegisterVm vm) {
    setState(() {
      registerAdm = !registerAdm;
      vm.setRegisterAdm(registerAdm);
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = employeeRegisterVmProvider(widget.employee);
    final employeeRegisterVm = ref.watch(provider.notifier);
    final barbershopAsyncValue = ref.watch(getMyBarbershopProvider);

    ref.listen(provider.select((state) => state.status), (_, status) {
      switch (status) {
        case EmployeeRegisterStateStatus.initial:
          break;
        case EmployeeRegisterStateStatus.success:
          Messages.showSuccess(
              isEditing
                  ? 'Colaborador atualizado com sucesso'
                  : 'Colaborador cadastrado com Sucesso',
              context);
          // Volta para a home do adm, que recarrega a lista ao receber o retorno.
          Navigator.of(context).pop();
        case EmployeeRegisterStateStatus.error:
          Messages.showError(
              isEditing
                  ? 'Erro ao atualizar colaborador'
                  : 'Erro ao registrar colaborador',
              context);
      }
    });
    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Editar colaborador' : 'Novo colaborador'),
      ),
      body: barbershopAsyncValue.when(
        error: (error, stackTrace) {
          log('Erro ao carregar página', error: error, stackTrace: stackTrace);
          return const Center(
            child: Text('Erro ao carregar página'),
          );
        },
        loading: () => const BarbershopLoader(),
        data: (barberShopModel) {
          final BarbershopModel(:openingDays, :openingHours) = barberShopModel;
          return SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 8, 24, 32),
            child: Form(
              key: formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Center(
                    child: AvatarWidget(
                      name: widget.employee?.name,
                      hideUploadingButton: isEditing,
                    ),
                  ),
                  const SizedBox(height: 24),
                  // Na edição não faz sentido trocar para "sou o adm".
                  if (!isEditing) ...[
                    Material(
                      color: registerAdm
                          ? ColorsConstants.browLight
                          : Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                        side: BorderSide(
                          color: registerAdm
                              ? ColorsConstants.brow
                              : ColorsConstants.border,
                        ),
                      ),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(18),
                        onTap: () => _toggleRegisterAdm(employeeRegisterVm),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 10),
                          child: Row(
                            children: [
                              Checkbox.adaptive(
                                value: registerAdm,
                                onChanged: (_) =>
                                    _toggleRegisterAdm(employeeRegisterVm),
                              ),
                              const Expanded(
                                child: Text(
                                  'Sou o administrador e também atendo clientes',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    color: ColorsConstants.textDark,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                  ],
                  Offstage(
                    offstage: registerAdm,
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: SectionCard(
                        title: 'Dados do colaborador',
                        subtitle: isEditing
                            ? 'A senha continua a mesma'
                            : 'Ele vai entrar no app com este e-mail e senha',
                        icon: Icons.person_outline_rounded,
                        child: Column(
                          children: [
                            TextFormField(
                              controller: nameController,
                              textInputAction: TextInputAction.next,
                              decoration:
                                  const InputDecoration(label: Text('Nome')),
                              validator: registerAdm
                                  ? null
                                  : Validatorless.required(
                                      'O nome é obrigatório'),
                            ),
                            const SizedBox(height: 14),
                            TextFormField(
                              controller: emailController,
                              keyboardType: TextInputType.emailAddress,
                              textInputAction: TextInputAction.next,
                              decoration:
                                  const InputDecoration(label: Text('E-mail')),
                              validator: registerAdm
                                  ? null
                                  : Validatorless.multiple(
                                      [
                                        Validatorless.email('E-mail inválido'),
                                        Validatorless.required(
                                            'O e-mail é obrigatório'),
                                      ],
                                    ),
                            ),
                            // A senha não é editada por aqui.
                            if (!isEditing) ...[
                              const SizedBox(height: 14),
                              TextFormField(
                                controller: passwordController,
                                obscureText: true,
                                decoration:
                                    const InputDecoration(label: Text('Senha')),
                                validator: registerAdm
                                    ? null
                                    : Validatorless.multiple([
                                        Validatorless.required(
                                            'A senha Obrigatória'),
                                        Validatorless.min(
                                          6,
                                          'A senha deve pelo menos 6 caracteres',
                                        )
                                      ]),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                  WeekdaysPanel(
                    enableDays: openingDays,
                    selectedDays: ref.read(provider).workDays,
                    onPressed: employeeRegisterVm.addOrRemoveWorkDays,
                  ),
                  const SizedBox(height: 16),
                  HoursPanel(
                    enableTimes: openingHours,
                    selectedTimes: ref.read(provider).workHours,
                    startTime: 6,
                    endTime: 23,
                    onHourPressed: employeeRegisterVm.addOrRemoveWorkHours,
                  ),
                  const SizedBox(height: 28),
                  ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          minimumSize: const Size.fromHeight(54)),
                      onPressed: () {
                        switch (formKey.currentState?.validate()) {
                          case false || null:
                            Messages.showError(
                                'Existem campos Inválídos', context);
                          case true:
                            final EmployeeRegisterState(
                              workDays: List(isEmpty: hasWorkDays),
                              workHours: List(isEmpty: hasWorkHours)
                            ) = ref.read(provider);

                            if (hasWorkDays || hasWorkHours) {
                              Messages.showError(
                                  'Por favor selecione os dias das semanas e horarios de atendimento',
                                  context);
                              return;
                            }
                            final name = nameController.text;
                            final email = emailController.text;
                            final password = passwordController.text;

                            employeeRegisterVm.register(
                                name: name, email: email, password: password);
                        }
                      },
                      child: Text(isEditing
                          ? 'Salvar alterações'
                          : 'Cadastrar colaborador'))
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
