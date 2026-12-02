import 'package:dw_barbershop/src/core/ui/widgets/section_card.dart';
import 'package:flutter/material.dart';

import '../constants.dart';

class HoursPanel extends StatefulWidget {
  const HoursPanel({
    super.key,
    required this.startTime,
    required this.endTime,
    required this.onHourPressed,
    this.enableTimes,
    this.selectedTimes,
    this.title = 'Horários de atendimento',
  }) : singleSelection = false;
  const HoursPanel.singleSelection({
    super.key,
    required this.startTime,
    required this.endTime,
    required this.onHourPressed,
    this.enableTimes,
    this.title = 'Horário',
  })  : singleSelection = true,
        selectedTimes = null;
  final bool singleSelection;
  final int startTime;
  final int endTime;
  final ValueChanged<int> onHourPressed;
  final List<int>? enableTimes;
  final String title;

  /// Horários que já começam marcados (tela de edição).
  final List<int>? selectedTimes;

  @override
  State<HoursPanel> createState() => _HoursPanelState();
}

class _HoursPanelState extends State<HoursPanel> {
  int? lastSelection;

  static const _columns = 4;
  static const _spacing = 8.0;

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      title: widget.title,
      subtitle: widget.singleSelection
          ? 'Escolha um horário livre'
          : 'Toque para marcar ou desmarcar',
      icon: Icons.schedule_rounded,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final buttonWidth =
              (constraints.maxWidth - _spacing * (_columns - 1)) / _columns;
          return Wrap(
            spacing: _spacing,
            runSpacing: _spacing,
            children: [
              for (int i = widget.startTime; i <= widget.endTime; i++)
                TimeButton(
                  enableTimes: widget.enableTimes,
                  onPressed: (timeSelected) {
                    widget.onHourPressed(timeSelected);
                    setState(
                      () {
                        if (widget.singleSelection) {
                          if (lastSelection == timeSelected) {
                            lastSelection = null;
                          } else {
                            lastSelection = timeSelected;
                          }
                        }
                      },
                    );
                  },
                  value: i,
                  initialSelected: widget.selectedTimes?.contains(i) ?? false,
                  width: buttonWidth,
                  text: '${i.toString().padLeft(2, '0')}:00',
                  singleSelection: widget.singleSelection,
                  timeSelected: lastSelection,
                ),
            ],
          );
        },
      ),
    );
  }
}

class TimeButton extends StatefulWidget {
  const TimeButton({
    super.key,
    required this.width,
    required this.text,
    required this.onPressed,
    required this.value,
    this.enableTimes,
    required this.singleSelection,
    required this.timeSelected,
    this.initialSelected = false,
  });
  final ValueChanged<int> onPressed;
  final int value;
  final String text;
  final double width;
  final List<int>? enableTimes;
  final bool singleSelection;
  final int? timeSelected;

  /// Se o horário já começa marcado (tela de edição).
  final bool initialSelected;

  @override
  State<TimeButton> createState() => _TimeButtonState();
}

class _TimeButtonState extends State<TimeButton> {
  late var selected = widget.initialSelected;
  @override
  Widget build(BuildContext context) {
    final TimeButton(
      :value,
      :text,
      :enableTimes,
      :singleSelection,
      :timeSelected
    ) = widget;
    if (singleSelection) {
      if (timeSelected != null) {
        if (timeSelected == value) {
          selected = true;
        } else {
          selected = false;
        }
      }
    }

    final disableTime = enableTimes != null && !enableTimes.contains(value);

    final (background, border, textColor) = switch ((disableTime, selected)) {
      (true, _) => (
          ColorsConstants.disabled,
          ColorsConstants.disabled,
          ColorsConstants.grey
        ),
      (false, true) => (
          ColorsConstants.brow,
          ColorsConstants.brow,
          Colors.white
        ),
      (false, false) => (
          Colors.white,
          ColorsConstants.border,
          ColorsConstants.textDark
        ),
    };

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: disableTime
            ? null
            : () {
                setState(() {
                  widget.onPressed(value);
                  selected = !selected;
                });
              },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          width: widget.width,
          height: 44,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: background,
            border: Border.all(color: border),
          ),
          alignment: Alignment.center,
          child: Text(
            text,
            style: TextStyle(
              fontSize: 13,
              color: textColor,
              fontWeight: FontWeight.w600,
              decoration: disableTime ? TextDecoration.lineThrough : null,
              decorationColor: ColorsConstants.grey,
            ),
          ),
        ),
      ),
    );
  }
}
