#!/usr/bin/env bash

set -u

PLAYWRIGHT_RESULT_PATH="/tmp/playwright-exit-code"
REPORT_HOST="${REPORT_HOST:-0.0.0.0}"
REPORT_PORT="${REPORT_PORT:-8888}"
rm -f "$PLAYWRIGHT_RESULT_PATH"

set +e
npm run qa -- run --browser "${E2E_BROWSER:-chromium}"
playwright_exit_code=$?
set -e

printf '%s\n' "$playwright_exit_code" > "$PLAYWRIGHT_RESULT_PATH"
echo "Playwright finished with exit code $playwright_exit_code."
echo "Serving the latest HTML report at http://$REPORT_HOST:$REPORT_PORT."

set +e
npm run qa -- report --host "$REPORT_HOST" --port "$REPORT_PORT"
report_exit_code=$?
set -e

echo "The HTML report server stopped with exit code $report_exit_code. The container will remain running."
exec sleep infinity
