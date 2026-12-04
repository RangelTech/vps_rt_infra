# Caixaí saiu desta VPS (04/12/2026, spec 84)

O Caixaí roda na VM própria **caixai-prod** (85.208.159.123). Deploy, stacks, backup e topologia: repositório
**RangelTech/caixai_infra** (`gh workflow run deploy.yml -R RangelTech/caixai_infra -f service=caixai -f version=vX`).

Este compose fica só como histórico: o serviço saiu de `releases/sources.json`, então o deploy.yml daqui recusa `caixai`.
O contêiner antigo está parado. Durante a troca de DNS, `/opt/platform/data/traefik-dynamic/caixai-vm.yml` repassa
caixai.rangeltech.net para a VM (apagar depois que o DNS propagar).
