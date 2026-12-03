# 💈 DW Barbershop

App Flutter para **gestão de barbearias**: o dono cadastra a barbearia e a equipe, e cada barbeiro tem a própria agenda de atendimentos.

<p align="center">
  <img src="docs/prints/3_home_adm.jpg" width="230" alt="Home do administrador">
  <img src="docs/prints/5_agendar_cliente.jpg" width="230" alt="Agendar cliente">
  <img src="docs/prints/6_agenda.jpg" width="230" alt="Agenda do colaborador">
</p>

<p align="center">
  <a href="https://jmgatsdev.github.io/#/projeto/barbershop"><b>Ver todas as telas no meu portfólio</b></a>
</p>

<details>
<summary>Mais telas</summary>
<p align="center">
  <img src="docs/prints/1_login.jpg" width="180" alt="Login">
  <img src="docs/prints/2_criar_conta.jpg" width="180" alt="Criar conta">
  <img src="docs/prints/9_cadastrar_colaborador.jpg" width="180" alt="Cadastrar colaborador">
  <img src="docs/prints/4_editar_colaborador.jpg" width="180" alt="Editar colaborador">
  <img src="docs/prints/7_detalhe_agendamento.jpg" width="180" alt="Detalhe do agendamento">
  <img src="docs/prints/8_home_colaborador.jpg" width="180" alt="Home do colaborador">
</p>
</details>

## ✨ Funcionalidades
- **Login e cadastro** do administrador e **cadastro da barbearia** (dias e horários de funcionamento)
- **Cadastro de colaboradores**, com os dias e horários de trabalho de cada um
- **Busca de colaborador** pelo nome na home do administrador
- **Edição** dos dados da barbearia e dos colaboradores
- **Exclusão de colaborador**, que apaga junto os agendamentos dele
- **Dois perfis de acesso:** administrador (vê toda a equipe) e colaborador (vê a própria agenda)
- **Agendamento de clientes**, escolhendo data e horário disponíveis
- **Agenda do colaborador** em visualização de calendário
- **Visual próprio:** tema claro em tons de bege e marrom, cartões e avatar com as iniciais de cada pessoa

## 🛠️ Tecnologias
| Área | Pacotes |
|---|---|
| Estado e injeção de dependência | `flutter_riverpod` 3, `riverpod_annotation` (com geração de código) |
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
Pré-requisitos: Flutter 3.47+ e um emulador Android (ou celular na mesma rede Wi-Fi).

A API fica na pasta [`api/`](api/README.md) e roda **só na sua máquina** (porta 8080), com o [json_rest_server](https://pub.dev/packages/json_rest_server). Não há servidor público.

**Jeito mais rápido (Windows):** sobe a API numa janela própria e roda o app no emulador.
```powershell
powershell -ExecutionPolicy Bypass -File .\rodar.ps1
```

**No VS Code:** aperte **F5**. A tarefa "Subir API" sobe a API antes de rodar o app.

**Manual:**
```bash
flutter pub get
powershell -ExecutionPolicy Bypass -File api/iniciar.ps1   # em outro terminal
flutter run --dart-define=API_URL=http://10.0.2.2:8080
```

O endereço da API vem do `API_URL`. O padrão é `http://10.0.2.2:8080`, que no emulador Android aponta para o seu computador.
Em celular físico, use o IP do seu PC na rede: `.\rodar.ps1 -ApiUrl http://<ip-do-pc>:8080` (não commite esse IP).

Na primeira execução, o `api/iniciar.ps1` cria `api/config.yaml` (com uma chave gerada na hora) e `api/database.json` (banco vazio). Os dois ficam fora do Git.

## 📚 O que aprendi
Projeto feito durante a Dart Week e depois atualizado para o Flutter 3.47 e o Riverpod 3, ganhando busca, edição, exclusão e um visual novo. Pratiquei **Riverpod com geração de código**, **MVVM**, tratamento de erros com **Either** e autenticação com **interceptor no Dio**.

---
Desenvolvido por **João Marcos Gatis**. [Portfólio](https://jmgatsdev.github.io) · [LinkedIn](https://www.linkedin.com/in/joaomarcosgatis/)
