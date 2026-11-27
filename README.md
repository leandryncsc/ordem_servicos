# 🚗 Autos — Ordem de Serviço

> Aplicativo mobile para **gestão de ordens de serviço automotivo**, com geração e compartilhamento de PDF profissional.

<p align="center">
  <img src="assets/images/logo.png" alt="Autos Logo" width="180"/>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-3.x-02569B?style=for-the-badge&logo=flutter&logoColor=white" />
  <img src="https://img.shields.io/badge/Dart-2.18%2B-0175C2?style=for-the-badge&logo=dart&logoColor=white" />
  <img src="https://img.shields.io/badge/Android-API%2021%2B-3DDC84?style=for-the-badge&logo=android&logoColor=white" />
  <img src="https://img.shields.io/badge/iOS-13%2B-000000?style=for-the-badge&logo=apple&logoColor=white" />
  <img src="https://img.shields.io/badge/Arquitetura-Clean%20Architecture-blueviolet?style=for-the-badge" />
</p>

---

## 📋 Sumário

- [Sobre o Projeto](#-sobre-o-projeto)
- [Funcionalidades](#-funcionalidades)
- [Stack Tecnológica](#-stack-tecnológica)
- [Arquitetura](#-arquitetura)
- [Estrutura de Pastas](#-estrutura-de-pastas)
- [Como Executar](#-como-executar)
- [Dependências](#-dependências)
- [UI & Design System](#-ui--design-system)

---

## 📌 Sobre o Projeto

O **Autos — Ordem de Serviço** é uma aplicação móvel desenvolvida em **Flutter** voltada para oficinas mecânicas e prestadores de serviço automotivo. Permite o preenchimento rápido de ordens de serviço diretamente no celular, com cálculo automático de valores e exportação do documento em **PDF** para compartilhamento via WhatsApp, e-mail ou qualquer outro aplicativo.

---

## ✨ Funcionalidades

### 👤 Gestão do Cliente
- Cadastro do **nome** do cliente
- Campo de **contato** com máscara automática de telefone `(XX) XXXX-XXXX` / `(XX) 9XXXX-XXXX`
- Dados do **veículo**: modelo, placa e quilometragem atual (KM)

### 🔧 Ordem de Serviço
- Adição de **múltiplos itens/serviços** de forma dinâmica
- Campos por item:
  - **Quantidade** (somente números inteiros)
  - **Descrição** do serviço ou peça (campo de texto livre)
  - **Preço unitário** com formatação monetária automática em Real (`R$`)
- Cálculo automático do **subtotal por item** (Qtd × Preço)
- Cálculo e exibição do **valor total geral** da ordem de serviço em tempo real
- **Remoção individual** de itens com um toque

### 📄 Exportação & Compartilhamento
- Geração de **PDF profissional** contendo:
  - Logo da empresa
  - Dados completos do cliente e veículo
  - Tabela de itens com colunas: Qtd, Descrição, Preço Unitário e Preço Total
  - Total geral consolidado
- Compartilhamento nativo do arquivo PDF via **Share Sheet** do sistema operacional (WhatsApp, Gmail, Drive, etc.)

### 🎨 Interface
- Design System próprio com paleta de cores profissional (tema automotivo)
- **AppBar** com gradiente e ícone de identidade visual
- **Cards** com sombras e bordas arredondadas
- Campos de formulário com **ícones prefixados** e bordas de foco coloridas
- **Empty state** visual quando nenhum item foi adicionado
- **Card de total** com gradiente e destaque tipográfico

---

## 🛠 Stack Tecnológica

| Camada | Tecnologia | Versão |
|---|---|---|
| **Linguagem** | Dart | `>= 2.18.1` |
| **Framework UI** | Flutter | `3.x` |
| **Gerência de Estado** | Provider | `^6.0.3` |
| **Programação Funcional** | FPDart | `^0.2.0` |
| **Geração de PDF** | PDF (dart) | `^3.8.1` |
| **Compartilhamento** | Share Plus | `^4.0.10` |
| **Armazenamento Temporário** | Path Provider | `^2.0.11` |
| **Localização / Moeda** | Intl | `^0.17.0` |
| **Formatação de Campos BR** | Brasil Fields | `^1.3.1` |
| **Ícones** | Cupertino Icons | `^1.0.2` |

### Plataformas Suportadas

| Plataforma | Suporte |
|---|---|
| ✅ Android | API 21+ (Android 5.0 Lollipop) |
| ✅ iOS | iOS 13+ |
| ✅ Windows | Win10+ |
| ✅ macOS | macOS 10.14+ |
| ✅ Web | Chrome, Firefox, Edge |

---

## 🏗 Arquitetura

O projeto segue os princípios de **Clean Architecture**, separando responsabilidades em camadas bem definidas e garantindo baixo acoplamento e alta testabilidade.

```
┌─────────────────────────────────────────────────────┐
│                   PRESENTER LAYER                   │
│         (Widgets, Pages, Controllers/State)         │
├─────────────────────────────────────────────────────┤
│                    DOMAIN LAYER                     │
│         (Entities, Use Cases, Repositories)         │
├─────────────────────────────────────────────────────┤
│                INFRASTRUCTURE LAYER                 │
│        (Repository Impl, Datasource Interface)      │
├─────────────────────────────────────────────────────┤
│                   EXTERNAL LAYER                    │
│       (Datasource Impl — Share, PDF, Storage)       │
└─────────────────────────────────────────────────────┘
```

### Padrões Aplicados

| Padrão | Descrição |
|---|---|
| **Clean Architecture** | Separação em camadas: Domain, Infra, External, Presenter |
| **Repository Pattern** | Abstração do acesso a dados via interfaces (`IRepository`) |
| **Use Case Pattern** | Regras de negócio isoladas em classes de caso de uso (`Usecase`) |
| **Provider (ChangeNotifier)** | Gerência de estado reativa sem frameworks externos complexos |
| **Dependency Injection** | Injeção manual de dependências via construtores |
| **Either (FP)** | Tratamento funcional de erros com `Either<Exception, Unit>` do FPDart |

---

## 📁 Estrutura de Pastas

```
lib/
├── core/
│   ├── params/
│   │   └── params.dart                     # Parâmetros globais (ShareDocumentParam)
│   ├── services/
│   │   └── share/
│   │       ├── i_share_service.dart        # Contrato do serviço de compartilhamento
│   │       ├── share_service.dart          # Implementação via share_plus
│   │       └── helpers/
│   │           └── params.dart             # Parâmetros do serviço de share
│   ├── theme/
│   │   └── app_theme.dart                  # Design System: cores, tipografia, tema
│   └── utils/
│       └── formatters.dart                 # Máscaras: moeda, telefone
│
├── nf/
│   ├── domain/
│   │   ├── entities/
│   │   │   ├── client_entity.dart          # Entidade do cliente
│   │   │   └── item_entity.dart            # Entidade de item da OS
│   │   ├── repositorys/
│   │   │   └── i_share_nf_repository.dart  # Contrato do repositório
│   │   └── usecases/
│   │       └── share_document/
│   │           ├── i_share_nf_usecase.dart # Interface do caso de uso
│   │           └── share_nf_usecase.dart   # Implementação: valida e delega
│   │
│   ├── infra/
│   │   ├── datasources/
│   │   │   └── i_share_nf_datasource.dart  # Interface do datasource
│   │   └── repositorys/
│   │       └── share_nf_repository.dart    # Implementação do repositório
│   │
│   ├── extenal/
│   │   └── datasource/
│   │       └── share_nf_datasource.dart    # Acesso externo: PDF + Share
│   │
│   └── presenter/
│       ├── controllers/
│       │   └── nf_controller.dart          # Estado: itens, totais, PDF, CRUD
│       ├── pages/
│       │   └── nf_page.dart                # Tela principal da ordem de serviço
│       └── widgets/
│           ├── client_widget.dart          # Formulário de dados do cliente
│           └── item_widget.dart            # Card de item/serviço com subtotal
│
├── shared_registrant.dart
└── main.dart                               # Ponto de entrada + DI manual
```

---

## 🚀 Como Executar

### Pré-requisitos

- [Flutter SDK](https://flutter.dev/docs/get-started/install) `>= 3.0.0`
- [Dart SDK](https://dart.dev/get-dart) `>= 2.18.1`
- Android Studio / Xcode (para emuladores)
- Dispositivo físico ou emulador configurado

### Passo a Passo

```bash
# 1. Clone o repositório
git clone https://github.com/seu-usuario/ordem_servicos.git
cd ordem_servicos

# 2. Instale as dependências
flutter pub get

# 3. Verifique o ambiente
flutter doctor

# 4. Execute o app
flutter run

# Para plataforma específica:
flutter run -d android
flutter run -d ios
flutter run -d windows
flutter run -d chrome
```

### Build de Produção

```bash
# Android APK
flutter build apk --release

# Android App Bundle (Play Store)
flutter build appbundle --release

# iOS
flutter build ipa --release

# Windows
flutter build windows --release
```

---

## 📦 Dependências

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.2     # Ícones iOS
  provider: ^6.0.3             # Gerência de estado
  intl: ^0.17.0                # Formatação de moeda e localização
  fpdart: ^0.2.0               # Either, Unit — programação funcional
  share_plus: ^4.0.10          # Compartilhamento nativo de arquivos
  path_provider: ^2.0.11       # Diretórios temporários do sistema
  pdf: ^3.8.1                  # Geração de PDF programática
  brasil_fields: ^1.3.1        # Máscaras para campos brasileiros
```

---

## 🎨 UI & Design System

O app utiliza um Design System próprio centralizado em [`app_theme.dart`](lib/core/theme/app_theme.dart).

### Paleta de Cores

| Token | Hex | Uso |
|---|---|---|
| `primary` | `#1A237E` | AppBar, bordas focadas, elementos primários |
| `primaryLight` | `#3949AB` | FAB de compartilhar, gradientes |
| `primaryDark` | `#0D1457` | Gradiente escuro da AppBar |
| `accent` | `#FF6F00` | FAB de adicionar, subtotal de item |
| `accentLight` | `#FFB300` | Destaques âmbar |
| `background` | `#F5F6FA` | Fundo do Scaffold |
| `surface` | `#FFFFFF` | Cards e formulários |
| `surfaceVariant` | `#EEF0F8` | Header de itens, campos de input |
| `error` | `#D32F2F` | Botão de deletar item |
| `textPrimary` | `#1C1F33` | Texto principal |
| `textSecondary` | `#6B7080` | Labels, textos secundários |
| `divider` | `#DDE1F0` | Bordas e separadores |

### Tipografia

- **Fonte:** Padrão Flutter (Roboto no Android, San Francisco no iOS)
- **Pesos utilizados:** `w400`, `w500`, `w600`, `w700`, `w800`, `w900`
- **Letter-spacing** para elementos de UI em caixa alta (títulos de seção, AppBar)

---

## 📄 Licença

Este projeto está sob a licença **MIT**. Consulte o arquivo [LICENSE](LICENSE) para mais detalhes.

---

<p align="center">
  Desenvolvido com ❤️ usando <strong>Flutter</strong> & <strong>Clean Architecture</strong>
</p>
