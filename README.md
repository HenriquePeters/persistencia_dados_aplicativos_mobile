# Flutter Persistence & Cloud Demo

Projeto de exemplo que inclui:
- Tema persistido com SharedPreferences
- Token com Flutter Secure Storage
- CRUD de Tarefas com SQLite (sqflite)
- Cadastro de usuários no Firebase Firestore
- Listagem de produtos no Supabase

## Como usar

1. Instale dependências: flutter pub get


2. Configure Firebase:
- Android: coloque `google-services.json` em `android/app/`
- iOS: coloque `GoogleService-Info.plist` em `ios/Runner/`

3. Configure Supabase:
- Defina `SUPABASE_URL` e `SUPABASE_ANON_KEY` via `--dart-define` ou arquivo `.env` (não comitar).

4. Rodar:

flutter run --dart-define=SUPABASE_URL=https://xyz.supabase.co
 --dart-define=SUPABASE_ANON_KEY=your_anon_key


## Estrutura
(veja arquivos em /lib)

## Segurança
Nunca comite `google-services.json`, `GoogleService-Info.plist` ou chaves do Supabase.



