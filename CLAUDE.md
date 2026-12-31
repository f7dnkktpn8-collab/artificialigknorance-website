# artificialigknorance.com | website

Marketing site for Mike's iOS apps under the **Artificial Igknorance**
brand. Mike's role here is **website manager**: engagement, SEO, copy.
Live at https://artificialigknorance.com.

## Stack

- **Astro** + Tailwind (via `src/styles/globals.css`), Inter Variable font
- Deployed to **Netlify** on push to `main`
  (repo: `github.com/f7dnkktpn8-collab/artificialigknorance-website (renamed 2026-11-14, was astro-platform-starter)`)
- **Domain `artificialigknorance.com`:** registered at **GoDaddy**, but
  DNS is delegated to **Netlify** (NS1 nameservers `DNS{1-4}.P06.NSONE.NET`).
  So the domain bill is at GoDaddy; the DNS records that point the site
  live in the Netlify dashboard.
- Single layout: `src/layouts/Layout.astro`. Props: `title`,
  `description`, `ogImage`, `twitterCard`, `smartAppId`, `datePublished`,
  `mainEntityId`. Emits OG/Twitter cards, canonical URL, iOS Smart App
  Banner, JSON-LD `@graph` (Organization + WebSite + WebPage + every
  MobileApplication; the Escalator page adds the Field Guide VideoObject).
  There is deliberately no Person entry (no author name on the site).
- Pages: `index.astro`, `escalator-field-command.astro`,
  `healthtrail-medical.astro`, `oh-good-a-quiz.astro`,
  `snapledger.astro`, `gold-watcher.astro`, `silver-watcher.astro`,
  `copper-watcher.astro`, `lithium-watcher.astro`, `ridgepacker.astro`,
  `elevator-code-answers.astro` (SEO landing page targeting A17.1/A17.2/
  A17.3/B44 search terms, funnels to Escalator Field Command),
  `family-lists/index.astro`, `junkyard-titans.astro`, `knock.astro`, `about.astro`,
  `privacy.astro`, `terms.astro`, and `family-lists/delete-account.astro`
  (account-deletion page for the Family Lists app). The Astro starter demo pages (`blobs/`,
  `edge/`, `image-cdn/`, `revalidation/`, `api/`) are inherited and
  `Disallow`-ed in robots.txt.
- **Look: "Daylight"** (light, Apple-style, redesigned Oct 2026 from the old
  dark-blue `#355c7d` glass look). Tokens live in the `@theme` block of
  `src/styles/globals.css`: page `bg-paper` `#fbfbfd`, text `text-ink`
  `#1d1d1f` / `text-body` / `text-muted`, hairlines `border-line`, accent
  teal `text-accent` `#0a7c96` (hover `accent-deep`), dark bands
  `navy` `#0b1f33`. Homepage styles are in `src/styles/home.css`, every
  rule scoped under `.home` so nothing leaks to other pages. Inner pages
  keep their original markup and Tailwind classes, re-skinned to the light
  tokens (white cards with `border-line`, per-app colors darkened to
  `-700`, gradient headings replaced by `text-ink`). `Layout.astro` takes
  `contained={false}` for full-bleed pages (only the homepage).
  Always use the **WHITE** Apple App Store badge at
  `public/images/appstore-badge.svg`, never the plain black one (the
  "white" badge is black with a white outline, so it reads fine on light
  and dark backgrounds).
- **Brand mark:** `public/images/hero-ai-handshake-transparent.png/.webp`
  (human + AI hand shaking, transparent background, cropped from a source
  image Mike generated and dropped on his Desktop). Used as: the small logo
  beside the "Artificial Igknorance" wordmark in the header and footer, the
  logo on the About page and the homepage maker card, the Organization
  JSON-LD `logo` in `Layout.astro`, and the source for
  `apple-touch-icon.png` / `favicon-32x32.png` / `favicon.ico` (a tighter,
  text-free crop of the same art, composited opaque since favicons don't
  need transparency). The old `robot-mascot-transparent.png` file is still
  in `public/images` but no longer referenced anywhere. The logo stays
  SMALL everywhere: the homepage hero is a headline plus a row of real app
  screenshots in phone frames (its LCP preload is the main phone
  screenshot). Don't make the logo a big hero image without checking with
  Mike first, he explicitly downsized it twice.

## App IDs

| App | Store ID | Country | Color theme | Status |
| --- | --- | --- | --- | --- |
| Escalator Field Command | 6756789866 | us | blue/cyan | **SEO priority, first in homepage list** |
| HealthTrail Medical | 6758072258 | us | emerald/teal | shipping |
| SnapLedger ø | 6759497982 | **ca** | green | shipping |
| Copper Watcher (Cu) | 6757655923 | us | amber | shipping |
| Gold Watcher (Au) | 6758283387 | us | yellow | shipping |
| Silver Watcher (Ag) | 6760270695 | us | slate | shipping |
| Lithium Watcher (Li) | 6761344726 | us | teal | shipping |
| RidgePacker | 6766699306 | us | sky | shipping |
| Family Lists | 6813696329 | us | teal | shipping (also Google Play) |
| Junkyard Titans | 6826464717 | us | amber | shipping (also Google Play) |
| Knock - Code Keeper | 6841531644 | us | amber | live 2026-12-02 (iPhone + Apple Watch, free) |
| Oh Good, A Quiz | 6837857538 | us | hard-hat yellow/navy | live 2026-12-07 (iPhone + iPad; Android live 2026-12-14; free for good, every question, no subscription) |

**Not on the site on purpose:** Clock-In Everyday (6791800212; Mike, 2026-12-07:
"remove clock-in"; still on the App Store, so `privacy.astro` keeps covering its AI
coach, and `/clock-in-everyday/` redirects home) and Elevator Field Command
(6758823711; unfinished and password-gated per its own store text, Mike was told
and did not ask for it). Don't re-add either without him asking.

Currently 12 apps. The count appears on the `/about/` page ("Twelve apps, all
live on the App Store, across ten areas" and "All twelve apps are free to
download. Eleven of them need no account"). Update it whenever the catalog
changes. The homepage has no number boxes (Mike, 2026-12-07: "Remove all this";
don't bring them back). Only Family Lists needs an account, so never write "no
accounts" for the whole brand.

Homepage layout (Daylight): hero, then a dark featured band for
Escalator Field Command (always first, SEO priority) with Oh Good, A Quiz as a
slim `.companion` strip under it (kept small so it doesn't push the others
down), then "For everyday life" as a 2x3 grid: Family Lists, Junkyard Titans,
HealthTrail Medical, RidgePacker, SnapLedger, Knock (Mike, 2026-12-07: Family
Lists and Junkyard Titans go up top, "they are more polished"), then "The
Watchers" (Gold, Silver, Copper, Lithium as a row of four). The header menu,
footer and About list follow the same order. The tiles are driven by the
`everyday` and `watchers` arrays at the top of `index.astro`: adding an app
means adding an entry there (plus its screenshots in `public/images/home/`).
Old anchors still exist: `#apps`, `#industry`, `#health`, `#financial`,
`#faq`, `#contact`, and one id per app.

## Conventions (don't drift from these)

- **No em dashes anywhere on the site, ever** (Mike, 2026-10-05: "no more
  em dashes ever", "an ugly AI giveaway"). Use a comma, colon, period,
  parentheses, or " | " in titles. This is enforced: `scripts/check-no-em-dashes.mjs`
  runs on every build (wired in through `astro.config.mjs`) and fails the
  build, so nothing with an em dash can deploy. It also catches `&mdash;`
  and `\u2014`. The weekly App Store sync must rewrite App Store wording
  that contains one. Run by hand: `node scripts/check-no-em-dashes.mjs`.
- **No author name and no "one person" framing on the public site** (Mike,
  2026-10-05: "it does more harm than good", "keep my name off the site
  too"). Don't write "one person", "solo", "indie", "independent
  developer", "no growth team/investors", or his name, in page copy,
  titles, meta descriptions or JSON-LD. Use "Artificial Igknorance" as the
  maker everywhere. The only place his name survives is inside the App
  Store developer-page link addresses (`.../developer/mike-dangerfield/...`),
  which can't be changed.
- **Demo videos must be real screen recordings of the app.** The old
  "10-second demo" was an AI-made promo clip (Sora watermark, an actress at
  an escalator) and Mike pulled it on 2026-10-05. The homepage button now
  plays the real Field Guide recording
  (`public/videos/escalator-field-guide-demo.mp4`). If Mike supplies a real
  Escalator Field Command walkthrough, swap it in there.
- **App Store buttons use Apple's official badge SVG**, never styled
  gradient buttons.
- **Homepage app tiles** show the official App Store badge (`h-10`), the
  Google Play badge too when the app is on Google Play (set `play` on its
  entry in `index.astro`), plus a "Details" link. Screenshots on the homepage
  come from `public/images/home/` via `components/Shot.astro` (WebP first,
  JPG fallback, real width/height).
- **Header and footer** (`Header.astro`, `Footer.astro`) are shared by every
  page. The header has an "Apps" dropdown listing all twelve apps (hover or
  keyboard focus) and a hamburger `<details>` panel on mobile, no JS.
  Every page stays reachable from every page.
- **All FAQ accordions use the unified pattern**: `<details
  class="p-5 transition-all bg-white border border-line rounded-2xl group
  hover:shadow-md">` with `<summary class="flex items-center
  justify-between gap-4 cursor-pointer list-none font-semibold text-lg">`,
  the question span first, and a gray circle chevron at the right:
  `class="flex-shrink-0 w-8 h-8 p-1.5 transition-transform duration-300
  rounded-full bg-[#efeff2] text-muted group-open:rotate-180"`.
  Never blue chevrons.
- **JSON-LD MobileApplication entries** live in `Layout.astro`
  `@graph`, one per app, each with its own `screenshot` array.
- **Subscription pricing + free-trial copy lives in `src/data/pricing.ts`**:
  one source of truth. Each app page imports `PRICING` and `trialSentence()`
  and interpolates the values into its FAQ. To change a price or trial
  length, edit ONLY this file. Do not put price strings inline in any
  `*.astro` page. Build at the end to verify the rendered HTML.
- **VideoObject `uploadDate` must include time AND timezone.** Google
  Search Console flagged a date-only value (`"2026-04-29"`) as a
  non-critical structured-data issue. Always use full ISO 8601 with
  offset: `"2026-04-29T00:00:00+00:00"` (or `...Z` for UTC). Applies
  to every `VideoObject` added to any page: currently the Field Guide
  demo on `escalator-field-command.astro`, plus any future demo videos for HealthTrail,
  SnapLedger, the metals apps, etc.
- **Privacy claims must match what the apps really do** (checked 2026-10-12
  against the apps' relay servers). HealthTrail Medical and SnapLedger send a
  photo or file you choose to scan to a Cloudflare Worker, which passes it to
  OpenAI (the Worker stores nothing). The Clock-In Everyday coach sends context
  to Anthropic (the app is off the site but still covered by the privacy policy).
  Knock keeps an encrypted backup of codes and places in the user's own iCloud
  Keychain (on by default since 1.0.7), so never write that its codes never leave
  the device. Since 1.1.5 (Mike, 2026-12-09) Knock also sends us one anonymous count a day
  (random install id, version, how many codes/buildings/people are saved; no content, no IP), so
  never write that Knock collects nothing or has no analytics (source: `~/Dev/Knock/usage-worker`). Knock and Oh Good, A Quiz each send our own Cloudflare Worker an anonymous
  once-a-day count (random ID, version, totals; no IP kept; deleted after two years;
  checked against `usage-worker/` in the quiz repo 2026-12-09) and the quiz also
  downloads questions from counterweightdispatch.com and checks for updates.
  Never write "collects nothing" for either (revisit when payments go in). The
  quiz also has an optional newsletter box (email goes to
  counterweightdispatch.com, confirmed by email, sent with Resend, list kept in
  Ghost; checked against the Counterweight `site/worker.js` 2026-12-14), so
  never write that the quiz has no sign-up or sends nothing you type. The quiz is
  also on Google Play (live 2026-12-14, `com.artificialigknorance.apprenticeprep`):
  link it wherever the App Store link is. Quiz pricing (Mike, 2026-12-30): the quiz is
  free for good, every question, with no subscription and no plan to charge. The site
  says plain "Free". Never write "free right now", "first 10 questions free", a
  free-until date, "Pro", or any price for it.
  **Never name CEIEP or NEIEP on this site's quiz pages, pictures or search data**
  (Mike, 2026-12-08: their lawyer asked; see the quiz and Counterweight notes).
  Say "the national Canadian elevator curriculum" and "the union's eight
  semesters". HealthTrail also sends a hashed device ID, app ID and trial
  start date to a database to stop repeat free trials. So never write
  "100% on-device", "never leaves your phone" or "nothing leaves the device"
  for those apps. Say records are stored on the device, and name the scan.
  Family Lists needs an account (Sign in with Apple or an emailed code) and
  keeps accounts and shared lists on a Supabase server, with crash reports to
  Sentry. Junkyard Titans has no account but keeps a random game ID, a game-made
  name and progress on our Cloudflare server, plus an optional Leaders board
  with approximate location. Both have their own sections in `privacy.astro`
  (Sections 5 and 6): keep them in step with the apps.
  Audit 2026-12-30 (checked against the apps' code and servers): Sentry crash
  reports go out from Junkyard Titans, Family Lists, Escalator, HealthTrail,
  SnapLedger and RidgePacker, so none of those may claim "no telemetry" or "nothing
  leaves the phone". Escalator sends anonymous usage counts and survey answers, and
  a Field Guide question goes to Anthropic's Claude (logged with a random ID, deleted
  after one year; the usage counts and survey answers after two); its records stay on the phone otherwise. The four Watcher apps
  send price-alert targets (target price, currency, Apple notification address) to
  our Cloudflare server. RidgePacker's optional AI scan sends the photo to OpenAI.
  Family Lists also holds chores, bin-day address (sent to ReCollect), birthdays
  and receipt photos. Before changing any privacy claim, read the app's relay code
  (`~/Dev/ArtificialIgknorance/<app>/ai-worker` or `cloudflare-worker`). Also,
  OpenAI's own words: API data is not used for training, and may be kept up to
  30 days for abuse checks. Recheck https://developers.openai.com/api/docs/guides/your-data
  now and then.
- **Android.** Four apps have a Google Play listing: Escalator Field Command
  (`com.vibecode.escalatorfieldcommand`), Family Lists
  (`com.artificialigknorance.familylists`), Junkyard Titans
  (`com.artificialigknorance.junkyardtitans`, live 2026-11, checked 2026-11-14) and
  Oh Good, A Quiz (`com.artificialigknorance.apprenticeprep`, live 2026-12-14).
  Everywhere their App Store badge appears (app page, homepage, and for
  Escalator the Elevator Code Answers and About pages) the Google Play badge
  (`public/images/google-play-badge.png`) sits beside it, and their JSON-LD
  lists both platforms. Every other app is iOS-only, so their "iOS native"
  tags stay true. Don't claim a free trial on Android until the ledger agrees.
  If Mike confirms another app on Google Play, add its badge the same way.
- **Every screen size and text size must work** (Mike, 2026-10-05: a link
  spilled out of its card with big text on an iPhone). Rules: font sizes in
  `rem`, never `px`; grids use `minmax(0, 1fr)`; flex and grid children that
  hold text get `min-width: 0`; rows that can run out of room use
  `flex-wrap`; no fixed heights on anything holding text (the header uses
  `min-height`); long words and addresses wrap (`overflow-wrap`). The app page
  hero rows wrap the icon above the title when there is no room beside it.
  Before shipping layout work, check phone widths (320, 360, 390), a tablet
  (768) and a laptop with the text scaled to 1.5x and 2x. Build, serve `dist`,
  and run a check that looks for anything sticking out of its card or off the
  page. Don't test through the dev server, it falls over under rapid loads.
- **No star-rating widgets** while apps have 0 ratings (would hurt
  conversions).
- **SEO is Escalator-led.** Don't dilute the focus by adding parallel
  category landing pages unless explicitly approved. Escalator is the
  featured band at the top of the homepage app list.
  `elevator-code-answers.astro` is the one standing exception: Mike
  explicitly approved it (it came out of an ad-ops session) as a
  free/organic counterpart to a paid Google Ads test on the same
  keywords. Its FAQ content was supplied directly by Mike (real code
  citations like buggy switch, safety zone clearance, comb impact
  force). Don't invent or edit those answers without him.

## App Store screenshots (works, keep this recipe)

Best source (checked 2026-11-18): Apple's lookup service,
`https://itunes.apple.com/lookup?id=<id>&country=<cc>`. Its `screenshotUrls`
are the iPhone pictures in display order (`ipadScreenshotUrls` are separate),
and `artworkUrl512` is the icon. Swap the trailing size in each URL for
`/1290x0w.png` to get the full-size file (1290x2803). To find which pictures
changed, shrink the new and old ones to a tiny grey image and compare: an
unchanged picture differs by under 1, a changed one by 10 or more.

(The older page-scraping route also works: fetch
`apps.apple.com/<country>/app/<slug>/id<id>` and pull the `mzstatic.com`
`PurpleSource` URLs, but that mixes iPhone and iPad sets in no useful order.)

Most apps' App Store pictures are now captioned posters (headline above a
phone). The app pages show them as they are, one per figure, with a short
caption underneath. Family Lists and Junkyard Titans each have a collage
"cover" poster as picture 1 that the site leaves out (it repeats the page
header and leaves one picture alone in the last grid row). Keep each page's
count at a multiple of the grid's columns: 3 columns for most, 4 for
Escalator Field Command. Never put a store picture on the site that shows
debug text or a typo.

## Image pipeline

- Screenshots: stored as JPG + WebP variants in
  `public/images/screenshots/<app-slug>/`. Wrap `<img>` in `<picture>`
  with WebP source first, JPG fallback. Use `cwebp -q 80` to generate.
- App icons: `public/images/<app-slug>-icon.webp`. Source from App
  Store artwork or marketing assets, convert with `cwebp -q 85`.

## Build / deploy

- `npm run dev` (port 4321) or via `.claude/launch.json` for the
  preview MCP.
- `npm run build` → `dist/` (full SSR build with sitemap).
- Deploy: `git push origin main` → Netlify auto-builds.
- **Never push without explicit "ship it" from Mike**, EXCEPT the
  automated weekly App Store sync below, which has its own standing
  authorization to push straight to `main`.
- **Never leave unfinished work in this main folder.** The weekly sync
  runs `git add -A` and pushes to `main`, so anything uncommitted here
  would go live by accident. Do big or risky work in a separate git
  worktree (`git worktree add ../artificialigknorance-website-<name> -b
  <branch> main`) and merge only on "ship it".
- **Weekly App Store description sync (automated).** `scripts/appstore/check.mjs`
  compares each app's live App Store description against a saved
  snapshot (`scripts/appstore/descriptions.json`) and reports what
  changed. A scheduled task (`weekly-appstore-website-sync`, Mondays)
  runs it, updates the matching page, refreshes the snapshot, and,
  per Mike's standing authorization (2026-08-31-ish), **pushes
  straight to `main` for plain, literal, low-risk syncs** (a feature
  line changed, a trial length changed). It only holds back for review
  on a separate branch when a change looks ambiguous or structural
  (new pricing tier, renamed app, anything beyond feature/trial copy).
  Trial-length changes route through `src/data/pricing.ts`, never
  hardcoded into a page. If you see a commit titled "Sync website to
  App Store description changes" in `git log` that you don't recognize
  authoring, that's this job, not a mistake.

- **App Store pictures check (`scripts/appstore/check-images.mjs`).** Asks
  Apple for every app's current iPhone pictures and icon and compares them
  with `scripts/appstore/images-seen.json` (Apple gives a replaced picture a
  new web address, so a changed address means a changed picture). `--apply`
  swaps in any changed picture that sits in a slot the site already shows,
  rebuilds the matching homepage tile and icon, and refreshes the list. It
  holds back, with a note, anything that needs a human eye: a changed picture
  count, a picture the site leaves off on purpose (the Family Lists,
  Junkyard Titans and HealthTrail cover posters), and any picture marked as edited by hand (none since 20 Nov,
  when Clock-In's new set replaced the hand-edited workout picture). `--accept <app>` marks an app as
  handled after a manual fix. The slot list at the top of the script is the
  map from App Store position to site file: keep it in step when a gallery
  changes. Look at every new picture before it goes on the site: hold it back
  if it shows debug text, a typo, an unfinished screen, or a personal name.
  Publishing needs Mike's "ship it". (The one exception, a "publish
  automatically" for the one-time Friday 20 Nov run, has been used up. A
  picture count change always needs the page edited by hand and his "ship it".)
  The main folder's `node_modules` gets deleted by the tidy-up rule, so run
  `npm ci` before any build there (the Monday description job now does this
  itself).

## Current Session State

Last updated: 2026-12-31: published the quiz changes (free for good, 543
questions, Google Play link) and the 30 Dec accuracy audit fixes with the new
privacy wording; picture and policy decisions below wait on Mike.

**Current focus:** nothing in progress.

**Last shipped:** the website is static, so "shipped" = pushed to `main` and
Netlify auto-deploys. Pushed 2026-12-31 (Mike's yes in chat covered only the
waiting website fixes and the new privacy wording): eight commits, from the quiz
Google Play link (`1901191`) to this notes update. Quiz: 543 questions, plain "Free"
(no paid plan), four refreshed pictures, Google Play link, newsletter in the privacy
policy. Audit: privacy policy rewritten to match what the apps really send,
RidgePacker described as free, Junkyard Titans "the Road", Watchers 12 currencies
and Signals tab and the current Lithium stocks, Copper Lifetime, and corrections to
Knock, HealthTrail, SnapLedger, Family Lists, Escalator and About. The terms example
is the Field Guides, and the weekly sync fix (a hidden or unreachable app keeps its
saved text) went with it. Privacy and terms are dated December 31, 2026. Before
that, `3d41b8b` (2026-12-21) removed CEIEP and NEIEP from the quiz page and search
data. Before it, `c8d54f9` (with `5dead3d`),
pushed 2026-12-10 (Mike said "ship it", asked for by Mission Control for the quiz
1.0.7 check-in): privacy policy, quiz page FAQ, homepage and About now name the
anonymous daily count; verified live. Before it, 2026-12-07: the four number
boxes under the homepage hero were removed, and `ff7f0ff` (with `39f8dd4`), verified live: new pages 200, old
Clock-In address 301 to the homepage, 94 pictures load, privacy page dated
December 7, 2026, developer link works. Earlier and still worth knowing, from
`bb7eecb` (2026-11-27): at 640px and narrower the `.fine` box is one heading row
with a turning chevron that opens in 0.2s. The script at the foot of
`index.astro` closes it, so without scripts it stays open. The wording is the
privacy disclosure. The phone view hides the bold lead-in inside the paragraph
because the heading repeats it, so change the title in both places. In `home.css` leave `.privacy` on `overflow:clip` and its `::before`
glow on `overflow-anchor:none`, or the page jumps when the box opens.

**Earlier, still true (`91a9b3e`, 2026-11-22):** (1) the six "For everyday life" tiles use a
new `.media.full` style in `home.css` (posters in normal flow, 45% wide each,
second one 30px lower, no cropping; the tile is about 800px tall on a computer,
700px on a phone); the Watchers cards still use the old short cropped box on
purpose. (2) HealthTrail 2.3.9 went live on the App Store on 2026-11-22
(version 2.3.9, ten posters named `01_cover` to `10_private`): the page gallery
is now nine pictures (`timeline`, `metrics`, `trends`, `medications`, `family`,
`allergies`, `insurance`, `scan`, `private`; the cover is skipped because it
repeats the page header), the two homepage tiles come from store slots 2 and 5,
and the icon is the new one. The `private` poster reads "Not saved on our
servers, and we never sell your data." (the corrected wording; the older "never
sold or shared with anyone" poster is no longer in the live set), and its
caption on the page adds the scan-photo exception with a link to `/privacy/`.
Keep any privacy caption no stronger than that. The Ontario sample health card
("Anita Jean Walker") in the insurance poster was already on the site before
and is a specimen card. Verified live: home, HealthTrail, Family Lists and
Junkyard Titans pages 200, new files 200 at the expected sizes, removed files
404, nine figures on the HealthTrail page, no em dashes. Mike said "don't
change the metals apps": their four homepage cards (`gold-spot`, `silver-spot`,
`copper-signals`, `lithium-markets`) are deliberately still the older posters
and are NOT in `TILES`; they are still cropped in their short box and Mike
has not been asked again about them. The metals app pages did get the new
posters on 2026-11-20. The homepage hero phones (Escalator, Gold, Family Lists)
stay plain app screens inside drawn phone frames on purpose. Use
`https://artificialigknorance.com` with `curl -L` when checking live, because
`www.` redirects.

**Scheduled:** nothing picture-related. The one-time Friday run
(`website-picture-check-nov20`) ran 2026-11-20 and prepared the work above (it
could not publish alone because picture counts changed). Monday
`weekly-appstore-website-sync` runs `npm ci` before its build as of 2026-11-18.

**Uncommitted work queued for next ship:** none in this folder.

**Waiting on Mike / open decisions:**
- **Store pictures that differ from the site** (checked 2026-12-30), each needs
  Mike's layout call, and each page must stay at a multiple of its grid columns.
  RidgePacker: the store has 8 posters, the site shows 6 (new: "The whole trip, to
  the gram", "Every gram counted", "Watch it add up"; "Know what you carry" is
  gone). Family Lists: a new "Chores that actually get done" poster. Knock: a new
  8-poster dark set, the site shows 10 older mixed-style pictures. SnapLedger: the
  site and the store both still show the old design (BILLS|SUBS tabs) while the app
  is 1.5.3; new posters sit in `SnapLedger/store_posters_2026-12-02/out/` but are
  not on the store.
- **Family Lists and children.** Privacy Section 8 says the apps are "not directed
  at children under 13", but Chores has kids ticking chores on their own phones.
  Mike's policy call. The deletion sentence may also be too absolute (purchase marks
  stay as "Bought by someone who left").
- **Question rows snap open.** The `<details>` FAQ rows on the homepage and app
  pages open instantly. Offered 2026-11-27 to make them slide like the phone
  box; needs his yes.
- **Metals homepage cards.** They still show the older cropped posters. Ask only if Mike raises it: whole posters on those four cards would need the same `.media.full` treatment (the cards are narrow, so the posters would be small).
- **Picture check on a schedule.** The pictures check only runs when someone
  runs it. Offered to Mike: add it to the Monday description job, publishing
  plain same-count swaps and preparing the rest. Not decided.
- **Read the privacy policy (`privacy.astro`).** It is legal text I wrote from the
  apps' real data flows, rewritten 2026-12-30 (intro, Sections 1, 2, 4, 6, 7, 9, 11)
  and live since 2026-12-31. Mike has not read it line by line, nor the Family Lists
  section (Section 6) from before.
- **Lifetime plan for Silver and Lithium, and trial lengths.** Gold and Copper show
  Lifetime ($24.99; Copper's was added 2026-12-30 after its live App Store page
  listed it). Silver and Lithium list only Monthly $1.99 and Yearly $9.99 there,
  though their store text says Lifetime is available. Add `lifetime: '$24.99'` in
  `src/data/pricing.ts` only when it can really be bought (check App Store
  Connect). The trial lengths in that file (Gold and Silver 3 days, Copper and
  Lithium 7) were last confirmed 2026-10-12.
- **Brazil section wording.** The privacy contact (encarregado) is
  info@artificialigknorance.com with no personal name. If Mike wants a named
  contact or a lawyer's check, edit the "If you are in Brazil (LGPD)" part of
  `privacy.astro`.
- **App Store "App Privacy" answers** for HealthTrail and SnapLedger should list
  photos sent for scanning and (HealthTrail) the device code. Not checked,
  outside the website.
- **Family Lists photo storage** (`avatars`, `item-photos` buckets) is set public
  in its database setup, so anyone with the exact photo link can open it. Belongs
  to the Family Lists session; Mike has been told.

**Parked for later:**
- Real Escalator Field Command walkthrough video and a Portuguese privacy
  policy: Mike said skip both (2026-11-14). Ask again only if he raises them.
- **App Store affiliate enrollment**: not enrolled; small per-install
  revenue with no effort once Mike signs up. Parked, no urgency.

(The eleven old held-back `appstore-sync/*` branches were deleted on
2026-11-14 with Mike's OK, after checking nothing in them was missing from
`main`. The Monday job will make new ones if it is unsure about a change.
HealthTrail uses this site's `/privacy/` page as its only privacy policy, and
SnapLedger's App Store listing link switches when its 1.4.19 ships.)

**Known issues / TODO:**
- Checked 2026-12-30: all eleven store icons match the site, Escalator's eight
  store pictures match, and every link and picture on the 18 pages answers 200.
- **Do not take the metals apps' old store wording.** Their App Store text is stale
  ("10 currencies", Piedmont/PLL, 10Y chart). The Monday sync copies store text onto
  pages only when the store text changes, but if it ever proposes those old facts,
  hold it (the app really has 12 currencies, ALB, SQM, SGML, LAC and GNENF, and
  ranges 1D to 5Y and ALL). The metals session owns the store text.
- **Outside the website** (other sessions): the Counterweight site's Escalator
  privacy page says a Cloudflare AI model writes Field Guide answers, but it is
  Anthropic's Claude; Junkyard Titans' Google Play listing is stale ("7 lines",
  "22 hats", the Arena); SnapLedger's project notes (section 14) say OpenAI where
  the app uses Anthropic.
- At 320px with double-size text the app pages and About scroll sideways by 64px
  (the decorative blurred circle, and About's two Counterweight cards). Was there
  before this branch.
- The `astro-dev` preview tool serves the main folder, not a worktree. Check
  worktree builds by serving their `dist`.
- The "Smart App Banner default" is Escalator Field Command. If a different
  app becomes priority, change the default in `Layout.astro`.
- Inner pages were re-skinned (colors and cards), not re-laid-out.
- App Store developer-page links contain Mike's name in the web address
  (`.../developer/mike-dangerfield/...`). Visible text is clean; the link
  addresses cannot be changed.
- Only Escalator Field Command, Family Lists, Junkyard Titans and Oh Good, A Quiz
  have an Android version on the site. If any other app reaches Google Play, add its badge (see
  Conventions).
- Some store pictures carry the apps' own em dashes inside the app's text (for
  example Escalator's search bar reads "Search - or ask in plain words" with a
  long dash). The site's dash check only covers page text, not pictures.
- Local-only leftovers in `mockups/` (git-ignored). Safe to delete.

**Recent key decisions:**
1. **No author name and no "one person" framing** on the public site.
2. **No em dashes anywhere, ever**, enforced by a build check.
3. **Wherever there is an App Store link there should be a Google Play link**,
   but only for apps really on Google Play (Escalator Field Command, Family
   Lists, Junkyard Titans).
4. **Site-wide claims say "almost no accounts"** and name the exceptions
   (Family Lists needs an account; Junkyard Titans keeps game progress on a
   server). Privacy wording follows the real data flows (see Conventions).
5. **Clock-In is off the site, and Family Lists and Junkyard Titans lead the
   everyday apps** (Mike, 2026-12-07). Left hero phone stays Family Lists
   groceries; store pictures with debug text, typos, a personal name or a collage
   cover stay off the site.

## Session-end protocol

Lives in `~/CLAUDE.md` (cross-project). When Mike says "run the
session-end protocol", update this file's `Current Session State`
section, replace stale items in the stable sections only if they've
genuinely changed, and generate a continuation prompt.
