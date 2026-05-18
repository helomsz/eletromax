# ⚡ EletroMax - Eletrodomésticos para sua casa

Aplicação full stack para vitrine e gerenciamento de produtos de eletrodomésticos. O projeto é dividido em duas partes:

- 🛠️ `api_eletro/`: backend em FastAPI com SQLite e documentação automática.
- 📱 `eletromax/`: frontend em Flutter consumindo a API local.

## ✨ Visão geral

O backend disponibiliza endpoints para:

- listar produtos com filtros, busca, ordenação e paginação;
- cadastrar, editar e remover produtos;
- listar promoções ativas;
- popular automaticamente o banco com dados iniciais na primeira execução.

O frontend entrega a experiência do app EletroMax com navegação, catálogo, detalhes, carrinho e fluxo visual da aplicação.

## 🧱 Estrutura do projeto

```text
avaliacao-mobile/
|- api_eletro/     # API FastAPI
|- eletromax/      # App Flutter
|- README.md
```

## ✅ Pré-requisitos

Antes de começar, tenha instalado na máquina:

- `Python 3.10+`
- `pip`
- `Flutter SDK`
- um dispositivo/emulador configurado no Flutter ou navegador para rodar em `Chrome`

Para conferir se está tudo certo:

```bash
python --version
pip --version
flutter --version
flutter doctor
```

## 🛠️ Como rodar o backend

O backend fica em `api_eletro/` e sobe uma API FastAPI em `http://127.0.0.1:8000`.

### 1. Entrar na pasta da API

```bash
cd api_eletro
```

### 2. Criar e ativar um ambiente virtual

No Windows PowerShell:

```powershell
python -m venv .venv
.\.venv\Scripts\Activate.ps1
```

Se o PowerShell bloquear scripts, execute:

```powershell
Set-ExecutionPolicy -Scope Process Bypass
```

### 3. Instalar as dependências

```bash
pip install -r requirements.txt
```

### 4. Subir a API

```bash
python main.py
```

### 5. Acessar a documentação

Com a API rodando, abra:

- Swagger UI: `http://127.0.0.1:8000/docs`
- OpenAPI JSON: `http://127.0.0.1:8000/openapi.json`

### 📌 Observações do backend

- O banco é SQLite e é criado automaticamente no primeiro uso.
- A base padrão é `eletrodomesticos.db`.
- Os dados iniciais são inseridos automaticamente quando o banco ainda está vazio.
- O servidor roda com `reload=True`, útil para desenvolvimento.

## 📱 Como rodar o frontend

O app Flutter fica em `eletromax/`.

### 1. Abrir a pasta do app

```bash
cd eletromax
```

### 2. Instalar as dependências

```bash
flutter pub get
```

### 3. Garantir que a API está rodando

O app consome a URL definida em `eletromax/lib/config/api_config.dart`:

```dart
const String baseUrl = "http://127.0.0.1:8000";
```

Então, antes de abrir o app, deixe o backend iniciado.

### 4. Rodar o app

Para listar os dispositivos disponíveis:

```bash
flutter devices
```

Para executar:

```bash
flutter run
```

Se quiser rodar no Chrome:

```bash
flutter run -d chrome
```

## 🔌 Integração frontend + backend

O fluxo esperado em desenvolvimento local é:

1. subir a API dentro de `api_eletro/`;
2. manter a API rodando em `http://127.0.0.1:8000`;
3. iniciar o app Flutter dentro de `eletromax/`.

## ⚠️ Importante sobre emulador e dispositivo físico

A URL `http://127.0.0.1:8000` funciona bem quando o app roda no navegador da mesma máquina.

Se você for executar em emulador Android ou celular físico, talvez precise ajustar a URL da API em `eletromax/lib/config/api_config.dart`:

- Android Emulator: normalmente `http://10.0.2.2:8000`
- dispositivo físico: use o IP local da sua máquina, por exemplo `http://192.168.0.10:8000`

Exemplo:

```dart
const String baseUrl = "http://10.0.2.2:8000";
```

## 🧪 Comandos úteis

### Backend

```bash
cd api_eletro
python main.py
```

### Frontend

```bash
cd eletromax
flutter pub get
flutter run
```

### Testes do Flutter

```bash
cd eletromax
flutter test
```

## 🐞 Problemas comuns

### A API não inicia

Verifique se as dependências foram instaladas corretamente:

```bash
pip install -r requirements.txt
```

### O app abre, mas não carrega produtos

Confira se:

- a API está rodando;
- a URL em `api_config.dart` corresponde ao ambiente em uso;
- a porta `8000` está livre;
- o frontend consegue acessar a máquina onde o backend está rodando.

### O Flutter não reconhece dispositivo

Execute:

```bash
flutter doctor
flutter devices
```

## 🚀 Resumo rápido

Em dois terminais separados:

### Terminal 1

```bash
cd api_eletro
python -m venv .venv
.venv\Scripts\Activate.ps1
pip install -r requirements.txt
python main.py
```

### Terminal 2

```bash
cd eletromax
flutter pub get
flutter run -d chrome
```

## 💙 Sobre o projeto

EletroMax é uma aplicação demonstrativa para catálogo de eletrodomésticos, com foco em experiência mobile, consumo de API REST e organização full stack com Flutter + FastAPI.
