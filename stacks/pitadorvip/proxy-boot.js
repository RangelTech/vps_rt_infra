// Evolution (contêiner inteiro) pelo proxy SP, por túnel CONNECT. Carregado por NODE_OPTIONS=--require (compose.yml).
// Por quê: a Evolution busca a versão do WhatsApp Web (web.whatsapp.com/sw.js) com axios SEM agente. Com a saída direta
// cortada pelo firewall RT-PROXY-SP, a chamada pendurava e caía na versão embutida do Baileys (2.3000.1027934701, velha
// demais): o WhatsApp não mandava QR. O proxy por variável do axios faz GET https:// "solto" e o Squid responde 502;
// por isso o agente CONNECT aqui (medido em 29/11/2026, versão atual 2.3000.1056533762).
const url = process.env.HTTPS_PROXY || process.env.HTTP_PROXY;
if (url) {
  const { HttpsProxyAgent } = require('/evolution/node_modules/https-proxy-agent');
  const agente = new HttpsProxyAgent(url);
  require('https').globalAgent = agente;
  try {
    const ax = require('/evolution/node_modules/axios');
    const a = ax.default || ax;
    a.defaults.httpsAgent = agente;
    a.defaults.proxy = false;
  } catch (e) { /* sem axios: segue */ }
  try {
    const u = require('/evolution/node_modules/undici');
    u.setGlobalDispatcher(new u.EnvHttpProxyAgent());
  } catch (e) { /* sem undici: segue */ }
}
