import 'package:dw_barbershop/src/core/ui/barbershop_icons.dart';
import 'package:dw_barbershop/src/core/ui/constants.dart';
import 'package:dw_barbershop/src/core/ui/helpers/form_helpers.dart';
import 'package:dw_barbershop/src/core/ui/widgets/avatar_widget.dart';
import 'package:dw_barbershop/src/core/ui/widgets/hours_panel.dart';
import 'package:dw_barbershop/src/core/ui/widgets/section_card.dart';
import 'package:dw_barbershop/src/model/user_model.dart';
import 'package:dw_barbershop/src/module/schedule/schedule_state.dart';
import 'package:dw_barbershop/src/module/schedule/schedule_vm.dart';
import 'package:dw_barbershop/src/module/schedule/widgets/schedule_calendar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:validatorless/validatorless.dart';

import '../../core/ui/helpers/messages.dart';

class ScheduleScreen extends ConsumerStatefulWidget {
  const ScheduleScreen({super.key});

  @override
  ConsumerState<ScheduleScreen> createState() => _ScheduleScreenState();
}

class _ScheduleScreenState extends ConsumerState<ScheduleScreen> {
  final formKey = GlobalKey<FormState>();
  final nameClienteController = TextEditingController();
  final dateController = TextEditingController();
  var dateFormat = DateFormat('dd/MM/yyyy');

  bool showCalendar = false;
  @override
  void dispose() {
    nameClienteController.dispose();
    dateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final userModel = ModalRoute.of(context)!.settings.arguments as UserModel;
    final scheduleVm = ref.watch(scheduleVmProvider.notifier);
    final employeeData = switch (userModel) {
      UserModelAdm(:final workDays, :final workHours) => (
          workDays: workDays!,
          workHours: workHours!
        ),
      UserModelEmployee(:final workDays, :final workHours) => (
          workDays: workDays,
          workHours: workHours
        ),
    };

    ref.listen(scheduleVmProvider.select((state) => state.status), (_, status) {
      switch (status) {
        case ScheduleStateStatus.initial:
          break;
        case ScheduleStateStatus.success:
          Messages.showSuccess("Cliente agendado com sucesso", context);
          Navigator.of(context).pop();
        case ScheduleStateStatus.error:
          Messages.showError("Erro ao registar agendamento", context);
      }
    });

    return Scaffold(
      appBar: AppBar(
        title: const Text('Agendar cliente'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 32),
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Com quem o cliente vai ser atendido.
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: ColorsConstants.browLight,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Row(
                  children: [
                    AvatarWidget(
                      hideUploadingButton: true,
                      name: userModel.name,
                      imageUrl: userModel.avatar,
                      size: 52,
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Atendimento com',
                            style: TextStyle(
                              fontSize: 12,
                              color: ColorsConstants.textMuted,
                            ),
                          ),
                          Text(
                            userModel.name,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w600,
                              color: ColorsConstants.textDark,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              SectionCard(
                title: 'Cliente e data',
                icon: Icons.person_outline_rounded,
                child: Column(
                  children: [
                    TextFormField(
                      validator: Validatorless.required('Cliente Obrigatório'),
                      controller: nameClienteController,
                      textCapitalization: TextCapitalization.words,
                      decoration: const InputDecoration(
                        label: Text('Nome do cliente'),
                      ),
                    ),
                    const SizedBox(height: 14),
                    TextFormField(
                      validator: Validatorless.required(
                          'Selecione a data do agendamento'),
                      controller: dateController,
                      readOnly: true,
                      decoration: const InputDecoration(
                        suffixIcon: Icon(
                          BarbershopIcons.calendar,
                          color: ColorsConstants.brow,
                          size: 18,
                        ),
                        label: Text('Data'),
                        hintText: 'Toque para escolher',
                      ),
                      onTap: () {
                        setState(() {
                          showCalendar = true;
                        });
                        context.unFocus();
                      },
                    ),
                    AnimatedSize(
                      duration: const Duration(milliseconds: 200),
                      child: showCalendar
                          ? Padding(
                              padding: const EdgeInsets.only(top: 14),
                              child: ScheduleCalendar(
                                workDays: employeeData.workDays,
                                cancelPressed: () {
                                  setState(() {
                                    showCalendar = false;
                                  });
                                },
                                okPressed: (DateTime value) {
                                  setState(() {
                                    dateController.text =
                                        dateFormat.format(value);
                                    scheduleVm.dateSelect(value);
                                    showCalendar = false;
                                  });
                                },
                              ),
                            )
                          : const SizedBox(width: double.infinity),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              HoursPanel.singleSelection(
                startTime: 6,
                endTime: 23,
                onHourPressed: scheduleVm.hourSelect,
                enableTimes: employeeData.workHours,
              ),
              const SizedBox(height: 28),
              ElevatedButton(
                onPressed: () {
                  switch (formKey.currentState?.validate()) {
                    case null || false:
                      Messages.showError('Dados incompletos', context);
                    case true:
                      final hourSelected =
                          ref.read(scheduleVmProvider).scheduleHour != null;
                      if (hourSelected) {
                        scheduleVm.register(
                            usermodel: userModel,
                            clientName: nameClienteController.text);
                      } else {
                        Messages.showError(
                            'Por favor selecione o horario de atendimento',
                            context);
                      }
                  }
                },
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size.fromHeight(54),
                ),
                child: const Text('Agendar'),
              )
            ],
          ),
        ),
      ),
    );
  }
}
