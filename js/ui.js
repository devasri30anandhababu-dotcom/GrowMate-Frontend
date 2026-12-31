/**
 * GrowMate UI Utilities: Navigation, Footer, Safe Escaping, SVG Botanical Illustrations, Toast
 */
window.GrowMateUI = (function () {
  // Apply saved theme immediately on every page
  function getTheme() {
    try { return localStorage.getItem('gm-theme') || 'light'; } catch { return 'light'; }
  }
  function setTheme(theme) {
    const next = theme === 'dark' ? 'dark' : 'light';
    document.documentElement.setAttribute('data-theme', next);
    try { localStorage.setItem('gm-theme', next); } catch {}
    return next;
  }
  setTheme(getTheme());

  function enhancePasswordInputs(root = document) {
    const eyeOpen = '<svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><path d="M2 12s3-7 10-7 10 7 10 7-3 7-10 7-10-7-10-7Z"/><circle cx="12" cy="12" r="3"/></svg>';
    const eyeOff = '<svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><path d="M9.88 9.88a3 3 0 1 0 4.24 4.24"/><path d="M10.73 5.08A10.43 10.43 0 0 1 12 5c7 0 10 7 10 7a13.16 13.16 0 0 1-1.67 2.68"/><path d="M6.61 6.61A13.526 13.526 0 0 0 2 12s3 7 10 7a9.74 9.74 0 0 0 5.39-1.61"/><line x1="2" x2="22" y1="2" y2="22"/></svg>';
    root.querySelectorAll('input[type="password"]').forEach(input => {
      if (input.dataset.pwEnhanced) return;
      input.dataset.pwEnhanced = '1';
      const wrap = document.createElement('div');
      wrap.className = 'pw-wrap';
      input.parentNode.insertBefore(wrap, input);
      wrap.appendChild(input);
      const btn = document.createElement('button');
      btn.type = 'button';
      btn.className = 'pw-toggle';
      btn.setAttribute('aria-label', 'Show password');
      btn.innerHTML = eyeOpen;
      btn.addEventListener('click', () => {
        const show = input.type === 'password';
        input.type = show ? 'text' : 'password';
        btn.innerHTML = show ? eyeOff : eyeOpen;
        btn.setAttribute('aria-label', show ? 'Hide password' : 'Show password');
      });
      wrap.appendChild(btn);
    });
  }
  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', () => enhancePasswordInputs());
  } else {
    setTimeout(() => enhancePasswordInputs(), 0);
  }

  function esc(val) {
    if (val === null || val === undefined) return '';
    return String(val)
      .replace(/&/g, '&amp;')
      .replace(/</g, '&lt;')
      .replace(/>/g, '&gt;')
      .replace(/"/g, '&quot;')
      .replace(/'/g, '&#39;');
  }

  function safeUrl(url) {
    if (!url) return '#';
    const s = String(url).trim();
    if (s.startsWith('/') || s.startsWith('https://') || s.startsWith('http://')) return esc(s);
    return '#';
  }

  function leafSvg(size = 44) {
    return `<svg width="${size}" height="${size}" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.4" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
      <path d="M11 20A7 7 0 0 1 9.8 6.1C15.5 5 17 4.48 19 2c1 2 2 4.18 2 8 0 5.5-4.78 10-10 10Z"/>
      <path d="M2 21c0-3 1.85-5.36 5.08-6C9.5 14.52 12 13 13 12"/>
    </svg>`;
  }

  function categoryIcon(name) {
    const icons = {
      carrot: '<path d="M2.27 21.7s9.87-3.5 12.73-6.36a4.5 4.5 0 0 0-6.36-6.37C5.77 11.84 2.27 21.7 2.27 21.7Z"/><path d="M15 9l4-4"/><path d="M14 4c0 2.5 1 4 4 4"/><path d="M20 10c-2.5 0-4 1-4 4"/>',
      cherry: '<path d="M2 17a5 5 0 0 0 10 0c0-2.76-2.5-5-5-3-2.5-2-5 .24-5 3Z"/><path d="M12 17a5 5 0 0 0 10 0c0-2.76-2.5-5-5-3-2.5-2-5 .24-5 3Z"/><path d="M7 14c3.22-2.91 4.29-8.75 5-12 1.66 2.38 4.94 9 5 12"/>',
      flower: '<circle cx="12" cy="12" r="3"/><path d="M12 16.5A4.5 4.5 0 1 1 7.5 12 4.5 4.5 0 1 1 12 7.5a4.5 4.5 0 1 1 4.5 4.5 4.5 4.5 0 1 1-4.5 4.5"/>',
      leaf: '<path d="M11 20A7 7 0 0 1 9.8 6.1C15.5 5 17 4.48 19 2c1 2 2 4.18 2 8 0 5.5-4.78 10-10 10Z"/><path d="M2 21c0-3 1.85-5.36 5.08-6C9.5 14.52 12 13 13 12"/>',
      trees: '<path d="M10 10v.2A3 3 0 0 1 8.9 16H5a3 3 0 0 1-1-5.8V10a3 3 0 0 1 6 0Z"/><path d="M7 16v6"/><path d="M13 19v3"/><path d="M12 19h8.3a1 1 0 0 0 .7-1.7L18 14h.3a1 1 0 0 0 .7-1.7L16 9h.2a1 1 0 0 0 .8-1.7L13 3l-1.4 1.5"/>',
      'heart-pulse': '<path d="M19 14c1.49-1.46 3-3.21 3-5.5A5.5 5.5 0 0 0 16.5 3c-1.76 0-3 .5-4.5 2-1.5-1.5-2.74-2-4.5-2A5.5 5.5 0 0 0 2 8.5c0 2.3 1.5 4.05 3 5.5l7 7Z"/><path d="M3.22 12H9.5l.5-1 2 4.5 2-7 1.5 3.5h5.27"/>',
      sprout: '<path d="M7 20h10"/><path d="M10 20c5.5-2.5.8-6.4 3-10"/><path d="M9.5 9.4c1.1.8 1.8 2.2 2.3 3.7-2 .4-3.5.4-4.8-.3-1.2-.6-2.3-1.9-3-4.2 2.8-.5 4.4 0 5.5.8Z"/><path d="M14.1 6a7 7 0 0 0-1.1 4c1.9-.1 3.3-.6 4.3-1.4 1-1 1.6-2.3 1.7-4.6-2.7.1-4 1-4.9 2Z"/>',
      sun: '<circle cx="12" cy="12" r="4"/><path d="M12 2v2m0 16v2M4.93 4.93l1.41 1.41m11.32 11.32 1.41 1.41M2 12h2m16 0h2M6.34 17.66l-1.41 1.41M19.07 4.93l-1.41 1.41"/>'
    };
    const body = icons[name] || icons.leaf;
    return `<svg class="category-tile-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.6" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">${body}</svg>`;
  }

  function plantMedia(plant) {
    if (plant.imageUrl) {
      return `<img src="${safeUrl(plant.imageUrl)}" alt="${esc(plant.name)}" loading="lazy" referrerpolicy="no-referrer" onerror="this.onerror=null;this.src='/assets/images/indoor-sanctuary.jpg';" />`;
    }
    return `<div class="card-illustration">${leafSvg(42)}<span>${esc(plant.scientificName || plant.name)}</span></div>`;
  }

  function toast(message) {
    let el = document.getElementById('gm-toast');
    if (!el) {
      el = document.createElement('div');
      el.id = 'gm-toast';
      el.className = 'toast';
      el.setAttribute('role', 'status');
      document.body.appendChild(el);
    }
    el.textContent = message;
    el.classList.add('show');
    clearTimeout(el._t);
    el._t = setTimeout(() => el.classList.remove('show'), 3200);
  }

  function dashboardHrefFor(role) {
    if (role === 'ADMIN') return '/admin-dashboard.html';
    if (role === 'NURSERY_OWNER' || role === 'GARDENING_EXPERT') return '/partner-dashboard.html';
    return '/user-dashboard.html';
  }

  async function mountHeader(activePage) {
    const slot = document.getElementById('site-header');
    if (!slot) return null;

    const session = await window.GrowMateAPI.getSession();
    const user = session.authenticated ? session.user : null;
    const actionHref = user ? dashboardHrefFor(user.role) : '/login.html';
    const actionLabel = user ? (user.role === 'ADMIN' ? 'Admin Console' : 'Settings') : 'Sign In';

    const links = user ? [
      { id: 'plants', href: '/plants.html', label: 'Plants' },
      { id: 'nurseries', href: '/nurseries.html', label: 'Nurseries' },
      { id: 'books', href: '/books.html', label: 'Books' },
      { id: 'community', href: '/community.html', label: 'Community' },
      { id: 'garden', href: '/my-garden.html', label: 'My Garden' }
    ] : [];

    slot.innerHTML = `
      <header class="site-header">
        <div class="header-inner">
          <a href="/index.html" class="brand-wordmark">GrowMate</a>
          <nav class="nav-links" aria-label="Primary">
            ${links.map(l => `<a href="${l.href}" class="nav-link ${activePage === l.id ? 'active' : ''}">${l.label}</a>`).join('')}
          </nav>
          <div class="header-action">
            ${user
              ? `<a href="${actionHref}" class="btn btn-primary btn-sm desktop-only">${esc(actionLabel)}</a>
                 <button type="button" id="gm-header-logout" class="btn btn-secondary btn-sm desktop-only">Sign Out</button>`
              : `<a href="/login.html" class="btn btn-secondary btn-sm desktop-only">Sign In</a>
                 <a href="/register.html" class="btn btn-primary btn-sm desktop-only">Create Account</a>`}
            <button type="button" class="mobile-menu-btn" id="gm-mobile-toggle" aria-label="Toggle navigation menu" aria-expanded="false">
              <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round"><path d="M4 6h16M4 12h16M4 18h16"/></svg>
            </button>
          </div>
        </div>
        <nav class="mobile-drawer" id="gm-mobile-drawer" aria-label="Mobile Navigation">
          ${links.map(l => `<a href="${l.href}" class="nav-link ${activePage === l.id ? 'active' : ''}">${l.label}</a>`).join('')}
          ${user
            ? `<a href="${actionHref}" class="btn btn-primary btn-sm" style="align-self:flex-start;margin-top:6px;">${esc(actionLabel)}</a>
               <button type="button" id="gm-mobile-logout" class="btn btn-secondary btn-sm" style="align-self:flex-start;margin-top:6px;">Sign Out</button>`
            : `<a href="/login.html" class="btn btn-secondary btn-sm" style="align-self:flex-start;margin-top:6px;">Sign In</a>
               <a href="/register.html" class="btn btn-primary btn-sm" style="align-self:flex-start;margin-top:6px;">Create Account</a>`}
        </nav>
      </header>`;

    const bindLogout = (id) => {
      const el = document.getElementById(id);
      if (!el) return;
      el.addEventListener('click', async () => {
        try { await window.GrowMateAPI.request('/api/auth/logout', { method: 'POST' }); } catch {}
        window.location.href = '/index.html';
      });
    };
    bindLogout('gm-header-logout');
    bindLogout('gm-mobile-logout');

    const btn = document.getElementById('gm-mobile-toggle');
    const drawer = document.getElementById('gm-mobile-drawer');
    if (btn && drawer) {
      btn.addEventListener('click', () => {
        const open = drawer.classList.toggle('open');
        btn.setAttribute('aria-expanded', String(open));
      });
    }
    return user;
  }

  function mountFooter() {
    const slot = document.getElementById('site-footer');
    if (!slot) return;
    slot.innerHTML = `
      <footer class="site-footer">
        <div class="footer-grid">
          <div>
            <div class="footer-brand">GrowMate</div>
            <p style="font-size:0.9rem;max-width:36ch;margin:0;">Calm, grounded botanical guidance for beginners, home growers, verified experts, and neighborhood nurseries.</p>
          </div>
          <div class="footer-col">
            <h4>Explore</h4>
            <a href="/plants.html">Plant Explorer</a>
            <a href="/books.html">Gardening Books</a>
            <a href="/nurseries.html">Nursery Directory</a>
            <a href="/community.html">Community Journal</a>
          </div>
          <div class="footer-col">
            <h4>Grow</h4>
            <a href="/my-garden.html">My Garden</a>
            <a href="/user-dashboard.html">Gardener Dashboard</a>
            <a href="/partner-dashboard.html">Partner Portal</a>
            <a href="/admin-dashboard.html">Admin Console</a>
          </div>
          <div class="footer-col">
            <h4>Account</h4>
            <a href="/login.html">Sign In</a>
            <a href="/register.html">Create Account</a>
            <a href="/nurseries.html#suggest">Suggest a Nursery</a>
          </div>
        </div>
        <div class="footer-bottom">
          <span>GrowMate · Built with HTML5, CSS3, Vanilla JS, Java Spring Boot &amp; MySQL 8</span>
          <span>Demonstration nursery listings are clearly marked for testing purposes.</span>
        </div>
      </footer>`;
  }

  function formatDate(iso) {
    if (!iso) return '';
    try {
      return new Date(iso).toLocaleDateString(undefined, { month: 'short', day: 'numeric', year: 'numeric' });
    } catch {
      return String(iso).slice(0, 10);
    }
  }

  return { esc, safeUrl, leafSvg, categoryIcon, plantMedia, toast, mountHeader, mountFooter, formatDate, dashboardHrefFor, getTheme, setTheme, enhancePasswordInputs };
})();
