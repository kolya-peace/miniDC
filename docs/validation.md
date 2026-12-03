# Проверка и применение изменений

Проверки выполняются соразмерно изменению. Они дополняют review кода и проверку результата на стенде.

## Terraform

В пользовательском clone, из `infra/terraform/`:

```bash
terraform fmt -check -recursive
terraform init -backend=false -lockfile=readonly
terraform validate
```

Эти команды проверяют конфигурацию; они не подключают clone к авторитетному state.

Настоящий plan/apply выполняется только из доверенной deployment-среды. Перед запуском оператор проверяет чистый Git-каталог, commit, backend, workspace и ожидаемый состав state:

```bash
git status --short
git rev-parse HEAD
terraform workspace show
terraform state list
terraform plan -out=tfplan
terraform show -no-color tfplan
```

При структурном refactor ожидается `No changes`. При изменении ресурсов проверяются add/change/destroy, replacement, VMID, диски, NIC, MAC, bridge и VLAN. Изменения объектов с данными требуют проверенного backup и способа восстановления.

После проверки плана оператор применяет именно его:

```bash
terraform apply tfplan
terraform plan
```

Сохранённый plan содержит чувствительные данные и не добавляется в Git. При stale plan или частичном apply сначала выясняется состояние ресурсов и state. Plan формируется заново после этой проверки. После применения проверяется доступность затронутых сервисов.

## Ansible

Команды выполняются из `infra/ansible/` с inventory из `ansible.cfg`. Путь playbook ниже — пример, его заменяют фактическим.

```bash
ansible-inventory --graph
ansible-playbook playbooks/linux-baseline.yml --syntax-check
ansible-playbook playbooks/linux-baseline.yml --list-hosts
ansible-lint
ansible-playbook playbooks/linux-baseline.yml --check --diff --limit srv-lnx01
```

Оператор сверяет адреса и целевые hosts. Check mode зависит от поддержки модулей; diff для секретных задач отключается. Успешная симуляция не заменяет проверку реального результата.

После merge сначала применяется один согласованный узел:

```bash
ansible-playbook playbooks/linux-baseline.yml --limit srv-lnx01
ansible-playbook playbooks/linux-baseline.yml --limit srv-lnx01
```

Для идемпотентного baseline повторный запуск ожидается с `changed=0`, `failed=0` и `unreachable=0`. Затем проверяются SSH и затронутые сервисы; после успешной проверки охват расширяется. Управляющий узел изменяется после проверки на другом хосте.



