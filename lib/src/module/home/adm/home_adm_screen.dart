import 'dart:developer';

import 'package:dw_barbershop/src/core/providers/application_provider.dart';
import 'package:dw_barbershop/src/core/ui/barbershop_icons.dart';
import 'package:dw_barbershop/src/core/ui/constants.dart';
import 'package:dw_barbershop/src/core/ui/widgets/barbershop_loader.dart';
import 'package:dw_barbershop/src/module/home/adm/home_adm_state.dart';
import 'package:dw_barbershop/src/module/home/adm/home_adm_vm.dart';
import 'package:dw_barbershop/src/module/home/adm/widgets/home_employee_tile.dart';
import 'package:dw_barbershop/src/module/home/widget/home_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomeAdmScreen extends ConsumerStatefulWidget {
  const HomeAdmScreen({super.key});

  @override
  ConsumerState<HomeAdmScreen> createState() => _HomeAdmScreenState();
}

class _HomeAdmScreenState extends ConsumerState<HomeAdmScreen> {
  /// Texto digitado em "Buscar Colaborador".
  String search = '';

  @override
  Widget build(BuildContext context) {
    final homeState = ref.watch(homeAdmVmProvider);
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        tooltip: 'Cadastrar colaborador',
        shape: const CircleBorder(),
        backgroundColor: ColorsConstants.brow,
        elevation: 2,
        onPressed: () async {
          // Espera voltar do cadastro para recarregar a lista com o novo colaborador.
          await Navigator.of(context).pushNamed('/employee/register');
          if (!context.mounted) return;
          ref.invalidate(getMeProvider);
          ref.invalidate(homeAdmVmProvider);
        },
        child: const Icon(
          BarbershopIcons.addEmployee,
          color: Colors.white,
          size: 26,
        ),
      ),
      body: homeState.when(
        data: (HomeAdmState data) {
          final term = search.trim().toLowerCase();
          final employees = term.isEmpty
              ? data.employee
              : data.employee
                  .where((e) => e.name.toLowerCase().contains(term))
                  .toList();
          return CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: HomeHeader(
                  showFilter: true,
                  onSearch: (value) => setState(() => search = value),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(24, 16, 24, 6),
                  child: Row(
                    children: [
                      const Text(
                        'Colaboradores',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: ColorsConstants.textDark,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 2),
                        decoration: BoxDecoration(
                          color: ColorsConstants.browLight,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          '${employees.length}',
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: ColorsConstants.brow,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              if (employees.isEmpty)
                SliverToBoxAdapter(
                  child: _EmptyState(
                    message: term.isNotEmpty
                        ? 'Nenhum colaborador encontrado'
                        : 'Nenhum colaborador cadastrado.\nToque no + para adicionar.',
                  ),
                ),
              SliverList(
                delegate: SliverChildBuilderDelegate(
                    (context, index) => HomeEmployeeTile(
                          employee: employees[index],
                        ),
                    childCount: employees.length),
              ),
              // Espaço para o botão + não cobrir o último card.
              const SliverToBoxAdapter(child: SizedBox(height: 96)),
            ],
          );
        },
        error: (error, stackTrace) {
          log('Erro ao carregar Colaboradores',
              error: error, stackTrace: stackTrace);
          return const Center(
            child: Text('Erro ao carregar dados'),
          );
        },
        loading: () {
          return const BarbershopLoader();
        },
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
      child: Column(
        children: [
          const Icon(
            Icons.person_search_rounded,
            size: 48,
            color: ColorsConstants.grey,
          ),
          const SizedBox(height: 12),
          Text(
            message,
            textAlign: TextAlign.center,
            style: const TextStyle(color: ColorsConstants.textMuted),
          ),
        ],
      ),
    );
  }
}
