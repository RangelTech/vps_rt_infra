#!/usr/bin/env bash
# Prepara a VPS para a pilha ig-operador. Idempotente; nunca troca segredo que ja existe (regra de nao rotacionar).
# - diretorios de dados com o dono de cada contêiner (tuwunel 1500, ponte 1337);
# - segredos que faltam em /opt/platform/secrets/ig-operador.env (gerados UMA vez);
# - o proxy SP copiado do rt-canais.env (mesma credencial, nao e troca).
set -euo pipefail
[ "$(hostname)" = "vmi3468840" ] || { echo "host inesperado" >&2; exit 2; }
DATA=/opt/platform/data/ig-operador
ENV=/opt/platform/secrets/ig-operador.env
install -d -m 0750 "$DATA"
install -d -m 0700 -o 1500 -g 1500 "$DATA/matrix"
install -d -m 0700 -o 1337 -g 1337 "$DATA/bridge"
install -d -m 0700 -o 10001 -g 10001 "$DATA/instagrapi"   # sessao do instagrapi (ig-relogio roda como 10001)
[ -f "$DATA/instagrapi/settings.json" ] && chown 10001:10001 "$DATA/instagrapi/settings.json" && chmod 0600 "$DATA/instagrapi/settings.json"
touch "$ENV"; chmod 0600 "$ENV"
tem() { grep -q "^$1=" "$ENV"; }
poe() { tem "$1" || { printf '%s=%s\n' "$1" "$2" >> "$ENV"; echo "criado: $1"; }; }
poe IG_MATRIX_SERVER_NAME ig-operador.local
poe IG_OPERADOR_LOCALPART operador
poe IG_MATRIX_REGISTRATION_TOKEN "$(openssl rand -hex 24)"
poe IG_BRIDGE_AS_TOKEN "$(openssl rand -hex 32)"
poe IG_BRIDGE_HS_TOKEN "$(openssl rand -hex 32)"
poe IG_BRIDGE_PROVISIONING_SECRET "$(openssl rand -hex 32)"
poe IG_OPERADOR_SENHA "$(openssl rand -hex 24)"
poe IG_MCP_TOKEN "$(openssl rand -hex 32)"   # harness -> ferramentas do relogio
if ! tem IG_SP_PROXY_URL; then
  url="$(grep -E '^SP_PROXY_URL=' /opt/platform/secrets/rt-canais.env | cut -d= -f2-)"
  [ -n "$url" ] || { echo "SP_PROXY_URL ausente em rt-canais.env" >&2; exit 1; }
  printf 'IG_SP_PROXY_URL=%s\n' "$url" >> "$ENV"; echo "criado: IG_SP_PROXY_URL (copiado do rt-canais)"
fi
echo "prepare-host ok"
