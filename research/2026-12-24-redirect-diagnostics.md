# Redirect diagnostics — 2026-12-24

## Question

Could the Sora Explore page still exist behind the redirect, and can the redirect be disabled?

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
