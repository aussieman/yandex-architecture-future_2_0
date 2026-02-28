# Технический Радар


Интерактивный технический радар, демонстрирующий целевой технологический стек для архитектуры будущего. Радар построен на основе фреймворка AOE Technology Radar и включает анализ технологий, платформ и практик для развития системы.

## Структура радара

Технический радар организован в 4 квадранта:

1. **Языки и Фреймворки** (Languages & Frameworks)
   - Python, Go, Java, React, TypeScript

2. **Инструменты** (Tools)
   - Terraform, Kafka, Airflow, Grafana + Prometheus, Schema Registry, GitLab CI / GitHub Actions

3. **Платформы** (Platforms)
   - Yandex Cloud, Kubernetes (Yandex Managed), S3-совместимое хранилище, PostgreSQL, ClickHouse, DataHub

4. **Практики и Паттерны** (Methods & Patterns)
   - Микросервисы, DDD, Event-Driven Architecture, Data Mesh, IaC, Self-service BI

Каждая технология имеет статус (Adopt, Trial, Assess, Hold) и подробное обоснование применения.

## Запуск приложения

### Предварительные требования

- Docker и Docker Compose установлены на системе

### Шаги запуска

1. Перейдите в директорию Task5Advanced:
   ```bash
   cd Task5Advanced
   ```

2. Запустите приложение с помощью Docker Compose:
   ```bash
   docker-compose up --build
   ```

3. Откройте браузер и перейдите по адресу: [http://localhost:3000](http://localhost:3000)

### Остановка приложения

Для остановки нажмите `Ctrl+C` в терминале или выполните:
```bash
docker-compose down
```

## Дополнительные материалы

- [tech-radar.md](tech-radar.md) - Подробное описание радара с обоснованиями
- [roadmap.md](roadmap.md) - Дорожная карта развития технологий
- [tco-analysis.md](tco-analysis.md) - Анализ стоимости владения (TCO)
- [docker-compose.yml](docker-compose.yml) - Конфигурация для запуска в Docker

## Архитектура

Приложение использует:
- **AOE Technology Radar** (v4) - Фреймворк для создания интерактивного радара
- **Node.js** - Для сборки и обслуживания статического сайта
- **Docker** - Для контейнеризации и простого развертывания

Данные радара хранятся в формате Markdown в директории `radar/data/radar/2026-02-26/` с конфигурацией в `radar/data/config.json`.