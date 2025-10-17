#!/usr/bin/env bash
# Runs subquery versions in ./ (sq1.sql ... sq5.sql) and writes ./results/sq*.result.txt
# Configure MySQL connection via env vars (with sensible defaults):
#   export MYSQL_USER=root
#   export MYSQL_PASS=yourpass
#   export MYSQL_DB=sakila
#   export MYSQL_HOST=127.0.0.1
#   export MYSQL_PORT=3306

set -euo pipefail

MYSQL_USER="${MYSQL_USER:-nice}"
MYSQL_PASS="${MYSQL_PASS:-cs125-mysql}"
MYSQL_DB="${MYSQL_DB:-sakila}"
MYSQL_HOST="${MYSQL_HOST:-127.0.0.1}"
MYSQL_PORT="${MYSQL_PORT:-3306}"

mkdir -p results

for i in {1..5}; do
  sql="sq${i}.sql"
  out="results/sq${i}.result.txt"

  if [[ ! -f "$sql" ]]; then
    echo "[WARN] Missing $sql — skipping."
    continue
  fi

  echo "[INFO] Running $sql -> $out"
  # --batch + --raw + --skip-column-names produce stable, plain-text output
  mysql \
    -u "$MYSQL_USER" \
    -h "$MYSQL_HOST" \
    -P "$MYSQL_PORT" \
    --database="$MYSQL_DB" \
    --batch --raw --skip-column-names \
    ${MYSQL_PASS:+-p"$MYSQL_PASS"} \
    < "$sql" \
    > "$out"
done

echo "[DONE] Subquery runs complete. Results in ./results"