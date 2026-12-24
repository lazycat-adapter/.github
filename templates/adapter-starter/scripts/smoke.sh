#!/usr/bin/env bash
set -euo pipefail

# 可用环境变量（由 lazycat-action build.smoke 自动注入，敏感密钥已被剥离）：
# - LAZYCAT_LPK_PATH
# - LAZYCAT_PACKAGE_ID
# - LAZYCAT_VERSION
# - LAZYCAT_TARGET_PLATFORM
# - LAZYCAT_PROJECT_ROOT

test -f "${LAZYCAT_LPK_PATH}"
echo "LPK exists: ${LAZYCAT_LPK_PATH} (${LAZYCAT_PACKAGE_ID}@${LAZYCAT_VERSION}, ${LAZYCAT_TARGET_PLATFORM})"

# 示例：按需补充容器试启动与 HTTP 探活逻辑
# docker run -d --rm --name smoke-app -p 18080:8080 "<image>"
# trap 'docker stop smoke-app >/dev/null 2>&1 || true' EXIT
# curl --fail --retry 10 --retry-delay 2 --retry-connrefused http://127.0.0.1:18080/health
