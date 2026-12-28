#!/usr/bin/env bash
# Cria (uma vez) o usuario Matrix do operador no tuwunel e grava o access token em ig-operador.env.
# E esse usuario que entra na ponte (login do Instagram) e que o harness usa para ler/mandar DM. Idempotente.
set -euo pipefail
[ "$(hostname)" = "vmi3468840" ] || { echo "host inesperado" >&2; exit 2; }
ENV=/opt/platform/secrets/ig-operador.env
set -a; . "$ENV"; set +a
if grep -q '^IG_OPERADOR_TOKEN=' "$ENV"; then echo "operador ja existe"; exit 0; fi
req() { docker run --rm --network ig_operador_net curlimages/curl:8.11.1 -s -X POST "http://ig-matrix:8008$1" -H 'content-type: application/json' -d "$2"; }
# 1a etapa devolve a sessao UIA; 2a etapa conclui com o token de cadastro
S=$(req /_matrix/client/v3/register "{\"username\":\"$IG_OPERADOR_LOCALPART\",\"password\":\"$IG_OPERADOR_SENHA\"}" | python3 -c 'import sys,json;print(json.load(sys.stdin).get("session",""))')
R=$(req /_matrix/client/v3/register "{\"username\":\"$IG_OPERADOR_LOCALPART\",\"password\":\"$IG_OPERADOR_SENHA\",\"initial_device_display_name\":\"ig-operador\",\"auth\":{\"type\":\"m.login.registration_token\",\"token\":\"$IG_MATRIX_REGISTRATION_TOKEN\",\"session\":\"$S\"}}")
T=$(printf '%s' "$R" | python3 -c 'import sys,json;print(json.load(sys.stdin).get("access_token",""))')
if [ -z "$T" ]; then
  # ja cadastrado antes (token perdido): entra com a senha
  R=$(req /_matrix/client/v3/login "{\"type\":\"m.login.password\",\"identifier\":{\"type\":\"m.id.user\",\"user\":\"$IG_OPERADOR_LOCALPART\"},\"password\":\"$IG_OPERADOR_SENHA\",\"initial_device_display_name\":\"ig-operador\"}")
  T=$(printf '%s' "$R" | python3 -c 'import sys,json;print(json.load(sys.stdin).get("access_token",""))')
fi
[ -n "$T" ] || { echo "falhou: $(printf '%s' "$R" | head -c 200)" >&2; exit 1; }
printf 'IG_OPERADOR_TOKEN=%s\n' "$T" >> "$ENV"; echo "operador @$IG_OPERADOR_LOCALPART:$IG_MATRIX_SERVER_NAME criado; token gravado"
