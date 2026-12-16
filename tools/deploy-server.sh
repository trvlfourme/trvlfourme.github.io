#!/usr/bin/env bash
# Выкладка сайта kabinetdoma.ru из терминала cPanel (SSH) на hothat.
#
# Запускать в клоне /home/<аккаунт>/repositories/kabinetdoma:
#   bash tools/deploy-server.sh          — сухой прогон: проверить клон, состав и цель, ничего не менять
#   bash tools/deploy-server.sh --push   — git pull --ff-only origin main и копирование состава в корень сайта
#
# Переменные:
#   KD_DEPLOYPATH  — корень сайта (по умолчанию $HOME/kabinetdoma.ru); путь обязан заканчиваться на /kabinetdoma.ru
#
# Состав берётся из tools/public-manifest.txt — те же записи, что в .cpanel.yml:
# общие + «только cPanel», секция «только GitHub Pages» пропускается.
# Клон лежит ВНЕ корня сайта: docs/, tools/, app/ и .git туда не попадают.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

PUSH=0
[ "${1:-}" = "--push" ] && PUSH=1
case "${1:-}" in
  ""|--push) ;;
  *) echo "ОШИБКА: неизвестный аргумент $1 (нужен --push или без аргументов)" >&2; exit 1 ;;
esac

TARGET="${KD_DEPLOYPATH:-${HOME:-/home/$(whoami)}/kabinetdoma.ru}"
TARGET="${TARGET%/}"
case "$TARGET" in
  */kabinetdoma.ru) ;;
  *) echo "ОШИБКА: корень сайта должен заканчиваться на /kabinetdoma.ru, сейчас «$TARGET»" >&2; exit 1 ;;
esac

echo "1/4  проверяю клон"
if [ ! -f tools/public-manifest.txt ]; then
  echo "ОШИБКА: нет tools/public-manifest.txt — это не тот репозиторий (нужен trvlfourme/trvlfourme.github.io)" >&2
  exit 1
fi
HEAD_SHA="$(git rev-parse --short HEAD)"
if [ -n "$(git status --porcelain --untracked-files=no)" ]; then
  echo "     в клоне есть изменённые отслеживаемые файлы (git status не пуст)"
  if [ "$PUSH" = "1" ]; then
    echo "ОШИБКА: правки в клоне мешают git pull --ff-only; разберитесь с ними (git checkout -- . / git stash) и повторите" >&2
    exit 1
  fi
fi
if [ -n "$(git status --porcelain --untracked-files=normal | grep '^??' || true)" ]; then
  echo "     в клоне есть неотслеживаемые файлы (выкладке не мешают)"
fi
echo "     клон $ROOT, HEAD $HEAD_SHA ($(git log -1 --format='%ad' --date=short))"

echo "2/4  состав по манифесту"
ITEMS="$(awk '/^#/ { if ($0 ~ /только cPanel/) sec = "cpanel"; else if ($0 ~ /GitHub Pages/) sec = "pages"; else if ($0 ~ /общие/) sec = "common"; next } NF == 0 { next } sec == "pages" { next } { printf "%s ", $0 }' tools/public-manifest.txt)"
if [ -z "$ITEMS" ]; then
  echo "ОШИБКА: tools/public-manifest.txt пуст" >&2
  exit 1
fi

STAGE="$(mktemp -d)"
trap 'rm -rf "$STAGE"' EXIT
# mktemp даёт 700; cp -a src/. dst/ переносит права каталога-источника на корень сайта,
# поэтому stage обязан быть 755, иначе сайт перестаёт читать веб-сервер (T-216).
chmod 755 "$STAGE"
shopt -s nullglob
for item in $ITEMS; do
  matches=( $item )
  for src in "${matches[@]}"; do
    [ -e "$src" ] || continue
    mkdir -p "$STAGE/$(dirname "$src")"
    cp -a "$src" "$STAGE/$src"
  done
done
shopt -u nullglob
find "$STAGE" -name '*.md' -type f -delete 2>/dev/null || true

for f in docs tools app content node_modules _prodcheck _prerender _hothatcheck .git \
         CNAME .nojekyll _redirects AGENTS.md README.md HANDOFF.md; do
  if [ -e "$STAGE/$f" ]; then
    echo "ОШИБКА: в публикации остался служебный путь $f" >&2
    exit 1
  fi
done
FILES="$(find "$STAGE" -type f | wc -l | tr -d ' ')"
SIZE="$(du -sh "$STAGE" | cut -f1 | tr -d ' ')"
echo "     файлов $FILES, объём $SIZE"

echo "3/4  проверяю корень сайта"
if [ ! -d "$TARGET" ]; then
  echo "ОШИБКА: каталога сайта $TARGET нет; проверьте KD_DEPLOYPATH (обычно \$HOME/kabinetdoma.ru)" >&2
  exit 1
fi
if [ ! -w "$TARGET" ]; then
  echo "ОШИБКА: нет прав на запись в $TARGET" >&2
  exit 1
fi
echo "     $TARGET доступен для записи"

echo "4/4  итог"
if [ "$PUSH" = "0" ]; then
  echo "сухой прогон: файлов $FILES, объём $SIZE; на сайте $TARGET ничего не изменено"
  echo "чтобы выложить: bash tools/deploy-server.sh --push"
  exit 0
fi

echo "     обновляю клон из origin/main"
git pull --ff-only origin main
NEW_SHA="$(git rev-parse --short HEAD)"
echo "     HEAD $HEAD_SHA → $NEW_SHA"
if [ "$NEW_SHA" != "$HEAD_SHA" ]; then
  echo "     клон обновился — пересобираю состав из нового HEAD"
  rm -rf "$STAGE"
  mkdir -p "$STAGE"
  shopt -s nullglob
  for item in $ITEMS; do
    matches=( $item )
    for src in "${matches[@]}"; do
      [ -e "$src" ] || continue
      mkdir -p "$STAGE/$(dirname "$src")"
      cp -a "$src" "$STAGE/$src"
    done
  done
  shopt -u nullglob
  find "$STAGE" -name '*.md' -type f -delete 2>/dev/null || true
  FILES="$(find "$STAGE" -type f | wc -l | tr -d ' ')"
  SIZE="$(du -sh "$STAGE" | cut -f1 | tr -d ' ')"
fi

# Сначала убираем прошлую версию каждой записи, чтобы удалённые файлы не висели на сайте,
# потом копируем новую (как в .cpanel.yml).
for item in $ITEMS; do rm -rf "$TARGET"/$item; done
# Права корня сайта сохраняем: cp -a из stage/. иначе поставит их как у stage.
TARGET_MODE="$(stat -c '%a' "$TARGET")"
cp -a "$STAGE/." "$TARGET/"
chmod "$TARGET_MODE" "$TARGET"
/usr/bin/find "$TARGET" -name '*.md' -type f -delete 2>/dev/null || find "$TARGET" -name '*.md' -type f -delete

echo "отправлено: файлов $FILES, объём $SIZE → $TARGET (HEAD $NEW_SHA)"
echo "проверка: curl -sI https://kabinetdoma.ru/ | head -1"
