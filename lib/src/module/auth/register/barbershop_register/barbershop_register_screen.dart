import 'package:dw_barbershop/src/core/ui/helpers/messages.dart';
import 'package:dw_barbershop/src/model/barbershop_model.dart';
import 'package:dw_barbershop/src/module/auth/register/barbershop_register/barbershop_register_state.dart';
import 'package:dw_barbershop/src/module/auth/register/barbershop_register/barbershop_register_vm.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:validatorless/validatorless.dart';

import '../../../../core/ui/helpers/form_helpers.dart';
import '../../../../core/ui/widgets/hours_panel.dart';
import '../../../../core/ui/widgets/weekdays_panel.dart';
import '../../../../core/ui/widgets/form_intro.dart';
import '../../../../core/ui/widgets/section_card.dart';

class BarbershopRegisterScreen extends ConsumerStatefulWidget {
  const BarbershopRegisterScreen({super.key, this.barbershop});

  /// Barbearia a editar. Nulo no cadastro inicial.
  final BarbershopModel? barbershop;

  @override
  ConsumerState<BarbershopRegisterScreen> createState() =>
      _BarbershopRegisterScreenState();
}

class _BarbershopRegisterScreenState
    extends ConsumerState<BarbershopRegisterScreen> {
  final formKey = GlobalKey<FormState>();

  late final nameController =
      TextEditingController(text: widget.barbershop?.name);
  late final emailController =
      TextEditingController(text: widget.barbershop?.email);

  bool get isEditing => widget.barbershop != null;

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = barbershopRegisterVmProvider(widget.barbershop);
    final barberShopRegisterVm = ref.watch(provider.notifier);

    ref.listen(provider, (_, state) {
      switch (state.status) {
        case BarbershopRegisterStateStatus.initial:
          break;
        case BarbershopRegisterStateStatus.success when isEditing:
          Messages.showSuccess('Barbearia atualizada com sucesso', context);
          Navigator.of(context).pop();
        case BarbershopRegisterStateStatus.success:
          Navigator.of(context)
              .pushNamedAndRemoveUntil('/home/adm', (route) => false);
        case BarbershopRegisterStateStatus.error:
          Messages.showError(
              isEditing
                  ? 'Erro ao atualizar a barbearia'
                  : 'Erro ao cadastrar a barbearia',
              context);
      }
    });

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Editar barbearia' : 'Cadastrar barbearia'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 32),
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              FormIntro(
                title: isEditing ? 'Sua barbearia' : 'Quase lá',
                subtitle: isEditing
                    ? 'Atualize os dados e o horário de funcionamento.'
                    : 'Conte como é a sua barbearia e quando ela abre.',
              ),
              SectionCard(
                title: 'Dados da barbearia',
                icon: Icons.storefront_outlined,
                child: Column(
                  children: [
                    TextFormField(
                      onTapOutside: (_) => unFocus(context),
                      controller: nameController,
                      textInputAction: TextInputAction.next,
                      decoration: const InputDecoration(
                        label: Text('Nome'),
                      ),
                      validator: Validatorless.required('Nome Obrigatório'),
                    ),
                    const SizedBox(height: 14),
                    TextFormField(
                      onTapOutside: (_) => unFocus(context),
                      controller: emailController,
                      keyboardType: TextInputType.emailAddress,
                      validator: Validatorless.multiple(
                        [
                          Validatorless.required('E-mail obrigatório'),
                          Validatorless.email('E-mail invalido')
                        ],
                      ),
                      decoration: const InputDecoration(
                        label: Text('E-mail'),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              WeekdaysPanel(
                title: 'Dias de funcionamento',
                selectedDays: widget.barbershop?.openingDays,
                onPressed: (value) {
                  barberShopRegisterVm.addOrRemoveOpenDays(value);
                },
              ),
              const SizedBox(height: 16),
              HoursPanel(
                title: 'Horários de funcionamento',
                selectedTimes: widget.barbershop?.openingHours,
                onHourPressed: (int value) {
                  barberShopRegisterVm.addOrRemoveOpenHours(value);
                },
                startTime: 6,
                endTime: 23,
              ),
              const SizedBox(height: 28),
              ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size.fromHeight(54),
                  ),
                  onPressed: () {
                    switch (formKey.currentState?.validate()) {
                      case false || null:
                        Messages.showError('Formulario Invalido', context);
                      case true:
                        final BarbershopRegisterState(
                          :openingDays,
                          :openingHours
                        ) = ref.read(provider);
                        if (openingDays.isEmpty || openingHours.isEmpty) {
                          Messages.showError(
                              'Selecione os dias e horários de atendimento',
                              context);
                          return;
                        }
                        barberShopRegisterVm.registerBarbersop(
                            nameController.text, emailController.text);
                    }
                  },
                  child:
                      Text(isEditing ? 'Salvar alterações' : 'Criar barbearia'))
            ],
          ),
        ),
      ),
    );
  }
}
