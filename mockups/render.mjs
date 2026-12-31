import fs from 'node:fs';
import path from 'node:path';
import { spawn } from 'node:child_process';
import { fileURLToPath, pathToFileURL } from 'node:url';

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const SCREENS_DIR = path.join(__dirname, 'screens');
const PNG_DIR = path.join(__dirname, 'png');
const ASSETS_DIR = path.join(__dirname, 'assets');
const INDEX_PATH = path.join(__dirname, 'index.html');
const CHROME_BIN = '/usr/bin/google-chrome';

const VIEWPORT = { width: 390, height: 844, deviceScaleFactor: 3, mobile: true };

fs.mkdirSync(PNG_DIR, { recursive: true });

const rawArgs = process.argv.slice(2);
const bundleOnly = rawArgs.includes('--bundle-only');
const filterArg = rawArgs.filter(a => a !== '--bundle-only');
const allScreenFiles = fs
  .readdirSync(SCREENS_DIR)
  .filter(f => f.endsWith('.html'))
  .sort();
const screenFiles = allScreenFiles.filter(
  f => filterArg.length === 0 || filterArg.some(a => f.includes(a))
);

if (!bundleOnly && screenFiles.length === 0) {
  console.error('No matching HTML screens found.');
  process.exit(1);
}

function safeJsonForScript(value) {
  return JSON.stringify(value).replace(/<\//g, '<\\/');
}

function escapeScriptBody(js) {
  return js.replace(/<\/script/gi, '<\\/script');
}

function extractPhoneFrameHtml(html) {
  const startMarker = '<div class="phone-frame">';
  const startIdx = html.indexOf(startMarker);
  if (startIdx === -1) return '';
  let depth = 0;
  let pos = startIdx;
  while (pos < html.length) {
    const nextOpen = html.indexOf('<div', pos);
    const nextClose = html.indexOf('</div>', pos);
    if (nextClose === -1) break;
    if (nextOpen !== -1 && nextOpen < nextClose) {
      depth++;
      pos = nextOpen + 4;
    } else {
      depth--;
      if (depth === 0) {
        return html.slice(startIdx, nextClose + 6);
      }
      pos = nextClose + 6;
    }
  }
  return '';
}

function buildSelfContainedBundle() {
  const themeCss = fs.readFileSync(path.join(ASSETS_DIR, 'profero-theme.css'), 'utf8');
  const shellJs = escapeScriptBody(fs.readFileSync(path.join(ASSETS_DIR, 'mockup-shell.js'), 'utf8'));

  const embeddedPngs = {};
  const embeddedFrames = {};

  for (const file of allScreenFiles) {
    const id = file.replace(/\.html$/, '');
    const htmlPath = path.join(SCREENS_DIR, file);
    let html = fs.readFileSync(htmlPath, 'utf8');

    // Inline CSS idempotently into individual screen HTML
    const cssBlock = `<style id="profero-theme">\n${themeCss}\n</style>`;
    if (/<style id="profero-theme">[\s\S]*?<\/style>/.test(html)) {
      html = html.replace(/<style id="profero-theme">[\s\S]*?<\/style>/, () => cssBlock);
    } else {
      html = html.replace(/<link rel="stylesheet" href="\.\.\/assets\/profero-theme\.css"\s*\/?>/, () => cssBlock);
    }

    // Inline JS idempotently into individual screen HTML
    const jsBlock = `<script id="mockup-shell">\n${shellJs}\n</script>`;
    if (/<script id="mockup-shell">[\s\S]*?<\/script>/.test(html)) {
      html = html.replace(/<script id="mockup-shell">[\s\S]*?<\/script>/, () => jsBlock);
    } else {
      html = html.replace(/<script src="\.\.\/assets\/mockup-shell\.js"><\/script>/, () => jsBlock);
    }

    fs.writeFileSync(htmlPath, html, 'utf8');
    embeddedFrames[id] = extractPhoneFrameHtml(html);

    const pngPath = path.join(PNG_DIR, `${id}.png`);
    if (fs.existsSync(pngPath)) {
      const b64 = fs.readFileSync(pngPath).toString('base64');
      embeddedPngs[id] = `data:image/png;base64,${b64}`;
    }
  }

  let indexHtml = fs.readFileSync(INDEX_PATH, 'utf8');
  const bundleBlock = `/* __INLINE_BUNDLE_START__ */
    const EMBEDDED_THEME_CSS = ${safeJsonForScript(themeCss)};
    const EMBEDDED_SHELL_JS = ${safeJsonForScript(shellJs)};
    const EMBEDDED_FRAMES = ${safeJsonForScript(embeddedFrames)};
    const EMBEDDED_PNGS = ${safeJsonForScript(embeddedPngs)};
    /* __INLINE_BUNDLE_END__ */`;

  if (/\/\* __INLINE_BUNDLE_START__ \*\/[\s\S]*?\/\* __INLINE_BUNDLE_END__ \*\//.test(indexHtml)) {
    indexHtml = indexHtml.replace(
      /\/\* __INLINE_BUNDLE_START__ \*\/[\s\S]*?\/\* __INLINE_BUNDLE_END__ \*\//,
      () => bundleBlock
    );
  } else {
    throw new Error('Could not find __INLINE_BUNDLE_START__/__INLINE_BUNDLE_END__ markers in index.html');
  }

  fs.writeFileSync(INDEX_PATH, indexHtml, 'utf8');
  const idxMb = (fs.statSync(INDEX_PATH).size / (1024 * 1024)).toFixed(2);
  console.log(`[BUNDLE] Inlined CSS/JS into ${allScreenFiles.length} screens and embedded ${Object.keys(embeddedPngs).length} PNGs into index.html (${idxMb} MB)`);
}

function readPngSize(filePath) {
  const buf = fs.readFileSync(filePath);
  if (buf.readUInt32BE(0) !== 0x89504e47) return null;
  return { width: buf.readUInt32BE(16), height: buf.readUInt32BE(20), bytes: buf.length };
}

function launchChrome() {
  const userDataDir = fs.mkdtempSync('/tmp/profero-chrome-');
  const args = [
    '--headless=new',
    '--disable-gpu',
    '--no-sandbox',
    '--disable-dev-shm-usage',
    '--disable-extensions',
    '--hide-scrollbars',
    '--remote-debugging-port=0',
    `--user-data-dir=${userDataDir}`,
    'about:blank'
  ];
  const proc = spawn(CHROME_BIN, args, { stdio: ['ignore', 'pipe', 'pipe'] });

  const wsUrlPromise = new Promise((resolve, reject) => {
    let stderr = '';
    const timer = setTimeout(() => reject(new Error('Timed out waiting for Chrome DevTools WS URL:\n' + stderr)), 15000);
    proc.stderr.on('data', chunk => {
      stderr += chunk.toString();
      const match = stderr.match(/DevTools listening on (ws:\/\/[^\s]+)/);
      if (match) {
        clearTimeout(timer);
        resolve(match[1]);
      }
    });
    proc.on('exit', code => {
      clearTimeout(timer);
      reject(new Error(`Chrome exited early (${code}):\n${stderr}`));
    });
  });

  return { proc, userDataDir, wsUrlPromise };
}

class CDPClient {
  constructor(ws) {
    this.ws = ws;
    this.nextId = 1;
    this.pending = new Map();
    this.listeners = new Map();
    ws.addEventListener('message', event => {
      const msg = JSON.parse(event.data);
      if (msg.id && this.pending.has(msg.id)) {
        const { resolve, reject } = this.pending.get(msg.id);
        this.pending.delete(msg.id);
        if (msg.error) reject(new Error(msg.error.message || JSON.stringify(msg.error)));
        else resolve(msg.result);
      } else if (msg.method && this.listeners.has(msg.method)) {
        for (const fn of [...this.listeners.get(msg.method)]) fn(msg.params);
      }
    });
  }
  send(method, params = {}, sessionId) {
    const id = this.nextId++;
    const payload = { id, method, params };
    if (sessionId) payload.sessionId = sessionId;
    return new Promise((resolve, reject) => {
      this.pending.set(id, { resolve, reject });
      this.ws.send(JSON.stringify(payload));
    });
  }
  once(method, predicate) {
    return new Promise(resolve => {
      const fn = params => {
        if (!predicate || predicate(params)) {
          const arr = this.listeners.get(method) || [];
          this.listeners.set(method, arr.filter(item => item !== fn));
          resolve(params);
        }
      };
      const arr = this.listeners.get(method) || [];
      arr.push(fn);
      this.listeners.set(method, arr);
    });
  }
}

async function waitForWsOpen(url) {
  const ws = new WebSocket(url);
  await new Promise((resolve, reject) => {
    ws.addEventListener('open', resolve, { once: true });
    ws.addEventListener('error', reject, { once: true });
  });
  return ws;
}

async function main() {
  if (bundleOnly) {
    buildSelfContainedBundle();
    return;
  }
  const { proc, userDataDir, wsUrlPromise } = launchChrome();
  let ws;
  try {
    const wsUrl = await wsUrlPromise;
    ws = await waitForWsOpen(wsUrl);
    const cdp = new CDPClient(ws);

    const { targetId } = await cdp.send('Target.createTarget', { url: 'about:blank' });
    const { sessionId } = await cdp.send('Target.attachToTarget', { targetId, flatten: true });

    await cdp.send('Page.enable', {}, sessionId);
    await cdp.send('Runtime.enable', {}, sessionId);
    await cdp.send('Emulation.setDeviceMetricsOverride', VIEWPORT, sessionId);

    for (const file of screenFiles) {
      const htmlPath = path.join(SCREENS_DIR, file);
      const outName = file.replace(/\.html$/, '.png');
      const outPath = path.join(PNG_DIR, outName);
      const url = `${pathToFileURL(htmlPath).href}?bare=1`;

      const loadDone = cdp.once('Page.loadEventFired');
      await cdp.send('Page.navigate', { url }, sessionId);
      await Promise.race([
        loadDone,
        new Promise(r => setTimeout(r, 8000))
      ]);

      // Wait for fonts & layout settle
      await cdp.send(
        'Runtime.evaluate',
        {
          expression: `(async () => {
            document.documentElement.classList.add('bare');
            try { await Promise.race([document.fonts.ready, new Promise(r => setTimeout(r, 2500))]); } catch {}
            await new Promise(r => requestAnimationFrame(() => requestAnimationFrame(r)));
            return true;
          })()`,
          awaitPromise: true
        },
        sessionId
      );

      const { data } = await cdp.send(
        'Page.captureScreenshot',
        {
          format: 'png',
          fromSurface: true,
          clip: { x: 0, y: 0, width: VIEWPORT.width, height: VIEWPORT.height, scale: 1 }
        },
        sessionId
      );

      fs.writeFileSync(outPath, Buffer.from(data, 'base64'));
      const size = readPngSize(outPath);
      const kb = (size.bytes / 1024).toFixed(1);
      const ok = size.width === 1170 && size.height === 2532 ? 'OK' : 'WARN';
      console.log(`[${ok}] ${outName}  ${size.width}x${size.height}  ${kb} KB`);
    }
  } finally {
    try { ws?.close(); } catch {}
    try { proc.kill('SIGKILL'); } catch {}
    try { fs.rmSync(userDataDir, { recursive: true, force: true }); } catch {}
  }
  buildSelfContainedBundle();
}

main().catch(err => {
  console.error(err);
  process.exit(1);
});
