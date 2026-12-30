// Link próprio de cada veículo: entrega foto e nome para o WhatsApp e leva a pessoa para a ficha no site.
const BASE = require('./_base.json');
const DOCS = 'https://firestore.googleapis.com/v1/projects/escala5x2-2c575/databases/(default)/documents/veiculos/';
const esc = s => String(s == null ? '' : s).replace(/[&<>"']/g, c => '&#' + c.charCodeAt(0) + ';');
async function acha(id){
  const r = await fetch(DOCS + id);
  if (r.ok) return JSON.parse((await r.json()).fields.dados.stringValue);
  // banco ainda sem nenhuma gravação: valem os veículos iniciais
  if (r.status === 404 && (await fetch(DOCS + '_inicio')).status === 404) return BASE.find(v => v.id === id) || null;
  return null;
}
module.exports = async (req, res) => {
  const id = String((req.query && req.query.id) || '');
  if (!/^[\w-]{1,60}$/.test(id) || id === '_inicio'){ res.statusCode = 302; res.setHeader('Location', '/#estoque'); return res.end(); }
  const host = /^[\w.-]+$/.test(req.headers.host || '') ? req.headers.host : 'ricardogarage.vercel.app', site = 'https://' + host;
  let v = null; try { v = await acha(id); } catch {}
  const nome = v ? [v.marca, v.modelo, v.ano].filter(Boolean).join(' ') : 'Ricardo Garage';
  const n = x => Number(x).toLocaleString('pt-BR');
  const desc = !v ? 'Carros e motos de particular pra particular em Clevelândia, PR.' : v.status === 'vendido' ? 'Já foi vendido. Veja o que está no pátio da Ricardo Garage.'
    : [v.preco ? 'R$ ' + n(v.preco) : 'Consulte o valor', v.km ? n(v.km) + ' km' : '', v.cambio, v.combustivel, v.cor].filter(Boolean).join(', ') + '. Ricardo Garage, Clevelândia, PR.';
  const f = String((v && v.fotos && v.fotos[0]) || ''), foto = /^(img\/[\w.-]+|\/api\/foto\?id=[\w-]+)$/.test(f) ? site + '/' + f.replace(/^\//, '') : site + '/img/compartilhar.jpg';
  const alvo = '/#carro-' + id;
  res.statusCode = 200;
  res.setHeader('Content-Type', 'text/html; charset=utf-8');
  res.setHeader('Cache-Control', 'public, max-age=0, s-maxage=60');
  res.end(`<!DOCTYPE html><html lang="pt-BR"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>${esc(nome)}${v ? ' | Ricardo Garage' : ''}</title>
<meta name="description" content="${esc(desc)}"><meta property="og:type" content="website"><meta property="og:locale" content="pt_BR"><meta property="og:site_name" content="Ricardo Garage">
<meta property="og:title" content="${esc(nome)}"><meta property="og:description" content="${esc(desc)}"><meta property="og:url" content="${esc(site)}/carro/${id}"><meta property="og:image" content="${esc(foto)}"><meta name="twitter:card" content="summary_large_image">
<link rel="icon" href="/favicon.ico"><style>body{margin:0;min-height:100vh;display:grid;place-items:center;background:#1c1210;color:#fff;font:17px sans-serif}a{color:#fff}</style>
<script>location.replace('${alvo}')</script><noscript><meta http-equiv="refresh" content="0;url=${alvo}"></noscript></head><body><a href="${alvo}">Abrir ${esc(nome)}</a></body></html>`);
};
