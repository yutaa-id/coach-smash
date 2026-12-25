const C = "smash-v4";
self.addEventListener("install", e => { self.skipWaiting(); e.waitUntil(caches.open(C).then(c => c.addAll(["./", "index.html", "manifest.webmanifest"]))); });
self.addEventListener("activate", e => e.waitUntil(caches.keys().then(k => Promise.all(k.filter(x => x !== C).map(x => caches.delete(x))))));
self.addEventListener("fetch", e => {
  const u = new URL(e.request.url), lib = /jsdelivr|unpkg|storage\.googleapis/.test(u.host);
  if (e.request.method !== "GET" || e.request.destination === "video" || (!lib && u.origin !== location.origin)) return;
  const net = () => fetch(e.request).then(r => { if (r.ok) { const copy = r.clone(); caches.open(C).then(c => c.put(e.request, copy)); } return r; });
  // library: cache dulu; aplikasi: internet dulu agar pembaruan sampai
  e.respondWith(lib ? caches.match(e.request).then(h => h || net()) : net().catch(() => caches.match(e.request)));
});
