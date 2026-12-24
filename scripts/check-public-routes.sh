#!/usr/bin/env sh
# Passive status/header probe for a small, explicit list of public Sora routes.
# Does not follow redirects, send cookies, crawl links, or call undocumented APIs.
set -eu

BASE_URL="${BASE_URL:-https://sora.chatgpt.com}"
OUT_DIR="${OUT_DIR:-sora-public-check-$(date +%Y%m%d-%H%M%S)}"
mkdir -p "$OUT_DIR"

for route in /explore /sunset /robots.txt /sitemap.xml; do
  name=$(printf '%s' "$route" | tr '/.' '__')
  printf '\n== %s ==\n' "$BASE_URL$route"
  curl --max-redirs 0 --connect-timeout 10 --max-time 25 -sS \
    -D "$OUT_DIR/$name.headers.txt" \
    -o "$OUT_DIR/$name.body" \
    -w 'http_code=%{http_code}\nredirect_url=%{redirect_url}\ncontent_type=%{content_type}\nsize_download=%{size_download}\n' \
    "$BASE_URL$route" || printf 'curl_failed_for=%s\n' "$route"
done

printf '\nSaved raw response headers and response bodies under: %s\n' "$OUT_DIR"
printf 'No redirects were followed. Inspect the Location header in each *.headers.txt file.\n'
