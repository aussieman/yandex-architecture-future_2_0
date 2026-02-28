# Интеграция с CI/CD и удалённым хранением состояния

Это задание демонстрирует автоматизацию развёртывания инфраструктуры Terraform через GitHub Actions с использованием удалённого состояния в Yandex Object Storage (S3-совместимое хранилище).

## Обзор

- **Backend**: Yandex Object Storage для хранения Terraform state
- **CI/CD**: GitHub Actions для автоматизации terraform init, plan и apply
- **Безопасность**: Использование GitHub Secrets для credentials
- **Approval**: Ручное подтверждение для apply через GitHub Environments

## Структура проекта

```
Task2Advanced/
├── modules/
│   └── vm/          # Переиспользуемый модуль VM
├── envs/
│   ├── dev/
│   ├── stage/
│   └── prod/        # Окружения с backend конфигурацией
├── .github/
│   └── workflows/
│       └── terraform.yml  # GitHub Actions workflow
└── README.md
```

## Настройка Backend

Каждое окружение использует S3 backend с Yandex Object Storage:

- **Endpoint**: `https://storage.yandexcloud.net`
- **Bucket**: Указывается в переменной `backend_bucket`
- **Key**: `terraform/{env}/terraform.tfstate`

### Переменные для Backend

Добавлены в `variables.tf` каждого окружения:
- `access_key`: Ключ доступа для Object Storage
- `secret_key`: Секретный ключ для Object Storage
- `backend_bucket`: Имя бакета для хранения state

## GitHub Actions Workflow

### Файл: `.github/workflows/terraform.yml`

Workflow состоит из двух jobs:

1. **terraform-plan**: Выполняет init, fmt, validate и plan для всех окружений
2. **terraform-apply**: Выполняет apply только после ручного подтверждения

### Триггеры

- **Push/PR**: Автоматический plan при изменениях в `Task2Advanced/`
- **Manual Dispatch**: Ручной запуск с выбором окружения и действия

### Secrets

Необходимые GitHub Secrets:
- `YC_TOKEN`: Yandex Cloud OAuth токен
- `YC_CLOUD_ID`: ID облака
- `YC_FOLDER_ID`: ID каталога
- `YC_ACCESS_KEY`: Ключ доступа для Object Storage
- `YC_SECRET_KEY`: Секретный ключ для Object Storage
- `YC_BACKEND_BUCKET`: Имя бакета для backend

### Environments

Для production окружений настроены environments с required reviewers для approval apply.

## Использование

### Автоматический Plan

При push или PR в ветки `main` или `sprint11` автоматически запускается plan для всех окружений.

### Ручной Apply

1. Перейдите в Actions → Terraform CI/CD
2. Нажмите "Run workflow"
3. Выберите окружение (dev/stage/prod)
4. Выберите действие "apply"
5. Подтвердите в environment (если требуется)

### Локальный запуск

Для локального тестирования:

```bash
cd Task2Advanced/envs/dev
terraform init
terraform plan -var-file=terraform.tfvars
terraform apply -var-file=terraform.tfvars
```

## Безопасность

- Credentials хранятся в GitHub Secrets
- State файлы не хранятся локально или в репозитории
- Apply требует ручного подтверждения для production
- Используются environment variables для передачи secrets

## Переменные окружения

Workflow использует следующие переменные:
- `TF_VAR_yandex_token`
- `TF_VAR_cloud_id`
- `TF_VAR_folder_id`
- `TF_VAR_access_key`
- `TF_VAR_secret_key`
- `TF_VAR_backend_bucket`

## Примечания

- Убедитесь, что бакет в Object Storage создан заранее
- Для production окружений настройте required reviewers в GitHub Environments
- Workflow использует Terraform 1.5.0
- AWS CLI настроен для работы с Yandex Object Storage