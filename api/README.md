# API local do DW Barbershop

API REST usada pelo app, feita com o [json_rest_server](https://pub.dev/packages/json_rest_server).
Roda só na sua máquina, na porta 8080. Não é um servidor para uso público.

Não há banco de dados de verdade: os dados ficam no arquivo `database.json`,
nas coleções `users`, `barbershop` e `schedules`.

## Subir
```powershell
powershell -ExecutionPolicy Bypass -File api\iniciar.ps1
```
Na primeira vez o script:
- instala o `json_rest_server` (`dart pub global activate`), se ainda não estiver instalado;
- cria `config.yaml` a partir do `config.example.yaml`, com uma chave de token gerada na hora;
- cria `database.json` vazio a partir do `database.example.json`.

Se a API já estiver rodando, o script só avisa e termina.
Para subir a API e o app juntos, use o `rodar.ps1` da raiz ou o F5 do VS Code (veja o README principal).

## Arquivos
| Arquivo | No Git? | Para que serve |
|---|---|---|
| `config.example.yaml` | sim | Modelo da configuração (porta, regras de login). |
| `database.example.json` | sim | Banco vazio usado na primeira execução. |
| `iniciar.ps1` | sim | Cria os arquivos locais e sobe a API. |
| `config.yaml` | **não** | Configuração real, com a chave que assina os tokens. |
| `database.json` | **não** | Dados cadastrados pelo app (senhas em texto puro). |

## Rotas usadas pelo app
| Rota | Uso |
|---|---|
| `POST /users` | cadastro do adm (sem token) e dos colaboradores |
| `POST /auth` | login (`email`, `password`) → `access_token` |
| `GET /me` | usuário logado |
| `PUT /users/{id}` | adm vira colaborador (`work_days`, `work_hours`) |
| `GET /users?barbershop_id=` | colaboradores da barbearia |
| `POST/GET /barbershop` | barbearia do adm (`user_id=#userAuthRef`) |
| `GET /barbershop/{id}` | barbearia do colaborador |
| `POST/GET /schedules` | agendamentos (filtro `user_id` + `date`) |

## Zerar os dados
Pare a API e apague o `database.json`. Na próxima execução ele é recriado vazio.

## Cuidados
- As senhas ficam em texto puro no `database.json`, e o `GET /users` as devolve. Não use senhas reais.
- Não commite `config.yaml` nem `database.json` (já estão no `.gitignore`).
