#!/bin/bash
set -e

# Remove um possível servidor já rodando (cache do PID)
rm -f /workspace/tmp/pids/server.pid

if [ "${1}" == "./bin/rails" ] && [ "${2}" == "server" ]; then
  ./bin/rails db:prepare
fi

# Executa o comando que foi passado (rails server, rails db:migrate, etc)
exec "$@"
