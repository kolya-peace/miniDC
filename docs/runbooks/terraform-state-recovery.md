# Пустой state и восстановление
## Инцидент MiniDC
На ans01 apply попытался создать bridge и VM повторно. Были ошибки already exists, запуск уже работающих DC и сообщение Creation complete для OPNsense. Следующий plan стал stale. По сообщению владельца OPNsense не изменилась. Пустой state и фактическую конфигурацию нужно перепроверить на обеих машинах.

## Действия
1. Остановить apply у всех участников.
2. Сохранить имеющиеся terraform.tfstate, terraform.tfstate.backup и plan в закрытом каталоге с уникальным именем. Не перезаписывать backup существующим именем.
3. На ans01 и home-server выполнить:
```bash
pwd
terraform workspace show
terraform state list
git rev-parse HEAD
```
4. Проверить backend в коде/окружении локально, не публикуя credentials. Не путать .terraform/terraform.tfstate (метаданные backend) с state ресурсов.
5. На Proxmox сверить qm config 502, qm config 509, qm config 510, pct config 101 и Tasks. Успех отдельной create-операции требует проверки даже при общем failed apply.
6. Если исходный state найден — использовать его как основу после сверки всех bindings. Частичный ans01 state не заменяет исходный.
7. Если исходный state утрачен — восстановить проверенный backup. При отсутствии backup подготовить import каждого resource отдельно по документации конкретного provider/version.

Не удалять VM для устранения already exists. Не сливать JSON вручную и не использовать state push -force. Два независимых state, управляющих одними VM, не оставлять активными. Recovery/import/state push — отдельная согласованная операция после backup.

