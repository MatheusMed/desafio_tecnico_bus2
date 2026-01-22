# desafio tecnico bus2

Aplicativo Flutter que consome a API **Random User** para listar usuários, exibir detalhes e salvar/remover usuários no **banco offline**.  
O projeto aplica **MVVM**, **Repository Pattern** e **injeção de dependência (GetIt)**.

---

## 🧱 Estrutura de Pastas (Arquitetura)

```text
lib/
├─ features/
│  ├─ core/                 # Código compartilhado
│  │  ├─ constants/
│  │  ├─ database/          # Storage genérico (SharedPreferences)
│  │  ├─ error/
│  │  ├─ extensions/        # Helpers (snackbar, formatar data, etc.)
│  │  ├─ network/           # Configuração Dio
│  │  └─ shared/
│  │
│  └─ randomUser/
│     ├─ data/
│     │  ├─ datasources/    # API + cache
│     │  ├─ models/         # JSON ↔ Entities
│     │  └─ repositories/   # Implementação dos repositórios
│     │
│     ├─ domain/
│     │  ├─ entities/       # Entidades de negócio
│     │  ├─ repositories/   # Contratos
│     │  └─ usecase/        # Casos de uso
│     │
│     └─ presentation/
│        ├─ viewmodels/     # MVVM (ValueNotifier)
│        ├─ views/          # Telas
│        └─ widgets/        # Componentes reutilizáveis
│
└─ main.dart                # Setup do app + GetIt


```

``` bash
▶️ Como rodar o projeto
1. Instalar dependências
flutter pub get
2. Executar
flutter run

```
