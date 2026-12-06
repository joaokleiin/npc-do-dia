# 🎮 NPC do Dia

## Descrição da Solução
**Nome:** NPC do Dia  
**Problema resolvido:** Falta de motivação para sair da rotina no dia a dia  
**Público-alvo:** Jovens adultos entre 18 e 30 anos  
**Principais funcionalidades:**
- Receber uma missão diferente todo dia
- Completar missões e ganhar XP
- Evoluir de nível conforme o XP acumulado
- Ver histórico de missões concluídas
- Consultar conselho do Oráculo (API externa)
- Compartilhar missão do dia com amigos

---

## Requisitos Funcionais
- Usuário poderá cadastrar seu nome de aventureiro
- Usuário poderá visualizar a missão do dia
- Usuário poderá marcar a missão como concluída e ganhar XP
- Usuário poderá visualizar seu nível e progresso de XP
- Usuário poderá consultar um conselho aleatório do Oráculo
- Usuário poderá compartilhar a missão do dia
- Usuário poderá visualizar o histórico de missões concluídas

---

## Tecnologias Utilizadas
- **Flutter:** 3.50.1
- **Dart:** SDK ^3.14.0
- **Bibliotecas:**
  - `shared_preferences: ^2.3.2` — persistência local de dados
  - `google_fonts: ^6.2.1` — tipografia customizada
  - `http: ^1.2.2` — consumo de API REST
  - `share_plus: ^10.0.0` — compartilhamento nativo do dispositivo
- **Banco de dados:** SharedPreferences (local)
- **API externa:** Advice Slip API (https://api.adviceslip.com)

---

## Arquitetura da Aplicação

### Organização dos diretórios
lib/
├── main.dart # Ponto de entrada do app
├── models/
│ └── mission.dart # Modelo de dados da missão
├── data/
│ └── missions_data.dart # Lista de missões cadastradas
├── services/
│ ├── storage_service.dart # Persistência local (SharedPreferences)
│ └── oracle_service.dart # Integração com API externa
├── screens/
│ ├── login_screen.dart # Tela de cadastro do jogador
│ ├── home_screen.dart # Tela principal
│ └── history_screen.dart # Tela de histórico
└── utils/
└── level_helper.dart # Lógica de níveis e cores


### Padrão arquitetural
Arquitetura em camadas com separação de responsabilidades:
- **Models:** definição das estruturas de dados
- **Data:** fonte de dados estáticos
- **Services:** lógica de negócio e acesso a dados
- **Screens:** interface do usuário
- **Utils:** funções auxiliares reutilizáveis

### Gerenciamento de estado
Gerenciamento local com `StatefulWidget` e `setState`, adequado para o escopo do aplicativo.

---

## Como Executar

```bash
# Instalar dependências
flutter pub get

# Rodar no Chrome
flutter run -d chrome

# Gerar APK
flutter build apk
```