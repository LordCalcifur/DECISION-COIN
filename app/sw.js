// Offline support: caches the app shell and images so the coin works without a connection.
const CACHE = 'decision-coin-v14';
const SHELL = [
  './', 'index.html', 'manifest.webmanifest',
  'img/bg-gilded-felt.jpg', 'img/bg-oracle-sky.jpg', 'img/bg-crypt.jpg',
  'img/coin-gilded-blank.png', 'img/coin-gilded-yes.png', 'img/coin-pop-blank.png',
  'img/coin-oracle-blank.png', 'img/coin-oracle-sun.png', 'img/coin-oracle-moon.png',
  'img/coin-copper-blank.png', 'img/coin-crypt-blank.png', 'img/coin-jade-blank.png',
  'img/icon-180.png', 'img/icon-192.png', 'img/icon-512.png', 'img/icon-maskable-512.png'
];

self.addEventListener('install', e => {
  e.waitUntil(caches.open(CACHE).then(c => c.addAll(SHELL)).then(() => self.skipWaiting()));
});

self.addEventListener('activate', e => {
  e.waitUntil(
    caches.keys().then(keys => Promise.all(keys.filter(k => k !== CACHE).map(k => caches.delete(k))))
      .then(() => self.clients.claim())
  );
});

// Pages: network first (so updates show up), falling back to cache.
// Everything else (images, fonts): cache first, then network, caching what comes back.
self.addEventListener('fetch', e => {
  const req = e.request;
  if (req.method !== 'GET') return;
  if (req.mode === 'navigate') {
    e.respondWith(
      fetch(req).then(res => {
        const copy = res.clone();
        caches.open(CACHE).then(c => c.put('index.html', copy));
        return res;
      }).catch(() => caches.match('index.html'))
    );
    return;
  }
  e.respondWith(
    caches.match(req).then(hit => hit || fetch(req).then(res => {
      if (res.ok || res.type === 'opaque') {
        const copy = res.clone();
        caches.open(CACHE).then(c => c.put(req, copy));
      }
      return res;
    }))
  );
});
