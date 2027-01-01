# Registros GERENCIADOS pelo Terraform (todos de valor unico). Gerado a partir da zona real em 17/10/2026.
# NAO gerenciados (e-mail, nunca tocar): MX, SPF (@ TXT), _dmarc, autoconfig, autodiscover, hostingermail-*._domainkey.
locals {
  records = {
    "*.evolution|A"    = { name = "*.evolution", type = "A", ttl = 300, value = var.vps_ip }
    "*.apps|A"         = { name = "*.apps", type = "A", ttl = 300, value = var.vps_ip }
    "@|A"              = { name = "@", type = "A", ttl = 300, value = var.vps_ip }
    "airflow|A"        = { name = "airflow", type = "A", ttl = 300, value = var.vps_ip }
    "bi|A"             = { name = "bi", type = "A", ttl = 300, value = var.vps_ip }
    "bridge|A"         = { name = "bridge", type = "A", ttl = 300, value = var.vps_ip }
    "chat|A"           = { name = "chat", type = "A", ttl = 300, value = var.vps_ip }
    "demo|A"           = { name = "demo", type = "A", ttl = 300, value = var.vps_ip }
    "ia|A"             = { name = "ia", type = "A", ttl = 300, value = var.vps_ip }
    "infisical|A"      = { name = "infisical", type = "A", ttl = 300, value = var.vps_ip }
    "metricas|A"       = { name = "metricas", type = "A", ttl = 300, value = var.vps_ip }
    "user|A"           = { name = "user", type = "A", ttl = 300, value = var.vps_ip }
    "turn|A"           = { name = "turn", type = "A", ttl = 300, value = var.vps_ip }
    "luar|A"           = { name = "luar", type = "A", ttl = 300, value = var.vps_ip }
    "brain|A"          = { name = "brain", type = "A", ttl = 300, value = var.vps_ip }
    "remoto|A"         = { name = "remoto", type = "A", ttl = 300, value = var.vps_ip }
    "cortai|A"         = { name = "cortai", type = "A", ttl = 300, value = var.vps_ip }
    "anima-ai|A"       = { name = "anima-ai", type = "A", ttl = 300, value = var.vps_ip }
    "atende-ai|A"      = { name = "atende-ai", type = "A", ttl = 300, value = var.vps_ip }
    "posta-ai|A"       = { name = "posta-ai", type = "A", ttl = 300, value = var.vps_ip }
    "viralizai.fael|A" = { name = "viralizai.fael", type = "A", ttl = 300, value = var.vps_ip } # so o Viralizai continua no dominio do Fael (spec 57 2.1)
    "viralizai|A"      = { name = "viralizai", type = "A", ttl = 300, value = var.vps_ip }
    "pitadorvip|A"     = { name = "pitadorvip", type = "A", ttl = 300, value = var.vps_ip } # rifa do Mustang do Fernando (spec 71); depois vai para pitadorvip.online
    "posta-insta|A"    = { name = "posta-insta", type = "A", ttl = 300, value = var.vps_ip }
    "posta-face|A"     = { name = "posta-face", type = "A", ttl = 300, value = var.vps_ip }
    "posta-tiktok|A"   = { name = "posta-tiktok", type = "A", ttl = 300, value = var.vps_ip }
    "posta-linkdn|A"   = { name = "posta-linkdn", type = "A", ttl = 300, value = var.vps_ip }
    "astral-ai|A"      = { name = "astral-ai", type = "A", ttl = 300, value = var.vps_ip }
    "shape-ai|A"       = { name = "shape-ai", type = "A", ttl = 300, value = var.vps_ip }
    "casa-ai|A"        = { name = "casa-ai", type = "A", ttl = 300, value = var.vps_ip }
    "autoai|A"         = { name = "autoai", type = "A", ttl = 300, value = var.vps_ip }  # AutoAI (spec 57 §7); auto. segue fora do Terraform e redireciona
    "volupia|A"        = { name = "volupia", type = "A", ttl = 300, value = var.vps_ip } # VolupIA (ex-Boate Azul, 25/11); azul. continua respondendo
    "astral|A"         = { name = "astral", type = "A", ttl = 300, value = var.vps_ip }  # endereço novo (16/11); o -ai continua respondendo
    "shape|A"          = { name = "shape", type = "A", ttl = 300, value = var.vps_ip }
    "cardio|A"         = { name = "cardio", type = "A", ttl = 300, value = var.vps_ip } # CardioCuida, Dra. Claudinelli (spec 98)
    "maternidade|A"    = { name = "maternidade", type = "A", ttl = 300, value = var.vps_ip } # Maternidade Plus (spec 125)
    "casa|A"           = { name = "casa", type = "A", ttl = 300, value = var.vps_ip }
    "atende-whats|A"   = { name = "atende-whats", type = "A", ttl = 300, value = var.vps_ip }
    "atende-insta|A"   = { name = "atende-insta", type = "A", ttl = 300, value = var.vps_ip }
    "atende-tiktok|A"  = { name = "atende-tiktok", type = "A", ttl = 300, value = var.vps_ip }
    "atende-face|A"    = { name = "atende-face", type = "A", ttl = 300, value = var.vps_ip }
    "foto-pro|A"       = { name = "foto-pro", type = "A", ttl = 300, value = var.vps_ip }   # Foto Pro IA (Atende AI vendedor, spec 103)
    "visao|A"          = { name = "visao", type = "A", ttl = 300, value = var.vps_ip }      # Visão ao vivo: câmeras públicas com IA (spec 118)
    "lab|A"            = { name = "lab", type = "A", ttl = 300, value = var.vps_ip }        # Lab: telas dos projetos para gravação (spec 122)
    "astral-zap|A"     = { name = "astral-zap", type = "A", ttl = 300, value = var.vps_ip } # Astral no Zap (spec 103)
    "video-zap|A"      = { name = "video-zap", type = "A", ttl = 300, value = var.vps_ip }  # Vídeo no Zap (spec 103)
    "rendai|A"         = { name = "rendai", type = "A", ttl = 300, value = var.vps_ip }
    "caixai|A"         = { name = "caixai", type = "A", ttl = 300, value = var.vps_ip } # Gesthor (ex-Caixai): chega aqui e a Traefik repassa para a VM propria (caixai-vm.yml, spec 84)
    "caixai-painel|A"  = { name = "caixai-painel", type = "A", ttl = 300, value = var.vps_ip } # painel dos socios do Gesthor: repassado para a VM propria (spec 84)
    "perfilai|A"       = { name = "perfilai", type = "A", ttl = 300, value = var.vps_ip }
    "insta-ai|A"       = { name = "insta-ai", type = "A", ttl = 300, value = var.vps_ip }
    "face-ai|A"        = { name = "face-ai", type = "A", ttl = 300, value = var.vps_ip }
    "tittok-ai|A"      = { name = "tittok-ai", type = "A", ttl = 300, value = var.vps_ip }
    "linkdn-ai|A"      = { name = "linkdn-ai", type = "A", ttl = 300, value = var.vps_ip }
    "gw|A"             = { name = "gw", type = "A", ttl = 300, value = var.vps_ip }
    "qwen|A"           = { name = "qwen", type = "A", ttl = 300, value = var.vps_ip }
    "painel|A"         = { name = "painel", type = "A", ttl = 300, value = var.vps_ip } # painel unico (spec 57 6.5)
    "conector|A"       = { name = "conector", type = "A", ttl = 300, value = var.vps_ip }
    "lucas|A"          = { name = "lucas", type = "A", ttl = 300, value = var.vps_ip }
    "avaliacoes|A"     = { name = "avaliacoes", type = "A", ttl = 300, value = var.vps_ip } # avaliacoes do Lucas/Rangel Tech (rangeltech-site, spec 111 §20)
    "avaliacoes-gesthor|A" = { name = "avaliacoes-gesthor", type = "A", ttl = 300, value = var.vps_ip } # avaliacoes do Gesthor (rangeltech-site)
    "minio-admin|A"    = { name = "minio-admin", type = "A", ttl = 300, value = var.vps_ip }
    "rag|A"            = { name = "rag", type = "A", ttl = 300, value = var.vps_ip }
    "storage|A"        = { name = "storage", type = "A", ttl = 300, value = var.vps_ip }
    "traefik|A"        = { name = "traefik", type = "A", ttl = 300, value = var.vps_ip }
    "uptime|A"         = { name = "uptime", type = "A", ttl = 300, value = var.vps_ip }
    "www|CNAME"        = { name = "www", type = "CNAME", ttl = 300, value = "rangeltech.net." }
    "chat|TXT"         = { name = "chat", type = "TXT", ttl = 300, value = "\"tiktok-developers-site-verification=9VCnh82QgEEOLPsmWXeQREModQPcfma0\"" }
    "fgistuufhib6|CNAME" = { name = "fgistuufhib6", type = "CNAME", ttl = 300, value = "gv-2qcn2q5e7gn3eh.dv.googlehosted.com." } # verificacao do dominio no Google Search Console (CNAME para nao tocar no TXT do e-mail)
    "911bb59c2699bb98003d8b97a0ffb39e.gesthor|CNAME" = { name = "911bb59c2699bb98003d8b97a0ffb39e.gesthor", type = "CNAME", ttl = 300, value = "verify.bing.com." } # verificacao do gesthor.rangeltech.net no Bing Webmaster
    "ia|TXT"           = { name = "ia", type = "TXT", ttl = 300, value = "\"tiktok-developers-site-verification=IctaIyx7EzE65hXP66TM9xFIrXR7oDl9\"" }
  }
}
