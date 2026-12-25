/* Heures de fabrication : fonctionnement hors ligne.
   À CHAQUE MISE À JOUR des polices, du module Excel ou des icônes : changer V. */
const V='heures-auto-4b';
const SHELL=["./", "index.html", "manifest.webmanifest", "fonts/f0.woff2", "fonts/f1.woff2", "fonts/f2.woff2", "fonts/f3.woff2", "fonts/f4.woff2", "fonts/f5.woff2", "fonts/f6.woff2", "fonts/f7.woff2", "fonts/f8.woff2", "fonts/f9.woff2", "fonts/fonts.css", "vendor/exceljs.min.js", "icons/icon-32.png", "icons/icon-192.png", "icons/icon-512.png", "icons/icon-maskable-512.png", "icons/apple-touch-icon.png"];
self.addEventListener('install',e=>{e.waitUntil(caches.open(V).then(c=>c.addAll(SHELL)).then(()=>self.skipWaiting()))});
self.addEventListener('activate',e=>{e.waitUntil(caches.keys().then(ks=>Promise.all(ks.filter(k=>k!==V).map(k=>caches.delete(k)))).then(()=>self.clients.claim()))});
self.addEventListener('fetch',e=>{
  const r=e.request;if(r.method!=='GET')return;
  const u=new URL(r.url);if(u.origin!==location.origin)return;
  if(/\.mp4$/.test(u.pathname)||/version\.json$/.test(u.pathname))return;
  if(r.mode==='navigate'){
    const net=fetch(r).then(res=>{if(res.ok){const cp=res.clone();caches.open(V).then(c=>c.put('index.html',cp))}return res});
    e.respondWith(new Promise(ok=>{let done=false;
      const t=setTimeout(()=>caches.match('index.html').then(m=>{if(!done&&m){done=true;ok(m)}}),3000);
      net.then(res=>{clearTimeout(t);if(!done){done=true;ok(res)}}).catch(()=>{clearTimeout(t);caches.match('index.html').then(m=>{if(!done){done=true;ok(m||Response.error())}})})}));
    return}
  e.respondWith(caches.match(r).then(m=>m||fetch(r).then(res=>{if(res.ok){const cp=res.clone();caches.open(V).then(c=>c.put(r,cp))}return res})));
});
