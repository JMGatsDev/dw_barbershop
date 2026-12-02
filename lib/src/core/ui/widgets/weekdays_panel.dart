import 'package:dw_barbershop/src/core/ui/constants.dart';
import 'package:dw_barbershop/src/core/ui/widgets/section_card.dart';
import 'package:flutter/material.dart';

class WeekdaysPanel extends StatelessWidget {
  const WeekdaysPanel({
    super.key,
    required this.onPressed,
    this.enableDays,
    this.selectedDays,
    this.title = 'Dias de atendimento',
  });
  final ValueChanged<String> onPressed;
  final List<String>? enableDays;

  /// Dias que já começam marcados (tela de edição).
  final List<String>? selectedDays;
  final String title;

  static const _days = ['Seg', 'Ter', 'Qua', 'Qui', 'Sex', 'Sab', 'Dom'];

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      title: title,
      subtitle: 'Toque para marcar ou desmarcar',
      icon: Icons.calendar_month_rounded,
      child: Row(
        children: [
          for (final (index, day) in _days.indexed) ...[
            if (index > 0) const SizedBox(width: 6),
            Expanded(
              child: ButtonDay(
                text: day,
                onPressed: onPressed,
                enableDays: enableDays,
                selected: selectedDays?.contains(day) ?? false,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class ButtonDay extends StatefulWidget {
  const ButtonDay({
    super.key,
    required this.text,
    required this.onPressed,
    this.enableDays,
    this.selected = false,
  });
  final ValueChanged<String> onPressed;
  final String text;
  final List<String>? enableDays;

  /// Se o dia já começa marcado (tela de edição).
  final bool selected;

  @override
  State<ButtonDay> createState() => _ButtonDayState();
}

class _ButtonDayState extends State<ButtonDay> {
  late var selected = widget.selected;

  @override
  Widget build(BuildContext context) {
    final ButtonDay(:enableDays, :text) = widget;
    final disableDay = enableDays != null && !enableDays.contains(text);

    final (background, border, textColor) = switch ((disableDay, selected)) {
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
        onTap: disableDay
            ? null
            : () {
                widget.onPressed(text);
                setState(() {
                  selected = !selected;
                });
              },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          height: 46,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: background,
            border: Border.all(color: border),
          ),
          alignment: Alignment.center,
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              text,
              style: TextStyle(
                fontSize: 12,
                color: textColor,
                fontWeight: FontWeight.w600,
                decoration: disableDay ? TextDecoration.lineThrough : null,
                decorationColor: ColorsConstants.grey,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
