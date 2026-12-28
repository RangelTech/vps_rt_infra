#!/usr/bin/env bash
# Renderiza templates/ -> configs finais (com segredos), 0600, fora do git. Nao inicia nem altera contêiner.
#   render-configs.sh                      # usa /opt/platform/secrets/ig-operador.env, grava em $IG_DATA/rendered
#   render-configs.sh --env F --out DIR    # modo seco (qualquer maquina)
set -euo pipefail
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
ENV_FILE=/opt/platform/secrets/ig-operador.env; OUT=""; DRY=0
while [ $# -gt 0 ]; do case "$1" in --env) ENV_FILE="$2"; DRY=1; shift 2;; --out) OUT="$2"; DRY=1; shift 2;; *) echo "arg: $1" >&2; exit 1;; esac; done
[ "$DRY" = 1 ] || { [ "$(hostname)" = "vmi3468840" ] || { echo "host inesperado" >&2; exit 2; }; }
set -a; . "$ENV_FILE"; set +a
IG_DATA="${IG_DATA:-/opt/platform/data/ig-operador}"; OUT="${OUT:-$IG_DATA/rendered}"
export IG_MATRIX_SERVER_NAME_RE="${IG_MATRIX_SERVER_NAME//./\\.}"
export IG_OPERADOR_MXID="@${IG_OPERADOR_LOCALPART}:${IG_MATRIX_SERVER_NAME}"
VARS='${IG_MATRIX_SERVER_NAME} ${IG_MATRIX_SERVER_NAME_RE} ${IG_MATRIX_REGISTRATION_TOKEN} ${IG_BRIDGE_AS_TOKEN} ${IG_BRIDGE_HS_TOKEN} ${IG_BRIDGE_PROVISIONING_SECRET} ${IG_OPERADOR_MXID} ${IG_SP_PROXY_URL}'
command -v envsubst >/dev/null || { echo "envsubst ausente (gettext-base)" >&2; exit 1; }
umask 077
mkdir -p "$OUT/appservices"
render() { envsubst "$VARS" < "$1" > "$2"; echo "ok  $2"; }
render "$HERE/templates/tuwunel.toml.tmpl" "$OUT/tuwunel.toml"
render "$HERE/templates/instagram.yaml.tmpl" "$OUT/appservices/instagram.yaml"
render "$HERE/templates/bridge.yaml.tmpl" "$OUT/bridge.yaml"
if grep -rn '\${IG_' "$OUT" >/dev/null 2>&1; then echo "ERRO: variavel nao resolvida" >&2; exit 3; fi
if [ "$DRY" = 0 ]; then
  chmod 0711 "$OUT"; chmod 0755 "$OUT/appservices"   # tuwunel precisa listar a pasta
  chown 1500:1500 "$OUT/tuwunel.toml"; chmod 0400 "$OUT/tuwunel.toml"
  chown 1337:1337 "$OUT/bridge.yaml"; chmod 0400 "$OUT/bridge.yaml"
  chmod 0644 "$OUT/appservices/instagram.yaml"   # lido pelo tuwunel e pela ponte; diretorio so o host alcanca
fi
echo "render concluido em $OUT"
