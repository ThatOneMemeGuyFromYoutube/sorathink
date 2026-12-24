# Redirect diagnostics — 2026-12-24

## Question

Could the Sora Explore page still exist behind the redirect, and can the redirect be disabled?

## Authentication context

The redirect observation above came from the research browser, which does not share the user's ChatGPT browser profile, cookies, or authenticated session. Therefore it is an **unauthenticated observation only**. It cannot establish whether an already signed-in user would receive the same redirect.

Sora historically used OpenAI account sign-in; it would be inaccurate to conclude from this unauthenticated check alone that the user needs a separate Sora account. The research environment was not given, and does not need, the user's credentials, cookies, session tokens, or account access.

To compare behavior in an already-authenticated browser without sharing credentials:

1. In the browser profile where ChatGPT is already signed in, open DevTools → Network and enable Preserve log.
2. Navigate to `https://sora.chatgpt.com/explore`.
3. Select the first `Document` request and note only its **Status Code** and any **Location** response header.
4. Do not export a HAR or share Request Headers, `Cookie`, `Set-Cookie`, `Authorization`, or any token-bearing URL. Those values are private and unnecessary for this diagnosis.

If the user's own browser still receives a redirect despite an active ChatGPT session, possibilities include an unconditional retirement redirect, an expired/unavailable Sora-specific session, or a route that no longer serves the former application. Only the first response from that user's browser can distinguish those possibilities; the research browser cannot inspect it.

## What was observed

Opening `https://sora.chatgpt.com/explore` in the research browser navigated to:

`https://sora.chatgpt.com/login?next=/explore`

The browser tool follows redirects automatically. The result does not include the initial response's numeric status or raw response headers, so this check cannot establish whether the navigation was an HTTP 3xx, an HTML meta refresh, or JavaScript navigation.

A direct GET attempt from the execution environment using curl against these public paths failed before an HTTP response because that environment could not resolve `sora.chatgpt.com`:

- `/`
- `/explore`
- `/explore/`
- `/sunset`

This is an execution-environment DNS limitation; it says nothing about whether the hostname resolves from an ordinary user's network.

## Can a redirect be disabled?

A client can choose not to follow an HTTP redirect and inspect the first response. That is different from disabling a redirect on the server or making the destination page appear.

Curl does not follow redirects by default. A GET request such as this captures the initial response headers and body without following a `Location` header:

```sh
curl -sS --max-time 20 \
  -D explore-first-response.headers \
  -o explore-first-response.body \
  -w 'HTTP %{http_code}\n' \
  'https://sora.chatgpt.com/explore'
```

Inspect `explore-first-response.headers` for a status such as `301`, `302`, `303`, `307`, or `308`, and for a `Location:` header. Do not add `-L` / `--location`: that option tells curl to follow redirects. A 3xx response containing only a redirect destination is not the Explore page; refusing to follow it merely leaves the client holding that redirect response.

If the initial response is `200` but a browser subsequently changes URL, examine the saved body for a meta refresh or JavaScript navigation. A browser's Developer Tools can also reveal this:

1. Open Network, enable Preserve log, and reload `/explore`.
2. Select the first request whose type is Document.
3. Record its status and response headers, particularly `Location`.
4. If it is a 200, inspect its response body and subsequent document navigation to determine whether the redirect is client-side.

A HEAD request can behave differently from a GET request, so prefer the GET command above for this diagnosis. Do not include account cookies, authorization headers, or session tokens in a public availability test.

## Interpretation

- **3xx + Location to login:** the server/CDN is directing the request to login. Not following the redirect only exposes the 3xx response; it does not recover the Explore page.
- **200 + meta refresh/script navigation:** the response body may contain a client-side redirect. Disabling JavaScript may help identify that mechanism, but would not restore removed server functionality or bypass access controls.
- **200 + app shell:** this would show only that some frontend assets are still served. It would not prove that the former feed, generation service, video records, or APIs remain operational.
- **401/403/404/410:** the response indicates an authentication gate or unavailable/removed route, depending on the specific status and body.

## Current conclusion

The browser still sends `/explore` to a Sora login route, but this investigation has not recovered an Explore document or verified an operational Sora feed behind it. OpenAI's published discontinuation notice says the Sora web/app experience ended April 26, 2026 and the API ended September 24, 2026. There is no evidence in this check that simply suppressing a redirect would reactivate the discontinued product.

The supported route to recover a former user's own creations remains the official [Sora sunset/export page](https://sora.chatgpt.com/sunset).


## Post-shutdown residual-service hypothesis

The user's observation that parts of Sora appeared to flicker for several weeks after the consumer shutdown is plausible and is not contradicted by the official schedule. OpenAI published two distinct shutdown dates:

- **April 26, 2026:** Sora web and app experiences discontinued.
- **September 24, 2026:** Sora API discontinued.

The gap means the consumer app and API did not share one single retirement date. It is consistent with some service infrastructure, API capability, export/media storage, or internal systems remaining deployed after the consumer UI was retired. It does **not**, by itself, establish that the former consumer Explore feed or generation workflow remained supported.

OpenAI's current API deprecations documentation defines a model/endpoint in the **Shutdown** state as no longer accepting requests through the standard API. The current table lists the Videos API and Sora 2 models with a September 24, 2026 shutdown date and no one-to-one replacement:
https://developers.openai.com/api/docs/deprecations

### Community reports (anecdotal)

Search results surfaced a Reddit discussion dated **April 28, 2026**, two days after the consumer shutdown date, in which users described the Sora app appearing blank and then becoming visible/partly usable again; one comment reported submissions appearing to go through while other attempts failed or disappeared:
https://www.reddit.com/r/SoraAi/comments/1sy3776

This is anecdotal user testimony, not a service-status record or independently verified test. It supports only the narrow conclusion that users reported inconsistent residual behavior shortly after the shutdown date. It does not establish a supported access method, continued functionality weeks later, or availability now.

### Safe research boundary

The remaining research can document publicly served pages and assets, published API lifecycle state, public archive captures, and the behavior of ordinary non-authenticated requests. It can also explain response codes observed by the user in their own browser without collecting credentials or session material.

This project will not attempt to revive the retired service by replaying private authenticated requests, forging or reusing tokens, bypassing a login/retirement gate, calling undocumented privileged endpoints, or accessing another user's unexported videos. Those techniques would not establish that the old product is still offered or that access is authorized.

### Updated assessment

A frontend-first or staggered shutdown is a credible explanation for short-lived post-shutdown behavior. The best-supported conclusion is **staggered retirement plus possible residual infrastructure**, not proof that Sora's former consumer experience is secretly still available. As of this report date, OpenAI documents the Sora API as shut down and the official user-content recovery route as the sunset export page.
