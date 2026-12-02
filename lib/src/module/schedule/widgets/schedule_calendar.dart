import 'package:dw_barbershop/src/core/ui/constants.dart';
import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

import '../../../core/ui/helpers/messages.dart';

class ScheduleCalendar extends StatefulWidget {
  const ScheduleCalendar(
      {super.key,
      required this.cancelPressed,
      required this.okPressed,
      required this.workDays});
  final VoidCallback cancelPressed;
  final ValueChanged<DateTime> okPressed;
  final List<String> workDays;

  @override
  State<ScheduleCalendar> createState() => _ScheduleCalendarState();
}

class _ScheduleCalendarState extends State<ScheduleCalendar> {
  DateTime? selectedDay;
  late final List<int> weekDaysEnable;

  int convetWeekDay(String weekDay) {
    return switch (weekDay.toLowerCase()) {
      'seg' => DateTime.monday,
      'ter' => DateTime.tuesday,
      'qua' => DateTime.wednesday,
      'qui' => DateTime.thursday,
      'sex' => DateTime.friday,
      'sab' => DateTime.saturday,
      'dom' => DateTime.sunday,
      _ => 0,
    };
  }

  @override
  void initState() {
    weekDaysEnable = widget.workDays.map(convetWeekDay).toList();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    const dayText = TextStyle(
      fontSize: 13,
      fontWeight: FontWeight.w500,
      color: ColorsConstants.textDark,
    );
    return Container(
      padding: const EdgeInsets.fromLTRB(8, 4, 8, 8),
      decoration: BoxDecoration(
        color: ColorsConstants.background,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          TableCalendar(
            availableGestures: AvailableGestures.none,
            headerStyle: const HeaderStyle(
              titleCentered: true,
              formatButtonVisible: false,
              titleTextStyle: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: ColorsConstants.textDark,
              ),
              leftChevronIcon:
                  Icon(Icons.chevron_left_rounded, color: ColorsConstants.brow),
              rightChevronIcon: Icon(Icons.chevron_right_rounded,
                  color: ColorsConstants.brow),
            ),
            daysOfWeekStyle: const DaysOfWeekStyle(
              weekdayStyle:
                  TextStyle(fontSize: 12, color: ColorsConstants.textMuted),
              weekendStyle:
                  TextStyle(fontSize: 12, color: ColorsConstants.textMuted),
            ),
            focusedDay: DateTime.now(),
            firstDay: DateTime.utc(2010, 01, 01),
            lastDay: DateTime.now().add(
              const Duration(days: 365 * 10),
            ),
            calendarFormat: CalendarFormat.month,
            locale: 'pt_br',
            enabledDayPredicate: (day) {
              return weekDaysEnable.contains(day.weekday);
            },
            availableCalendarFormats: const {
              CalendarFormat.month: 'Month',
            },
            onDaySelected: (selectedDay, focusedDay) {
              setState(
                () {
                  this.selectedDay = selectedDay;
                },
              );
            },
            selectedDayPredicate: (day) {
              return isSameDay(selectedDay, day);
            },
            calendarStyle: CalendarStyle(
              outsideDaysVisible: false,
              defaultTextStyle: dayText,
              weekendTextStyle: dayText,
              disabledTextStyle: const TextStyle(
                fontSize: 13,
                color: Color(0xFFC9C3B8),
              ),
              selectedTextStyle: dayText.copyWith(
                  color: Colors.white, fontWeight: FontWeight.w600),
              todayTextStyle: dayText.copyWith(
                  color: ColorsConstants.brow, fontWeight: FontWeight.w600),
              selectedDecoration: const BoxDecoration(
                color: ColorsConstants.brow,
                shape: BoxShape.circle,
              ),
              todayDecoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: ColorsConstants.brow),
              ),
            ),
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(
                onPressed: () {
                  widget.cancelPressed();
                },
                child: const Text('Cancelar'),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(110, 40),
                ),
                onPressed: () {
                  if (selectedDay == null) {
                    Messages.showError('Por favor seleceione um dia', context);
                    return;
                  }
                  widget.okPressed(selectedDay!);
                },
                child: const Text('Confirmar'),
              ),
            ],
          )
        ],
      ),
    );
  }
}
