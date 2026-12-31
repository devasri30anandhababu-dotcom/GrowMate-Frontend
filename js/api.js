/**
 * GrowMate API & Auth Helper
 * Communicates with the backend via Fetch API using session cookies + CSRF header.
 */
window.GrowMateAPI = (function () {
  function readCookie(name) {
    const parts = document.cookie.split(';').map(s => s.trim());
    for (const p of parts) {
      if (p.startsWith(name + '=')) return decodeURIComponent(p.slice(name.length + 1));
    }
    return '';
  }

  async function request(path, options = {}) {
    const method = (options.method || 'GET').toUpperCase();
    const headers = Object.assign({ 'X-Requested-With': 'XMLHttpRequest' }, options.headers || {});
    const isFormData = options.body instanceof FormData;
    if (!isFormData && options.body && !headers['Content-Type']) {
      headers['Content-Type'] = 'application/json';
    }
    if (!['GET', 'HEAD', 'OPTIONS'].includes(method)) {
      const xsrf = readCookie('XSRF-TOKEN');
      if (xsrf) headers['X-XSRF-TOKEN'] = xsrf;
    }

    const res = await fetch(path, {
      method,
      headers,
      credentials: 'same-origin',
      body: isFormData ? options.body : (options.body ? JSON.stringify(options.body) : undefined)
    });

    const contentType = res.headers.get('content-type') || '';
    const data = contentType.includes('application/json') ? await res.json() : await res.text();
    if (!res.ok) {
      const errMsg = (data && typeof data === 'object' && data.error) ? data.error : `Request failed (${res.status})`;
      const err = new Error(errMsg);
      err.status = res.status;
      err.data = data;
      throw err;
    }
    return data;
  }

  async function getSession() {
    try {
      return await request('/api/auth/me');
    } catch {
      return { authenticated: false };
    }
  }

  async function uploadImage(file) {
    const fd = new FormData();
    fd.append('file', file);
    return request('/api/uploads/image', { method: 'POST', body: fd });
  }

  return { request, getSession, uploadImage };
})();
