#!/usr/bin/env bash
# Compares ./results/sq*.result.txt vs ./results/jn*.result.txt
# Shows side-by-side diffs (including matching lines), and a completion summary.

set -euo pipefail

passed=0
total=0

# Ensure results directory exists
if [[ ! -d results ]]; then
  echo "[ERROR] ./results directory not found. Run the other scripts first."
  exit 1
fi

echo "========== SIDE-BY-SIDE DIFFS =========="

for i in {1..5}; do
  sq="results/sq${i}.result.txt"
  jn="results/jn${i}.result.txt"

  if [[ ! -f "$sq" || ! -f "$jn" ]]; then
    echo
    echo "[SKIP] Task ${i}: Missing $( [[ ! -f "$sq" ]] && echo "$sq" ) $( [[ ! -f "$jn" ]] && echo "$jn" )"
    continue
  fi

  total=$((total + 1))
  echo
  echo "----- Task ${i}: sq${i} vs jn${i} -----"
  # Show both matching and differing lines; adjust width if your terminal is narrow
  diff -y --width=160 "$sq" "$jn" || true

  if cmp -s "$sq" "$jn"; then
    echo "[RESULT] Task ${i}: ✅ MATCH"
    passed=$((passed + 1))
  else
    echo "[RESULT] Task ${i}: ❌ DIFFER"
  fi
done

echo
echo "========== SUMMARY =========="
echo "Exact matches: $passed / $total completed comparisons"
if (( total > 0 )); then
  pct=$(( 100 * passed / total ))
  echo "Progress: ${pct}%"
else
  echo "Progress: 0% (no comparable result pairs found)"
fi