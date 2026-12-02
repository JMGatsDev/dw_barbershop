import 'dart:developer';

import 'package:dw_barbershop/src/core/ui/constants.dart';
import 'package:dw_barbershop/src/core/ui/widgets/avatar_widget.dart';
import 'package:dw_barbershop/src/core/ui/widgets/barbershop_loader.dart';
import 'package:dw_barbershop/src/model/user_model.dart';
import 'package:dw_barbershop/src/module/employee/schedule/appointment_ds.dart';
import 'package:dw_barbershop/src/module/employee/schedule/employee_schedule_vm.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:syncfusion_flutter_calendar/calendar.dart';

class ScheduleEmployeeScreen extends ConsumerStatefulWidget {
  const ScheduleEmployeeScreen({super.key});

  @override
  ConsumerState<ScheduleEmployeeScreen> createState() =>
      _ScheduleEmployeeScreenState();
}

class _ScheduleEmployeeScreenState
    extends ConsumerState<ScheduleEmployeeScreen> {
  late DateTime dateSelected;
  var ignoreFirstLoading = true;

  @override
  void initState() {
    final DateTime(:year, :month, :day) = DateTime.now();
    dateSelected = DateTime(year, month, day, 0, 0, 0);
    super.initState();
  }

  void _showAppointment(String client, DateTime date) {
    final day = DateFormat("EEEE, d 'de' MMMM", 'pt_BR').format(date);
    final hour = DateFormat('HH:mm').format(date);
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Agendamento',
                  style: TextStyle(
                    fontSize: 13,
                    color: ColorsConstants.textMuted,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    AvatarWidget(
                      hideUploadingButton: true,
                      name: client,
                      size: 52,
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Text(
                        client,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: ColorsConstants.textDark,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                _InfoRow(icon: Icons.calendar_today_rounded, text: day),
                const SizedBox(height: 10),
                _InfoRow(icon: Icons.schedule_rounded, text: hour),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final UserModel(id: userId, :name, :avatar) =
        ModalRoute.of(context)!.settings.arguments as UserModel;
    final scheduleAsync =
        ref.watch(employeeScheduleVmProvider(userId, dateSelected));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Agenda'),
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
        child: Column(
          children: [
            Row(
              children: [
                AvatarWidget(
                  hideUploadingButton: true,
                  name: name,
                  imageUrl: avatar,
                  size: 44,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                          color: ColorsConstants.textDark,
                        ),
                      ),
                      const Text(
                        'Toque num horário para ver o cliente',
                        style: TextStyle(
                          fontSize: 12,
                          color: ColorsConstants.textMuted,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            scheduleAsync.when(
              loading: () => const Expanded(child: BarbershopLoader()),
              error: (e, s) {
                log('Erro ao Carregar agendamentos', error: e, stackTrace: s);
                return const Expanded(
                  child: Center(
                    child: Text('Erro ao carregar agenda'),
                  ),
                );
              },
              data: (schedules) {
                return Expanded(
                  child: Container(
                    clipBehavior: Clip.antiAlias,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: ColorsConstants.border),
                    ),
                    child: SfCalendar(
                      onTap: (calendarTapDetails) {
                        final appointments = calendarTapDetails.appointments;
                        if (appointments != null && appointments.isNotEmpty) {
                          final Appointment(:subject, :startTime) =
                              appointments.first as Appointment;
                          _showAppointment(subject, startTime);
                        }
                      },
                      onViewChanged: (viewChangedDetails) {
                        if (ignoreFirstLoading) {
                          ignoreFirstLoading = false;
                          return;
                        }
                        ref
                            .read(
                                employeeScheduleVmProvider(userId, dateSelected)
                                    .notifier)
                            .changrDate(
                              userId,
                              viewChangedDetails.visibleDates.first,
                            );
                      },
                      backgroundColor: Colors.white,
                      cellBorderColor: ColorsConstants.border,
                      headerHeight: 52,
                      headerStyle: const CalendarHeaderStyle(
                        backgroundColor: Colors.white,
                        textStyle: TextStyle(
                          fontFamily: FontConstante.fontFamily,
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: ColorsConstants.textDark,
                        ),
                      ),
                      viewHeaderStyle: const ViewHeaderStyle(
                        dayTextStyle: TextStyle(
                          fontFamily: FontConstante.fontFamily,
                          fontSize: 12,
                          color: ColorsConstants.textMuted,
                        ),
                        dateTextStyle: TextStyle(
                          fontFamily: FontConstante.fontFamily,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: ColorsConstants.textDark,
                        ),
                      ),
                      timeSlotViewSettings: const TimeSlotViewSettings(
                        startHour: 6,
                        endHour: 24,
                        timeFormat: 'HH:mm',
                        timeIntervalHeight: 64,
                        timeTextStyle: TextStyle(
                          fontFamily: FontConstante.fontFamily,
                          fontSize: 11,
                          color: ColorsConstants.textMuted,
                        ),
                      ),
                      appointmentTextStyle: const TextStyle(
                        fontFamily: FontConstante.fontFamily,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                      selectionDecoration: BoxDecoration(
                        color: ColorsConstants.brow.withValues(alpha: 0.08),
                        border: Border.all(color: ColorsConstants.brow),
                      ),
                      allowViewNavigation: true,
                      view: CalendarView.day,
                      showNavigationArrow: true,
                      todayHighlightColor: ColorsConstants.brow,
                      showDatePickerButton: true,
                      showTodayButton: true,
                      dataSource: AppointmentDs(schedules: schedules),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: ColorsConstants.brow),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 14,
              color: ColorsConstants.textDark,
            ),
          ),
        ),
      ],
    );
  }
}
