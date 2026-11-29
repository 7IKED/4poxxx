// =============================================================================
// LEETED™ R14 PRO — LOKALER TABLET-TERMINAL LAN-SERVER (Port 1337)
// Startet die Terminal-Ansicht unter http://192.168.2.69:1337 fuer dein Tablet!
// =============================================================================
const http = require('http');
const fs = require('fs');
const path = require('path');

const PORT = 1337;
const htmlPath = path.join(__dirname, 'terminal.html');

const server = http.createServer((req, res) => {
  res.writeHead(200, {
    'Content-Type': 'text/html; charset=utf-8',
    'Cache-Control': 'no-cache'
  });
  fs.createReadStream(htmlPath).pipe(res);
});

server.listen(PORT, '0.0.0.0', () => {
  console.log('LEETED R14 PRO Tablet Terminal running on http://0.0.0.0:' + PORT);
});
