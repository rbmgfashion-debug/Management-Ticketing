export default async function handler(req, res) {
  if (req.method !== 'POST') {
    return res.status(405).json({ sent: false, error: 'Method not allowed' });
  }

  try {
    const { provider, domain, token, groupId, message } = req.body || {};
    if (!token || !groupId || !message) {
      return res.status(400).json({ sent: false, error: 'Token, Group ID, atau pesan kosong' });
    }

    const prov = String(provider || 'WABLAS').toUpperCase();
    let url = '';
    let fetchOptions = {};

    if (prov === 'WABLAS') {
      const cleanDomain = String(domain || 'https://solo.wablas.com').trim().replace(/\/+$/, '');
      url = `${cleanDomain}/api/send-message`;
      fetchOptions = {
        method: 'POST',
        headers: {
          'Authorization': token,
          'Content-Type': 'application/json'
        },
        body: JSON.stringify({
          phone: groupId,
          message: message,
          isGroup: 'true'
        })
      };
    } else {
      url = 'https://api.fonnte.com/send';
      const params = new URLSearchParams();
      params.append('target', groupId);
      params.append('message', message);
      fetchOptions = {
        method: 'POST',
        headers: {
          'Authorization': token
        },
        body: params
      };
    }

    const response = await fetch(url, fetchOptions);
    const data = await response.json().catch(() => ({}));
    const isOk = Boolean(data.status === true || data.status === 'true' || response.ok);

    return res.status(200).json({ sent: isOk, provider: prov, detail: data });
  } catch (err) {
    return res.status(500).json({ sent: false, error: err.message });
  }
}
