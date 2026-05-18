# ⚡💙 EletroMax - Eletrodomésticos para sua casa

Projeto com backend em FastAPI e frontend em Flutter.

### 🧱 Estrutura do projeto

```text
avaliacao-mobile/
|- api_eletro/     # API FastAPI
|- eletromax/      # App Flutter
|- README.md
```


## 🛠️ Como rodar o backend

```bash
cd api_eletro
python -m venv .venv
.venv\Scripts\Activate.ps1
pip install -r requirements.txt
python main.py
```

A API sobe em `http://127.0.0.1:8000`.

## 📱 Como rodar o frontend

Com o backend já rodando, em outro terminal execute:

```bash
cd eletromax
flutter pub get
flutter run 
```

