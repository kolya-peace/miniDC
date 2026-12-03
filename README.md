# Документация MiniDC
Актуализация: 03.12.2026. Состояние основано на переданных конфигурациях и выводах команд, а не на текущем подключении к стенду.

## Как добавить в репозиторий
Архив содержит готовый каталог docs/. Распакуйте в отдельный каталог, просмотрите файлы и перенесите docs/ в свой clone MiniDC. При совпадении имён объедините содержимое вручную. Создайте ветку docs/add-project-runbooks и MR. Существующие файлы репозитория не перезаписывайте вслепую.

## Содержание
- [Фактическое состояние](docs/architecture/current-state.md)
- [Целевая архитектура](docs/architecture/target-state.md)
- [Сеть](docs/architecture/network.md)
- [Git workflow](docs/workflow/git-workflow.md)
- [План веток и коммитов](docs/workflow/commit-plan.md)
- [Terraform plan/apply](docs/runbooks/terraform-plan-apply.md)
- [Миграция state](docs/runbooks/terraform-state-migration.md)
- [Восстановление state](docs/runbooks/terraform-state-recovery.md)
- [Импорт существующих VM](docs/runbooks/terraform-import.md)
- [Ansible](docs/runbooks/ansible-check-apply.md)
- [Откат сетевых изменений](docs/runbooks/rollback-network-change.md)
- [Организация сетевой части](docs/network/repository-layout.md)
- [Хранение и передача конфигураций](docs/network/config-backups.md)
- [Проверки сети](docs/network/validation.md)
- [Источники](docs/references.md)

## Правила
Каждый документ различает факты, предложения и неподтверждённые параметры. Доменные роли и репликация временно вне плана. Пароли, state, бинарные планы Terraform, полные backup устройств и ключи в этот каталог не добавляются. Внутренние адреса изолированной лаборатории допустимы после решения команды; адреса доступа из интернета и секреты требуют отдельного рассмотрения перед публичным mirror.

Отдельные ADR, CODEOWNERS, CONTRIBUTING и шаблоны MR/issue сейчас не обязательны. Результат применения фиксируется коротким комментарием в MR, отдельный отчёт на каждый commit не нужен.

