#!/usr/bin/env bash
# SessionStart hook: installs the packages in a cloud session (claude.ai/code, scheduled tasks). Does nothing on a laptop.
[ "${CLAUDE_CODE_REMOTE:-}" = "true" ] || exit 0
cd "$(dirname "$0")/../.." || exit 0
log=/tmp/cloud-setup.log
[ -d /opt/node24/bin ] && export PATH="/opt/node24/bin:$PATH" && [ -n "${CLAUDE_ENV_FILE:-}" ] && echo 'export PATH="/opt/node24/bin:$PATH"' >>"$CLAUDE_ENV_FILE"
npm_config_onnxruntime_node_install_cuda=skip npm ci --no-audit --no-fund >"$log" 2>&1 || echo "Cloud setup: packages did not install, see $log."
echo "This is a cloud session. Read \"Cloud sessions\" in CLAUDE.md before you start."
exit 0
