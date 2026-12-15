---
name: bb-browser
description: Drive a web page in bb's own browser, for browser testing or any page interaction I should watch.
---

Use bb's browser so I can watch in the side panel, not a headless or separate one.
Ids come from `bb status` / `bb browser instances --host <host> --json`; every tab command
takes `--host --instance --generation --thread $BB_THREAD_ID`.

1. `bb browser create --url <url> --reveal` → tab id.
2. `bb browser acquire <tab-id> --controller <label>` → lease id.
3. `bb browser connection <lease-id> --output <new-file-in-0700-dir>` → JSON with `wsEndpoint`
   (secret: never print it).
4. `npx -y agent-browser --session "bb-$BB_THREAD_ID" connect "<wsEndpoint>"`, then use
   agent-browser commands with `--session "bb-$BB_THREAD_ID"` as usual. The session name is
   shared machine-wide, so it must be unique to the thread.
5. Afterwards: `bb browser release <lease-id>`, `bb browser close <tab-id>`, `trash` the file.
