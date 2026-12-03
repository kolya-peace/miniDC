# Работа сетевого участника
## Рекомендуемое разделение
Общий MiniDC остаётся командным проектом и зеркалируется в GitHub. Сетевой участник работает через собственный clone/ветки и MR, как остальные.
Предлагаемая структура (внедрять постепенно):
```text
network/
  README.md
  inventories/          # устройства, platform, ссылки на общие сети
  host_vars/            # желаемые параметры конкретных устройств
  templates/            # Jinja2, только если нет подходящего модуля
  examples/             # проверенные обезличенные конфигурации
  gns3/
    projects/           # экспортированный переносимый проект
    README.md           # версии appliances и запуск лаборатории
infra/ansible/
  playbooks/network-backup.yml
  playbooks/network-baseline.yml
  roles/network_baseline/
  roles/config_transfer/
docs/network/
```
Автоматизация Ansible единая для команды, не дублировать её в отдельном несогласованном дереве. Inventory сети подключается явно; не предполагать, что script для Linux подходит network_cli.
Общая адресация берётся из infra/topology.yml. Типы CLI/API и переменные подключения зависят от ещё не выбранных устройств/ОС.

## Кто чем управляет
| Область | Владелец изменения |
|---|---|
| Proxmox bridge и NIC VM OPNsense/GNS3 | Terraform-владелец; reviewer сетевой участник |
| OPNsense VLAN/firewall/routes | сетевой участник; reviewer инфраструктурный |
| GNS3 topology и конфиги lab routers | сетевой участник |
| Linux SFTP/service VM | инфраструктурный участник через Terraform/Ansible |
| Backup/restore устройств | сетевой участник вместе с владельцем backup |

Не менять один параметр из двух инструментов. Изменения Proxmox через UI допустимы при аварии, затем фиксируются и сверяются с Terraform.

## Отдельный приватный проект
Создать miniDC-network-backups в GitLab, без push mirror. Полные снимки и device credentials не попадают в публичный MiniDC ни в отдельной ветке, ни через CI artifacts.
У backup collector отдельная учётка; она пишет в отдельный repo/branch снимков, а не обходит protected master основного проекта.
Секретные restore archives можно хранить шифрованно вне Git; в private Git — текстовые снимки с ограниченными правами.
Автоматические снимки — observed state, шаблоны и host_vars — desired state. Снимок никогда не применяется на устройство автоматически.

## GNS3
Не коммитить vendor images, qcow2, capture pcap, credentials и весь runtime project directory. Добавлять переносимый export topology и инструкции: версии GNS3/appliances, законно полученные images, interfaces и порядок запуска.
Заявление «воспроизводимо» допустимо после теста импорта на чистой лаборатории.

