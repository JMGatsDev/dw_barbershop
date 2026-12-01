# 💈 DW Barbershop

App Flutter para **gestão de barbearias**: o dono cadastra a barbearia e a equipe, e cada barbeiro tem a própria agenda de atendimentos.

<!-- Prints: adicionar imagens em docs/prints/ e descomentar
<p align="center">
  <img src="docs/prints/login.png" width="230">
  <img src="docs/prints/home_adm.png" width="230">
  <img src="docs/prints/agenda.png" width="230">
</p>
-->

## ✨ Funcionalidades
- **Login e cadastro** do administrador e **cadastro da barbearia** (dias e horários de funcionamento)
- **Cadastro de colaboradores**, com os dias e horários de trabalho de cada um
- **Dois perfis de acesso:** administrador (vê toda a equipe) e colaborador (vê a própria agenda)
- **Agendamento de clientes**, escolhendo data e horário disponíveis
- **Agenda do colaborador** em visualização de calendário

## 🛠️ Tecnologias
| Área | Pacotes |
|---|---|
| Estado e injeção de dependência | `flutter_riverpod`, `riverpod_annotation` (com geração de código) |
| Estado assíncrono / loaders | `asyncstate`, `loading_animation_widget` |
| HTTP e autenticação | `dio` (com interceptor de token), `shared_preferences` |
| Formulários e mensagens | `validatorless`, `top_snackbar_flutter` |
| Calendários | `table_calendar`, `syncfusion_flutter_calendar` |

## 🧱 Arquitetura
Padrão **MVVM com Riverpod**:

```
lib/src/
├── core/          # rest client + interceptor, exceções, Either/Nil, tema, widgets e helpers
├── model/         # BarbershopModel, UserModel, ScheduleModel
├── repositories/  # acesso à API (barbershop, user, schedule)
├── services/      # regras de negócio (login)
└── module/        # telas: splash, auth, home (adm/colaborador), employee, schedule
```

- Cada tela tem **screen + view model (`_vm`) + state**.
- Erros tratados com um **`Either`** próprio, no estilo de programação funcional, em vez de exceções soltas.
- O token de acesso fica salvo no `shared_preferences` e é injetado nas requisições por um **interceptor do Dio**.

## ▶️ Como rodar
Pré-requisitos: Flutter (Dart ≥ 3.5) e o **backend da DW Barbershop** rodando (API REST na porta 8080).

1. Em `lib/src/core/rest_client/rest_client.dart`, ajuste o `baseUrl` para o endereço do seu backend.
   (Em emulador Android, `http://10.0.2.2:8080` aponta para o seu computador.)
2. Rode:
   ```bash
   flutter pub get
   dart run build_runner build -d
   flutter run
   ```

## 📚 O que aprendi
Projeto feito durante a Dart Week. Pratiquei **Riverpod com geração de código**, **MVVM**, tratamento de erros com **Either** e autenticação com **interceptor no Dio**.

---
Desenvolvido por **João Marcos Gatis**. [Portfólio](https://jmgatsdev.github.io) · [LinkedIn](https://www.linkedin.com/in/joaomarcosgatis/)
