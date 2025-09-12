# 📱 CheckApp

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Firebase](https://img.shields.io/badge/Firebase-FFCA28?style=for-the-badge&logo=firebase&logoColor=black)
![GetX](https://img.shields.io/badge/GetX-FF4081?style=for-the-badge&logo=&logoColor=white)
![Supabase](https://img.shields.io/badge/Supabase-3ECF8E?style=for-the-badge&logo=supabase&logoColor=white)

**CheckApp** é um aplicativo Flutter para gerenciamento de tarefas (**to-do list**) com login via **Email/Senha** e **Google**, integração com **Supabase** e **Firebase**, e interface reativa com **GetX**.

---
## 🎬 Demonstração

[🎥 Assista à demonstração no Google Drive](https://drive.google.com/file/d/1p2V6fmpESbETnr3SmDZ1T_cm-tfHoglx/view?usp=sharing&t=17)

---

## 🚀 Tecnologias Utilizadas

- **Flutter** – desenvolvimento mobile cross-platform  
- **GetX** – gerenciamento de estado e navegação  
- **Supabase** – banco de dados e autenticação  
- **Firebase** – autenticação e push notifications  
- **GetStorage** – armazenamento local leve  

---

## 📂 Estrutura do Projeto

```bash
lib/
│  firebase_options.dart
│  main.dart
│
├───helpers
│      task_helper.dart
│
├───home
│      home.view.dart
│      home_controller.dart
│      task_view.dart
│
├───login
│   │  login.Bindings.dart
│   │  login.view.dart
│   │  loginview.controller.dart
│   │
│   └───widgets
│          emailfield.widget.dart
│          google_button.dart
│          login_button.widget.dart
│          password.widget.dart
│
├───models
│      task.dart
│      user.models.dart
│
└───services
       google_sign_in_service.dart
       marketstack_service.dart
# ⚙️ CheckApp

**CheckApp** é um aplicativo Flutter para gerenciamento de tarefas com login via Email/Senha e Google, integração com Supabase e Firebase, e interface reativa com GetX.

---

## ⚙️ Funcionalidades

- 🔐 Login com Email/Senha (Firebase)  
- 🔑 Login com Google  
- 💾 Persistência local do usuário logado com GetStorage  
- ✅ Gerenciamento de tarefas:  
  - Criar, editar e excluir  
  - Marcar como concluída (estado reativo)  
- 🌐 Integração com Supabase para CRUD de tarefas  
- 📡 Serviços externos via API (Marketstack)  
- ⚡ Interface reativa com atualização automática de tarefas  

---

## 🏗️ Estrutura de Módulos

### 🔑 Login

- Controlador → `loginview.controller.dart`  
- Tela → `login.view.dart`  
- Bindings → `login.Bindings.dart`  
- Widgets reutilizáveis → email, senha, botões  

### 🏠 Home

- Tela principal → `home.view.dart`  
- Controlador → `home_controller.dart`  
- Detalhes da tarefa → `task_view.dart`  

### 📦 Models

- `task.dart` – modelo de tarefa com estado reativo  
- `user.models.dart` – modelo de usuário  

### 🛠️ Helpers

- `task_helper.dart` – funções CRUD de tarefas  

### 🌐 Services

- `google_sign_in_service.dart` – login com Google  
- `marketstack_service.dart` – integração com API externa  

---

## 📌 Como Rodar o Projeto

1. Clone o repositório:  
   ```bash
   git clone https://github.com/seuusuario/checkapp.git

## 1. Instale as dependências

```bash
cd checkapp
flutter pub get
2. Configure o Firebase
Adicione google-services.json (Android) e GoogleService-Info.plist (iOS)

Ajuste firebase_options.dart com suas credenciais do Firebase

3. Configure o Supabase
Substitua a URL e a chave anon em main.dart pelo seu projeto Supabase

4. Rode o app
bash
Copiar código
flutter run
📸 Screenshots
(Adicione aqui imagens reais do app rodando: tela de login, lista de tarefas, etc.)

📖 Boas Práticas
🔍 Modularização clara por responsabilidade

⚡ Controle reativo de estado com GetX

💾 Persistência local com GetStorage

♻️ Widgets reutilizáveis

🚦 Tratamento detalhado de erros

🧑‍💻 Separação de lógica de negócio (helpers e services) da interface

⚠️ Atenção: Senhas não devem ser armazenadas em texto puro em produção.

🔗 Links Úteis
Documentação Flutter

GetX

Supabase

Firebase
