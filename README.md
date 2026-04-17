# 🌐 Clean Translator App

![Flutter](https://img.shields.io/badge/Flutter-%2302569B.svg?style=for-the-badge&logo=Flutter&logoColor=white)
![Dart](https://img.shields.io/badge/dart-%230175C2.svg?style=for-the-badge&logo=dart&logoColor=white)
![Architecture](https://img.shields.io/badge/Architecture-Clean-success?style=for-the-badge)
![Platform](https://img.shields.io/badge/Platform-iOS%20%7C%20Android-lightgrey?style=for-the-badge)

Production-ready Flutter-приложение для двунаправленного перевода текста. Проект спроектирован с упором на масштабируемость, тестируемость и строгую изоляцию бизнес-логики в соответствии с парадигмой **Clean Architecture** и принципами **SOLID**.

---

## ✨ Ключевые возможности

* **Мультиязычность:** Поддержка 20+ языковых пар через интеграцию с MyMemory Translation API.
* **Реактивный UI:** Плавное управление состояниями и индикация процессов загрузки.
* **Надежная сеть:** Кастомный HTTP-клиент с перехватом запросов (Interceptors) и логированием уровня отладки.
* **Слабая связность:** Полное внедрение зависимостей (Dependency Injection) через паттерн Service Locator.
* **Изолированная логика:** Независимые UseCases для каждого бизнес-сценария.

---

## 🏗 Архитектура

Проект имеет модульную feature-based структуру, разделенную на три независимых слоя:

### 1. Presentation Layer (UI)
Отвечает исключительно за отображение данных и захват пользовательского ввода. Не содержит бизнес-логики.
* Управление состоянием инкапсулировано внутри виджетов.
* Делегирование обработки данных слою Domain.

### 2. Domain Layer (Бизнес-логика)
Самый внутренний слой, не зависящий от Flutter, сторонних библиотек или API.
* **Entities:** Чистые модели данных (`Translation`).
* **Repositories (Contracts):** Абстрактные интерфейсы, определяющие контракты для получения данных.
* **Use Cases:** Инкапсулированные сценарии использования (например, `TranslateText`).

### 3. Data Layer (Инфраструктура)
Реализует контракты, заданные в Domain слое. Отвечает за взаимодействие с внешним миром (API, базы данных).
* **Models:** Data Transfer Objects (DTO) с методами сериализации (`fromJson`).
* **Data Sources:** Прямое взаимодействие с сетью (Dio).
* **Repository Implementations:** Маршрутизация данных между источниками и маппинг DTO в сущности Domain.

---

## 🛠 Технологический стек

* **Core:** Flutter, Dart
* **Network:** Dio
* **DI/IoC:** GetIt
* **Logging:** Pretty Dio Logger
* **Architecture Pattern:** Clean Architecture

---

## 📂 Структура репозитория

```text
lib/
├── core/
│   ├── di/
│   │   └── service_locator.dart
│   └── network/
│       ├── api_client.dart
│       └── dio_interceptor.dart
├── feature/
│   └── translation/
│       ├── data/
│       │   ├── datasource/
│       │   │   └── translation_remote_data_source.dart
│       │   ├── model/
│       │   │   └── translation_model.dart
│       │   └── repository/
│       │       └── translation_repository_impl.dart
│       ├── domain/
│       │   ├── entity/
│       │   │   └── translation.dart
│       │   ├── repository/
│       │   │   └── translation_repository.dart
│       │   └── usecase/
│       │       └── translate_text.dart
│       └── presentation/
│           └── translation_page.dart
└── main.dart