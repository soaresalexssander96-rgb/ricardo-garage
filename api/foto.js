// Entrega as fotos guardadas no Firestore como imagem, com cache da Vercel.
const PROJETO = 'escala5x2-2c575';
module.exports = async (req, res) => {
  const id = String((req.query && req.query.id) || '');
  if (!/^[\w-]{1,60}$/.test(id)) return res.status(400).end();
  try {
    const r = await fetch(`https://firestore.googleapis.com/v1/projects/${PROJETO}/databases/(default)/documents/fotos/${id}`);
    if (!r.ok) return res.status(r.status === 404 ? 404 : 502).end();
    const b = (await r.json()).fields?.b?.bytesValue;
    if (!b) return res.status(404).end();
    res.setHeader('Content-Type', 'image/jpeg');
    res.setHeader('X-Content-Type-Options', 'nosniff');
    res.setHeader('Cache-Control', 'public, max-age=31536000, s-maxage=31536000, immutable');
    res.status(200).send(Buffer.from(b, 'base64'));
  } catch { res.status(502).end(); }
};
