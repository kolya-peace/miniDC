# Terraform: проверка и применение
## Предусловия
Известны commit, node, backend/workspace и ожидаемый состав state. Единственный оператор применяет изменения. Все команды ниже — из infra/terraform.

В пользовательском clone доступны статические проверки:
```bash
terraform fmt -check -recursive
terraform init -backend=false -lockfile=readonly
terraform validate
```
Это не подключает clone к авторитетному state. Не выполнять здесь plan/apply до подготовки общего backend.

## Deployment
Пока state локальный — только исходный каталог на home-server. Сначала git status: каталог чистый. Получить master через git pull --ff-only, записать git rev-parse HEAD.
```bash
terraform workspace show
terraform state list
terraform validate
terraform plan -out=tfplan
terraform show -no-color tfplan
```
Пустой/неожиданный state или массовые create существующих ресурсов — остановиться.
Для чистого разнесения *.tf ожидается No changes, apply не нужен. Замена типа/имени resource не является механическим разнесением.

Для изменения проверить add/change/destroy, disk/NIC/MAC/VMID/VLAN и ожидаемый downtime. Сохранённый plan чувствителен; хранить вне Git с ограниченными правами. Проверить, что секреты не попали в git index.
После явного решения оператора:
```bash
terraform apply tfplan
terraform plan
```
После применения проверить сервис/маршрутизацию, затем ожидается отсутствие незапланированных изменений. Частичный apply не откатывает уже выполненные операции. При stale plan сначала выяснить изменение state; старый файл не повторять.

Не использовать -target, -refresh=false или -lock=false для обхода проблемы с state.

