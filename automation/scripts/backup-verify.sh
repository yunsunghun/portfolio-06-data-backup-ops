#!/usr/bin/env sh
# 백업 아티팩트 존재 여부만 확인하는 스텁 (실제 복호화·복원 아님)
set -eu
DIR="${BACKUP_DIR:-./backups}"
if [ ! -d "$DIR" ]; then
  echo "backup-verify: directory missing: $DIR" >&2
  exit 1
fi
count=$(find "$DIR" -type f 2>/dev/null | wc -l)
echo "backup-verify OK: $count file(s) under $DIR"
exit 0
