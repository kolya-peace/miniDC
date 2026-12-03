# Работа с репозиторием

## Учётные записи и ветки

Каждый участник использует личного Unix-пользователя на управляющей машине, собственный clone, SSH-ключ и Git identity. Origin указывает на внутренний GitLab.

Основная ветка — `master`. Прямой и force push в неё запрещены. Изменения поступают через Merge Request с проверкой другим участником.

| Тип | Назначение | Пример ветки |
|---|---|---|
| feat | Новая возможность | feat/network-backup |
| fix | Исправление | fix/vlan-assignment |
| refactor | Изменение структуры без изменения поведения | refactor/split-terraform-files |
| docs | Документация | docs/update-workflow |
| chore | CI и обслуживание | chore/terraform-validation |

Номер Issue можно добавить после типа: `feat/12-network-backup`.

## Рабочий цикл

Команды выполняются из корня личного clone. Начинать задачу следует с чистого рабочего каталога:

```bash
git status
git switch master
git pull --ff-only origin master
git switch -c feat/network-backup
```

После изменения файлов и соответствующих проверок:

```bash
git diff
git add -p
git commit -m "feat(network): add configuration backup workflow"
git push -u origin feat/network-backup
```

Новые файлы добавляются явно через `git add путь/к/файлу`: `git add -p` сам по себе их не добавляет.

В GitLab создаётся MR из рабочей ветки в master. Автор назначает другого участника reviewer. Reviewer проверяет diff, соответствие задаче и результаты проверок. Автор отправляет исправления в ту же ветку. Maintainer объединяет изменения после review. В GitLab Free требование approval контролируется командой, если тариф не обеспечивает обязательную блокировку.

## Коммиты

Формат: `type(scope): действие`.

Один commit содержит законченное логическое изменение. Commit делают после готовности такой части, push — после её проверки и перед завершением рабочего сеанса. Для задачи обычно достаточно нескольких осмысленных коммитов.

Не смешивать структурный refactor, изменение адресации и миграцию state в одном MR. Подробное объяснение причины можно записать в теле коммита. Отдельный файл описания каждого изменения не требуется.

## Обновление ветки и merge

Если master изменился, обновить рабочую ветку через согласованный merge либо rebase. Rebase переписывает историю; для опубликованной личной ветки используется `git push --force-with-lease`. Общую рабочую ветку без согласования не переписывают.

После merge:

```bash
git switch master
git pull --ff-only origin master
git branch -d feat/network-backup
```

## Применение и фиксация результата

После merge ответственный оператор получает master в deployment clone, проверяет backend/state или inventory и выполняет проверки из [validation.md](validation.md).

