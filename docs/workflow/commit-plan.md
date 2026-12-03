# План веток и проверок
Статусы не предполагают, что работа уже выполнена; закрывать по evidence в MR.

| Порядок | Ветка | Коммит | Проверка |
|---:|---|---|---|
| 0 | docs/add-project-runbooks | docs: add infrastructure and network runbooks | факты и ссылки сверены |
| 1 | refactor/split-terraform-files | refactor(terraform): split root module into focused files | исходный state найден; No changes |
| 2 | chore/remote-terraform-state | chore(terraform): configure GitLab HTTP backend | все прежние addresses на месте; No changes; locking |
| 3 | feat/protect-stateful-resources | feat(terraform): protect stateful resources from destroy | нет replacement; lifecycle review |
| 4 | fix/sync-topology-with-state | fix(topology): align VMIDs and VLANs | schema, inventory, plan |
| 5 | fix/describe-opnsense-nics | fix(terraform): describe existing OPNsense NICs | NIC/MAC/bridge сохранены |
| 6 | chore/terraform-ci | chore(ci): validate Terraform configuration | ошибка fmt блокирует pipeline |
| 7 | feat/ansible-inventory | feat(ansible): build inventory from topology | graph и list-hosts |
| 8 | feat/linux-baseline | feat(ansible): configure Linux baseline | canary, health, второй запуск changed=0 |
| N1 | docs/network-design | docs(network): document VLANs and traffic policy | согласование с Terraform-владельцем |
| N2 | feat/network-backup | feat(network): add private configuration backup workflow | backup и тест restore в лаборатории |
| N3 | feat/gns3-lab | feat(network): add reproducible GNS3 lab | связь устройств, отказ GNS3 не влияет на PROD |
| N4 | feat/network-baseline | feat(ansible): configure lab network baseline | vendor modules, canary, rollback |

N1/N2 могут разрабатываться параллельно инфраструктурным задачам. Применение изменений общей сети согласуется, чтобы не потерять доступ к GitLab, ans01 и backend.
Сетевые исправления, backend migration и структурный refactor не смешивать в одном MR.

