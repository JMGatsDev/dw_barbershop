import 'package:dw_barbershop/src/core/providers/application_provider.dart';
import 'package:dw_barbershop/src/core/ui/constants.dart';
import 'package:dw_barbershop/src/core/ui/widgets/avatar_widget.dart';
import 'package:dw_barbershop/src/core/ui/widgets/barbershop_loader.dart';
import 'package:dw_barbershop/src/model/user_model.dart';
import 'package:dw_barbershop/src/module/home/employee/home_employee_provider.dart';
import 'package:dw_barbershop/src/module/home/widget/home_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

class HomeEmployeeScreen extends ConsumerWidget {
  const HomeEmployeeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userModelAsync = ref.watch(getMeProvider);
    return Scaffold(
      body: userModelAsync.when(
        error: (e, s) => const Center(
          child: Text('Erro ao carregar pagina'),
        ),
        loading: () => const BarbershopLoader(),
        data: (user) {
          final UserModel(:name, :id, :avatar) = user;
          final today =
              DateFormat("EEEE, d 'de' MMMM", 'pt_BR').format(DateTime.now());
          return CustomScrollView(
            slivers: [
              const SliverToBoxAdapter(
                child: HomeHeader(),
              ),
              SliverFillRemaining(
                hasScrollBody: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
                  child: Column(
                    children: [
                      AvatarWidget(
                        hideUploadingButton: true,
                        name: name,
                        imageUrl: avatar,
                        size: 88,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        name,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 20,
                          color: ColorsConstants.textDark,
                        ),
                      ),
                      const SizedBox(height: 24),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: ColorsConstants.border),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 56,
                              height: 56,
                              decoration: BoxDecoration(
                                color: ColorsConstants.browLight,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: const Icon(
                                Icons.event_available_rounded,
                                color: ColorsConstants.brow,
                                size: 28,
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Clientes hoje',
                                    style: TextStyle(
                                      fontSize: 13,
                                      color: ColorsConstants.textMuted,
                                    ),
                                  ),
                                  Text(
                                    today,
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: ColorsConstants.grey,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Consumer(builder: (context, ref, child) {
                              final totalAsync =
                                  ref.watch(getTotalSchedulesTodayProvider(id));
                              return totalAsync.when(
                                error: (e, s) => const Icon(
                                  Icons.error_outline,
                                  color: ColorsConstants.red,
                                ),
                                skipLoadingOnRefresh: false,
                                loading: () => const SizedBox(
                                  width: 40,
                                  height: 40,
                                  child: BarbershopLoader(),
                                ),
                                data: (total) => Text(
                                  '$total',
                                  style: const TextStyle(
                                    color: ColorsConstants.brow,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 36,
                                  ),
                                ),
                              );
                            }),
                          ],
                        ),
                      ),
                      const Spacer(),
                      const SizedBox(height: 24),
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          minimumSize: const Size.fromHeight(54),
                        ),
                        onPressed: () async {
                          await Navigator.of(context)
                              .pushNamed('/schedule', arguments: user);
                          ref.invalidate(getTotalSchedulesTodayProvider);
                        },
                        icon: const Icon(Icons.add_rounded),
                        label: const Text('Agendar cliente'),
                      ),
                      const SizedBox(height: 12),
                      OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size.fromHeight(54),
                        ),
                        onPressed: () {
                          Navigator.of(context)
                              .pushNamed('/employee/schedule', arguments: user);
                        },
                        icon: const Icon(Icons.calendar_month_rounded),
                        label: const Text('Ver agenda'),
                      ),
                    ],
                  ),
                ),
              )
            ],
          );
        },
      ),
    );
  }
}
