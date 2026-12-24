# Sora public-surface research

A dated, passive investigation of the publicly reachable Sora web surface after its discontinuation. This repository does **not** attempt to restore the service, bypass authentication, enumerate undocumented APIs, or retrieve private media.

## Snapshot: 2026-12-24

- `https://sora.chatgpt.com/explore` resolved in the research browser to `https://sora.chatgpt.com/login?next=/explore`. The browser exposed no readable page source for that route.
- `https://sora.chatgpt.com/sunset` still rendered OpenAI's retirement notice: “Sora is no longer available. You can export your data at any time.” It displayed an Export link.
- OpenAI's Help Center says the Sora web/app experience was discontinued on **April 26, 2026** and the Sora API on **September 24, 2026**. It says users can export their Sora content from the sunset page and that data will be permanently deleted after any final export window, if offered.
- No actual public Sora video-file URL or confirmed archived video was established in this research. A lack of search results is **not** proof that no archive exists.
- Raw HTTP response headers, the redirect status code, response body for the first redirect response, and client JavaScript bundles were not available through the research browser. No source bundle is represented here as captured.

## Files

- [Research report](research/2026-12-24-live-status.md) — evidence, limits, URLs to check manually, and a reproducible no-redirect header probe.
- [Redirect diagnostics](research/2026-12-24-redirect-diagnostics.md) — what a no-follow request can establish, how to distinguish HTTP redirects from client-side navigation, and the latest direct-request limitation.
- [Bookmarklets](bookmarklets/README.md) — one-step scrolling and collection of direct video links already present in the rendered Sora page DOM.
- [No-redirect route probe](scripts/check-public-routes.sh) — requests only a short list of known public routes, does not follow redirects, and saves headers/body locally.

## Guardrails

The tools in this repository do not sign in, use session cookies, probe guessed API routes, inspect hidden application state, defeat access controls, or download media. The link bookmarklet reads only visible anchors and visible video elements in the current page DOM. It does not make network requests.

For content belonging to a former Sora account, use OpenAI's documented [export flow](https://sora.chatgpt.com/sunset). Do not assume a public archive is complete or that a surviving URL grants permission to access content.

## Primary references

- [OpenAI Help Center: What to know about the Sora discontinuation](https://help.openai.com/en/articles/20001152-what-to-know-about-the-sora-discontinuation)
- [Sora sunset page](https://sora.chatgpt.com/sunset)
- [Internet Archive Help: Using the Wayback Machine](https://help.archive.org/help/using-the-wayback-machine/)
