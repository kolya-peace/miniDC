# Документация инструментов
Проверено при подготовке 03.12.2026. Конкретные версии коллекций/providers закрепить в коде перед внедрением.
- [Terraform state](https://developer.hashicorp.com/terraform/language/state)
- [Terraform backend migration](https://developer.hashicorp.com/terraform/cli/commands/init)
- [Ansible check/diff](https://docs.ansible.com/ansible/latest/playbook_guide/playbooks_checkmode.html)
- [Ansible network resource modules](https://docs.ansible.com/projects/ansible/latest/network/user_guide/network_resource_modules.html)
- [Oxidized configuration](https://github.com/ytti/oxidized/blob/master/docs/Configuration.md)
- [OPNsense backup](https://docs.opnsense.org/manual/backups.html)
- [OPNsense git-backup](https://docs.opnsense.org/manual/git-backup.html)

Важные ограничения: check mode зависит от модуля; remove_secret зависит от модели устройства; OPNsense backup и приватный Git не заменяют независимый disaster recovery backup.

