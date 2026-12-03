(() => {
  const node = document.querySelector('[data-firebase-push]');
  const status = (text) => { const item = document.querySelector('[data-push-status]'); if (item) item.textContent = text; };
  const button = (text, disabled = false) => { const item = document.querySelector('[data-enable-push]'); if (item) { item.textContent = text; item.disabled = disabled; } };
  if (!node) return;
  if (!('Notification' in window) || !('serviceWorker' in navigator)) {
    status('Browser notifications are not supported by this browser.');
    button('Browser notifications unavailable', true);
    return;
  }
  if (!window.isSecureContext) {
    status('Browser notifications require HTTPS. Open this site through HTTPS to enable them.');
    button('HTTPS required for notifications', true);
    return;
  }
  const config = { apiKey: node.dataset.apiKey, authDomain: node.dataset.authDomain, projectId: node.dataset.projectId, messagingSenderId: node.dataset.senderId, appId: node.dataset.appId };
  async function enable() {
    if (!node.dataset.vapidKey) { status('Notifications are being configured by the store.'); return; }
    if (Notification.permission === 'denied') { status('Notifications are blocked in this browser. Enable them in browser settings.'); return; }
    button('Enabling…', true);
    try {
      if (await Notification.requestPermission() !== 'granted') throw new Error('permission');
      const registration = await navigator.serviceWorker.register(node.dataset.serviceWorker);
      const app = firebase.apps.length ? firebase.app() : firebase.initializeApp(config);
      const token = await firebase.messaging(app).getToken({ vapidKey: node.dataset.vapidKey, serviceWorkerRegistration: registration });
      if (!token) throw new Error('token');
      const response = await fetch(node.dataset.endpoint, { method: 'POST', headers: { 'Content-Type': 'application/x-www-form-urlencoded' }, body: new URLSearchParams({ action: 'subscribe', token, csrf_token: node.dataset.csrf }) });
      const result = await response.json().catch(() => null);
      if (!response.ok || !result?.ok) throw new Error(result?.error || `save (${response.status})`);
      status('Browser notifications are enabled on this device.'); button('Notifications enabled', true);
      firebase.messaging(app).onMessage((payload) => registration.showNotification(payload.data?.title || 'Lensify notification', { body: payload.data?.body || '', icon: node.dataset.icon, data: { link: payload.data?.link || '/' } }));
    } catch (error) { console.error('Firebase notification setup failed', error); status(`Could not enable notifications${error.message ? `: ${error.message}` : '.'}`); button('Enable browser notifications'); }
  }
  document.querySelector('[data-enable-push]')?.addEventListener('click', enable);
  if (Notification.permission === 'granted') status('Browser notifications are allowed.');
})();
