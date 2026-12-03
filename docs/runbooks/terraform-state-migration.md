# Миграция в GitLab HTTP backend
Это процедура будущего внедрения; URL GitLab, project ID, state name и credentials ещё не заданы.

## До миграции
- Найти авторитетный state на home-server и сверить ожидаемые 11 addresses.
- Остановить конкурирующие операции, сохранить state через terraform state pull в новый закрытый файл.
- Проверить доступ GitLab по HTTPS с доверенным CA с обеих машин.
- Подготовить приватный backend с доступом только операторов и backup GitLab (БД, secrets и state storage).
- Проверить отсутствие state с тем же именем в целевом backend. Непустую цель не перезаписывать.

В terraform/backend.tf:
```hcl
terraform {
  backend "http" {}
}
```
Адреса/учётные данные задаются через TF_HTTP_ADDRESS, TF_HTTP_LOCK_ADDRESS, TF_HTTP_UNLOCK_ADDRESS, TF_HTTP_USERNAME, TF_HTTP_PASSWORD; методы lock/unlock — POST/DELETE по документации GitLab. Не сохранять token в HCL, shell history или MR. Точный endpoint получить из GitLab для выбранного project/state.

## Миграция
Только из исходного каталога на home-server:
```bash
terraform init -migrate-state
terraform state list
terraform plan
```
Подтвердить интерактивный перенос только в проверенную пустую цель. Ожидается No changes.

На ans01 сохранить частичные локальные state отдельно. Для deployment clone подключиться к существующему remote backend через terraform init -reconfigure, без миграции пустого state поверх удалённого. Сверить workspace, addresses и plan.

Locking тестировать отдельным тестовым state/репозиторием, не запуском двух apply к рабочим VM. После успешной миграции локальный старый state остаётся архивным backup, не источником следующих apply.
GitLab и backend находятся на том же физическом узле: независимый backup обязателен для восстановления при его отказе.

