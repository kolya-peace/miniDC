# Работа с Git
Каждый работает под личным Unix-пользователем на ans01. Origin — внутренний GitLab. В master запрещены direct/force push; reviewer — другой участник. На GitLab Free approval может быть только организационным требованием.

Команды из корня собственного clone:
```bash
git status
git switch master
git pull --ff-only origin master
git switch -c docs/add-project-runbooks
# редактирование
git diff
git add -p
git diff --cached
git commit -m "docs: add infrastructure and network runbooks"
git push -u origin docs/add-project-runbooks
```

Если рабочий каталог не чист — сначала закончить/сохранить текущую задачу. Не выполнять reset ради переключения.
В GitLab: Code → Merge requests → New → source рабочая ветка → target master → другой reviewer → Create.
Исправления после review отправляются в ту же ветку. После approve Maintainer делает merge. После merge:
```bash
git switch master
git pull --ff-only origin master
git branch -d docs/add-project-runbooks
```
Если локальная ветка после squash не считается merged, не применять -D автоматически: сначала проверить сохранность изменений.

## Имена и частота
feat — новая возможность; fix — исправление; refactor — перестройка без изменения поведения; docs — документация; chore — CI и обслуживание.
Номер issue необязателен: feat/12-network-backup или feat/network-backup.
Коммит: type(scope): действие, например fix(network): correct server VLAN gateway.
Один commit — законченная логическая часть; push после такой части и перед завершением сеанса. Для одной задачи обычно достаточно 1–3 коммитов. WIP допустим для сохранения работы, перед merge историю привести в читаемый вид.

Если master ушёл вперёд: git fetch origin; git rebase origin/master. После rebase опубликованной личной ветки нужен git push --force-with-lease. Не переписывать общую ветку и master.

После merge отдельно проверяется свежий Terraform plan или Ansible check. Сообщение MR о применении содержит commit SHA, результат и имя оператора. Одобрение кода не доказывает безопасность конкретного plan.

