#!/usr/bin/env bash
# Fails if a tracked file looks like personal data. Prints where, never the value.
# It cannot read images: check screenshots by eye.
set -uo pipefail
cd "$(dirname "$0")/.."
bad=0

files=$(git ls-files | grep -iE '\.(csv|xlsx?|ofx|qif)$|^(my-data|mis-datos|db|out)/|(^|/)\.env')
if [ -n "$files" ]; then
  echo "These files must not be in the repository:"
  echo "$files"
  bad=1
fi

# Personal email, artifact link, IBAN, routine id, API key
pattern='[A-Za-z0-9._%+-]+@(gmail|hotmail|outlook|yahoo|icloud)\.[a-z]+|claude\.ai/(code/)?artifacts?/[0-9a-f]{8}-|\b[A-Z]{2}[0-9]{2}( ?[0-9]{4}){5}\b|\btrig_[A-Za-z0-9]{8,}|sk-ant-[A-Za-z0-9_-]{20,}'
hits=$(git grep -nIE "$pattern" -- ':!tests/check-personal-data.sh' ':!harness/chart.umd.js' | cut -d: -f1,2)
if [ -n "$hits" ]; then
  echo "Possible personal data in:"
  echo "$hits"
  bad=1
fi

[ "$bad" = 0 ] && echo "No personal data found"
exit "$bad"
