// LEETED™ NANO APP — Offline Service Worker (1.33.007.77*_testphase-001[ALPHA])
const CACHE_NAME = 'leeted-nano-v1.33.007.77-alpha001';
const ASSETS = ['./', './index.html', './terminal.html', './manifest.json'];

self.addEventListener('install', e => {
  e.waitUntil(caches.open(CACHE_NAME).then(c => c.addAll(ASSETS)).then(() => self.skipWaiting()));
});
self.addEventListener('activate', e => {
  e.waitUntil(self.clients.claim());
});
self.addEventListener('fetch', e => {
  e.respondWith(fetch(e.request).catch(() => caches.match(e.request)));
});
