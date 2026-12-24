# Sora live-surface check — 2026-12-24

## Scope and method

This was a passive, unauthenticated check of a few known public URLs. It was not a crawler of undocumented endpoints. The research browser was used to open the target pages; its URL resolver follows redirects and does not expose the origin's raw response headers. A direct shell request from the execution environment could not resolve `sora.chatgpt.com`, so no raw HTTP capture was obtained here.

## Findings

### 1. Explore route

Requested URL:

`https://sora.chatgpt.com/explore`

Observed destination in the research browser:

`https://sora.chatgpt.com/login?next=/explore`

The tool identified the destination as a Sora login page and returned no readable page lines. This demonstrates that the route still resolves into a login flow from this vantage point; it does **not** demonstrate that the Explore product remains usable or that the underlying service is temporarily down.

The research browser did not expose:
- the first response's numeric HTTP status;
- the raw `Location` header or other origin headers;
- the body of the first redirect response;
- the final login page's HTML or JavaScript bundle URLs.

The `view-source:` scheme was not supported by the research interface. No redirect was forcibly followed or bypassed by a custom client.

### 2. Sunset route

Requested URL:

`https://sora.chatgpt.com/sunset`

The page rendered this message:

> Sora is no longer available. You can export your data at any time.

It exposed an **Export** link. OpenAI's Help Center independently documents this route as the way to export content created in Sora.

### 3. Official discontinuation statement

OpenAI's Help Center article, [What to know about the Sora discontinuation](https://help.openai.com/en/articles/20001152-what-to-know-about-the-sora-discontinuation), was available on the check date. It states:

- Sora web and app experiences were discontinued on **April 26, 2026**.
- The Sora API was discontinued on **September 24, 2026**.
- Users can start an export from `sora.chatgpt.com/sunset`; OpenAI says it will email when the export is ready.
- After any final export window, if one is offered, OpenAI says it will permanently delete data associated with Sora use.

The Help Center recommends exporting content as soon as possible. The supported route for a former user retrieving their own content is the official export flow, not a hidden route or old application endpoint.

### 4. Robots, sitemap, source, and headers

The research browser could not retrieve readable contents for:
- `https://sora.chatgpt.com/robots.txt`
- `https://sora.chatgpt.com/sitemap.xml`

Those tool errors are not proof that the files return 404; they are simply unverified.

No raw HTML, client-side JavaScript, JavaScript bundle, source map, or server response header was captured. The browser's redirect-following behavior prevented inspection of the first response, and the execution environment could not resolve the Sora host for a direct curl request. This repository therefore contains no purported dump of the live client code.

To capture the first response yourself from a machine with network access, run the included [no-redirect route probe](../scripts/check-public-routes.sh), or run this single request:

```sh
curl --max-redirs 0 -sS -D - -o /dev/null \
  'https://sora.chatgpt.com/explore'
```

Curl does not follow redirects unless `-L`/ `--location` is supplied. The command above prints response headers and discards the body. To save the response body as well:

```sh
curl --max-redirs 0 -sS \
  -D explore.headers.txt -o explore.response-body \
  'https://sora.chatgpt.com/explore'
```

Do not add cookies or authentication tokens when performing a public availability check. A redirect's `Location` header is useful evidence; it is not a way to restore the retired product.

## Public archive / video-link findings

No concrete, publicly accessible Sora MP4, WebM, HLS (`.m3u8`), or other media URL was found or verified in this run. Search-engine queries did not surface a specific archived Sora video file. The Wayback CDX endpoint and wildcard capture page could not be inspected with the available browser tool, so the archive status remains **unknown**, not “empty.”

Manual public checks:
- [Wayback history for the Explore URL](https://web.archive.org/web/*/https://sora.chatgpt.com/explore)
- [Wayback history for the sunset URL](https://web.archive.org/web/*/https://sora.chatgpt.com/sunset)
- [Wayback history for the Sora host](https://web.archive.org/*/sora.chatgpt.com/*)

The Internet Archive explains that pages may be absent because crawlers never found them, a page was password-protected, robots.txt blocked it, or the owner requested exclusion. It also notes that JavaScript-heavy pages and their dependent resources can be difficult to archive, and that a page capture does not guarantee its media files were captured. See [Using the Wayback Machine](https://help.archive.org/help/using-the-wayback-machine/).

For a specific video, check the exact URL only if it was already visible to you or belongs to your own export. Do not guess IDs, scrape undocumented endpoints, or treat a cached media URL as authorization to retrieve private content.

## Bookmarklets

Two limited bookmarklets are included:
- `scroll-one-viewport.js` scrolls the current page by roughly one screen.
- `copy-visible-video-links.js` copies direct video-file URLs already present in visible anchors/video elements on the current `sora.chatgpt.com` page.

They do not bypass logins, load archived media, call hidden endpoints, or reveal data that is not already rendered in the current page. With Explore currently resolving to a login route, the link collector may find no media URLs.

## Bottom line

The Sora hostname and a login route still resolve, and the public sunset page still advertises an export action. The official product experience and API have been discontinued. This check found no verified path to reactivate Sora and no verified public video archive. The only documented recovery route for a former user's creations is OpenAI's export flow.
