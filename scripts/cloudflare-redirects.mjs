// Runs after the build. Adds a permanent redirect from every page address
// without its last slash (/about) to the real one (/about/), the same as
// Netlify did. Without this Cloudflare sends a temporary redirect instead,
// which search engines treat differently.
import { readdirSync, readFileSync, writeFileSync } from 'node:fs';

const pages = readdirSync('dist', { recursive: true })
    .map((f) => String(f).replaceAll('\\', '/'))
    .filter((f) => f.endsWith('/index.html'))
    .map((f) => '/' + f.slice(0, -'/index.html'.length))
    .sort();
const rules = pages.flatMap((p) => [`${p} ${p}/ 301`, `${p}.html ${p}/ 301`]);
const own = readFileSync('public/_redirects', 'utf8').trimEnd();
// One-address rules must come before the wildcard ones.
writeFileSync('dist/_redirects', `${rules.join('\n')}\n\n${own}\n`);
console.log(`${rules.length} page redirects added`);
