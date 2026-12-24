# Bookmarklets

These bookmarklets are small browser helpers, not Sora recovery tools. They only operate on the page that is already open.

## Install

1. Create a new browser bookmark.
2. Set its name to the helper name below.
3. Copy the entire one-line `javascript:(...)` expression from the corresponding file into the bookmark's URL/location field. If copying from a source file, omit the surrounding explanatory block comment.
4. Open the page where you want to use it and click the bookmark.

Some browsers block bookmarklets pasted into the address bar; use the bookmark editor instead.

## Scroll one viewport

File: [scroll-one-viewport.js](scroll-one-viewport.js)

Moves the current page down by about 85% of the visible screen. It does not automate repeated scrolling or interact with hidden feed components.

## Copy visible video links

File: [copy-visible-video-links.js](copy-visible-video-links.js)

Run this only on `https://sora.chatgpt.com`. It checks visible anchors and visible `<video>`/`<source>` elements already in the current DOM, then copies URLs whose path ends in `.mp4`, `.webm`, `.m3u8`, or `.mov`.

It does **not**:
- fetch URLs or media;
- inspect script bundles, network logs, hidden application state, or undocumented APIs;
- bypass login, availability checks, or other access controls;
- make archived or deleted videos reappear.

If the current page has no visible media elements, it reports that no direct video URLs were found. That is not proof that no video was ever archived elsewhere.
