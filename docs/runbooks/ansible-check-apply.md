# Ansible: проверки и применение
Baseline пока не реализован. Имена playbook ниже — целевые, команды запускаются после создания этих файлов, из infra/ansible. Существующий inventory script сначала проверить по ansible.cfg; не подменять путь предположением.

## Перед MR
```bash
ansible-inventory --graph
ansible-playbook playbooks/linux-baseline.yml --syntax-check
ansible-playbook playbooks/linux-baseline.yml --list-hosts
ansible-lint
ansible-playbook playbooks/linux-baseline.yml --check --diff --limit srv-lnx01
```
Inventory должен содержать ожидаемые адреса и не включать посторонние машины. Для DHCP cl-lin01 нужен подтверждённый lease/reservation; не угадывать IP.

Check mode зависит от поддержки модулей и не гарантирует безопасного реального применения. Command/shell задачи требуют продуманного changed_when и проверки режима. Diff может раскрыть секреты: использовать no_log/diff:false для чувствительных задач; не публиковать сырой вывод.

## После merge
Из доверенного deployment clone master, со служебными credentials:
```bash
ansible-playbook playbooks/linux-baseline.yml --check --diff --limit srv-lnx01
ansible-playbook playbooks/linux-baseline.yml --limit srv-lnx01
ansible-playbook playbooks/linux-baseline.yml --limit srv-lnx01
```
Успех: failed=0, unreachable=0; при втором реальном запуске changed=0 для идемпотентного baseline. Отдельно проверить SSH, время и целевой сервис. После canary расширить limit на согласованную группу.

Для SSH/firewall заранее держать резервную консоль Proxmox; ans01 менять последней, поскольку с неё идёт управление.
Rollback — предыдущая конфигурация/роль или заранее подготовленная восстановительная задача. Git revert не восстанавливает ОС автоматически.

