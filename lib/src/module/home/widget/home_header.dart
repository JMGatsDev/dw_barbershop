import 'package:dw_barbershop/src/core/providers/application_provider.dart';
import 'package:dw_barbershop/src/core/ui/barbershop_icons.dart';
import 'package:dw_barbershop/src/core/ui/constants.dart';
import 'package:dw_barbershop/src/core/ui/widgets/avatar_widget.dart';
import 'package:dw_barbershop/src/core/ui/widgets/barbershop_loader.dart';
import 'package:dw_barbershop/src/model/user_model.dart';
import 'package:dw_barbershop/src/module/home/adm/home_adm_vm.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomeHeader extends ConsumerWidget {
  const HomeHeader({super.key, this.showFilter = false, this.onSearch});

  final bool showFilter;

  /// Chamado a cada letra digitada no campo "Buscar Colaborador".
  final ValueChanged<String>? onSearch;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final barbershop = ref.watch(getMyBarbershopProvider);
    final me = ref.watch(getMeProvider).value;
    // Só o administrador pode editar a barbearia.
    final isAdm = me is UserModelAdm;
    final firstName = me?.name.trim().split(' ').first ?? '';
    final topPadding = MediaQuery.paddingOf(context).top;

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.only(
          bottomRight: Radius.circular(32),
          bottomLeft: Radius.circular(32),
        ),
        color: Colors.black,
        image: DecorationImage(
          image: AssetImage(ImageConstants.backgroundChair),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        // Degradê por cima da foto para o texto ficar legível.
        decoration: const BoxDecoration(
          borderRadius: BorderRadius.only(
            bottomRight: Radius.circular(32),
            bottomLeft: Radius.circular(32),
          ),
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0x99000000), Color(0xE6000000)],
          ),
        ),
        padding: EdgeInsets.fromLTRB(24, topPadding + 16, 24, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            barbershop.maybeWhen(
              data: (barbershopData) {
                return Row(
                  children: [
                    Container(
                      width: 46,
                      height: 46,
                      alignment: Alignment.center,
                      decoration: const BoxDecoration(
                        color: ColorsConstants.brow,
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        AvatarWidget.initials(barbershopData.name),
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            barbershopData.name,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          if (isAdm)
                            InkWell(
                              borderRadius: BorderRadius.circular(6),
                              onTap: () async {
                                await Navigator.of(context).pushNamed(
                                    '/barbershop/edit',
                                    arguments: barbershopData);
                                // Ao voltar, o Flutter devolve o foco à busca
                                // e o teclado reabriria.
                                FocusManager.instance.primaryFocus?.unfocus();
                              },
                              child: const Padding(
                                padding: EdgeInsets.symmetric(vertical: 2),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(BarbershopIcons.penEdit,
                                        size: 12, color: ColorsConstants.brow),
                                    SizedBox(width: 6),
                                    Text(
                                      'Editar barbearia',
                                      style: TextStyle(
                                        color: ColorsConstants.brow,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            )
                          else
                            const Text(
                              'Colaborador',
                              style: TextStyle(
                                  color: Colors.white70, fontSize: 12),
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Material(
                      color: Colors.white.withValues(alpha: 0.12),
                      shape: const CircleBorder(),
                      child: IconButton(
                        tooltip: 'Sair',
                        onPressed: () {
                          ref.read(homeAdmVmProvider.notifier).logout();
                        },
                        icon: const Icon(
                          BarbershopIcons.exit,
                          color: Colors.white,
                          size: 22,
                        ),
                      ),
                    ),
                  ],
                );
              },
              orElse: () => const SizedBox(
                height: 46,
                child: Center(child: BarbershopLoader()),
              ),
            ),
            const SizedBox(height: 36),
            Text(
              firstName.isEmpty ? 'Bem-vindo' : 'Olá, $firstName',
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Agende um cliente',
              style: TextStyle(
                color: Colors.white,
                fontSize: 30,
                height: 1.2,
                fontWeight: FontWeight.w600,
              ),
            ),
            if (showFilter) ...[
              const SizedBox(height: 22),
              TextFormField(
                onChanged: onSearch,
                onTapOutside: (_) => FocusScope.of(context).unfocus(),
                textInputAction: TextInputAction.search,
                decoration: InputDecoration(
                  hintText: 'Buscar colaborador',
                  prefixIcon: const Icon(
                    BarbershopIcons.search,
                    color: ColorsConstants.brow,
                    size: 20,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: const EdgeInsets.symmetric(vertical: 16),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
