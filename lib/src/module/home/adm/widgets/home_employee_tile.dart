import 'package:dw_barbershop/src/core/providers/application_provider.dart';
import 'package:dw_barbershop/src/core/ui/barbershop_icons.dart';
import 'package:dw_barbershop/src/core/ui/constants.dart';
import 'package:dw_barbershop/src/core/ui/helpers/messages.dart';
import 'package:dw_barbershop/src/core/ui/widgets/avatar_widget.dart';
import 'package:dw_barbershop/src/model/user_model.dart';
import 'package:dw_barbershop/src/module/home/adm/home_adm_vm.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomeEmployeeTile extends ConsumerWidget {
  final UserModel employee;
  const HomeEmployeeTile({super.key, required this.employee});

  static const _weekOrder = ['Seg', 'Ter', 'Qua', 'Qui', 'Sex', 'Sab', 'Dom'];

  /// Resumo do expediente: "Seg, Ter, Qua · 08:00 às 11:00".
  String _workSummary() {
    final (days, hours) = switch (employee) {
      UserModelEmployee(:final workDays, :final workHours) => (
          workDays,
          workHours
        ),
      UserModelAdm(:final workDays, :final workHours) => (
          workDays ?? <String>[],
          workHours ?? <int>[]
        ),
    };
    final sortedDays = [...days]
      ..sort((a, b) => _weekOrder.indexOf(a).compareTo(_weekOrder.indexOf(b)));
    final sortedHours = [...hours]..sort();
    String fmt(int h) => '${h.toString().padLeft(2, '0')}:00';
    final hoursText = switch (sortedHours) {
      [] => '',
      [final only] => fmt(only),
      [final first, ..., final last] => '${fmt(first)} às ${fmt(last)}',
    };
    return [sortedDays.join(', '), hoursText]
        .where((s) => s.isNotEmpty)
        .join(' · ');
  }

  Future<void> _edit(BuildContext context, WidgetRef ref) async {
    await Navigator.of(context)
        .pushNamed('/employee/edit', arguments: employee);
    // Ao voltar, o Flutter devolve o foco à busca e o teclado reabriria.
    FocusManager.instance.primaryFocus?.unfocus();
    if (!context.mounted) return;
    // O adm também aparece na lista quando atende; recarrega os dois.
    ref.invalidate(getMeProvider);
    ref.invalidate(homeAdmVmProvider);
  }

  Future<void> _delete(BuildContext context, WidgetRef ref) async {
    FocusManager.instance.primaryFocus?.unfocus();
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Excluir colaborador'),
        content: Text(
            'Deseja excluir ${employee.name}? Esta ação não pode ser desfeita.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text(
              'Excluir',
              style: TextStyle(color: ColorsConstants.red),
            ),
          ),
        ],
      ),
    );
    if (confirm != true || !context.mounted) return;

    final deleted =
        await ref.read(homeAdmVmProvider.notifier).deleteEmployee(employee.id);
    if (!context.mounted) return;
    if (deleted) {
      Messages.showSuccess('Colaborador excluído', context);
    } else {
      Messages.showError('Erro ao excluir colaborador', context);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isAdm = employee is UserModelAdm;
    final summary = _workSummary();
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 20),
      padding: const EdgeInsets.fromLTRB(16, 14, 8, 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: ColorsConstants.border),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0D000000),
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              AvatarWidget(
                hideUploadingButton: true,
                name: employee.name,
                imageUrl: employee.avatar,
                size: 52,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            employee.name,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: ColorsConstants.textDark,
                            ),
                          ),
                        ),
                        if (isAdm) ...[
                          const SizedBox(width: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: ColorsConstants.browLight,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Text(
                              'Você',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: ColorsConstants.brow,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                    if (summary.isNotEmpty) ...[
                      const SizedBox(height: 2),
                      Text(
                        summary,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 12,
                          color: ColorsConstants.textMuted,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              IconButton(
                tooltip: 'Editar',
                onPressed: () => _edit(context, ref),
                icon: const Icon(
                  BarbershopIcons.penEdit,
                  size: 18,
                  color: ColorsConstants.brow,
                ),
              ),
              // O adm não pode se excluir pela lista.
              if (!isAdm)
                IconButton(
                  tooltip: 'Excluir',
                  onPressed: () => _delete(context, ref),
                  icon: const Icon(
                    BarbershopIcons.trash,
                    size: 18,
                    color: ColorsConstants.red,
                  ),
                ),
            ],
          ),
          const SizedBox(height: 14),
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.of(context)
                          .pushNamed('/schedule', arguments: employee);
                    },
                    child: const Text('Agendar'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.of(context)
                          .pushNamed('/employee/schedule', arguments: employee);
                    },
                    child: const Text('Ver agenda'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
