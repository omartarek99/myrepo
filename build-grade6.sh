#!/usr/bin/env bash
# Rebuilds grade6/index.html from index.html (the grade 5 page).
# Make every change in index.html, then run: ./build-grade6.sh
set -euo pipefail
cd "$(dirname "$0")"

GRADE5_TEAMS='https://teams.microsoft.com/meet/377886868925549?p=B9jHHU0qfw8M6jMyG8'
GRADE6_TEAMS='https://teams.microsoft.com/meet/3745356467193101?p=Gq1LA5cqyHRQwXVREJ'

mkdir -p grade6
sed -e 's/للصف الخامس/للصف السادس/g' \
    -e 's/الصف الخامس/الصف السادس/g' \
    -e 's/رياضيات-خامس/رياضيات-سادس/g' \
    -e 's/data-grade="5"/data-grade="6"/' \
    -e "s#${GRADE5_TEAMS}#${GRADE6_TEAMS}#g" \
    index.html > grade6/index.html

# Stop if anything grade-5 specific slipped through
if grep -q 'خامس\|377886868925549\|data-grade="5"' grade6/index.html; then
  echo "grade6/index.html still contains grade 5 text or the grade 5 Teams link" >&2
  exit 1
fi
echo "grade6/index.html rebuilt from index.html"
