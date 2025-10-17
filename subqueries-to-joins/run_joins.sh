#!/usr/bin/env bash
# Runs student JOIN solutions in ./flattened (jn1.sql ... jn5.sql)
# and writes ./results/jn*.result.txt
# Same MySQL env vars as run_subqueries.sh

set -euo pipefail

MYSQL_USER="${MYSQL_USER:-nice}"
MYSQL_PASS="${MYSQL_PASS:-cs125-mysql}"
MYSQL_DB="${MYSQL_DB:-sakila}"
MYSQL_HOST="${MYSQL_HOST:-127.0.0.1}"
MYSQL_PORT="${MYSQL_PORT:-3306}"

mkdir -p results

for i in {1..5}; do
  sql="flattened/jn${i}.sql"
  out="results/jn${i}.result.txt"

  if [[ ! -f "$sql" ]]; then
    echo "[WARN] Missing $sql — skipping."
    continue
  fi

  echo "[INFO] Running $sql -> $out"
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

echo "[DONE] JOIN runs complete. Results in ./results"