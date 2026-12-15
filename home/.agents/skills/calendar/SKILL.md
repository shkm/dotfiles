---
name: calendar
description: Read or create calendar events.
---

Home machines only: if `cat ~/.config/machine-role` says `work`, tell me calendars aren't set up here and stop.

Google calendars (`jamie@schembri.me`) use `calendula` over CalDAV; auth goes through `ortie` (OAuth token in Keychain). Default is the Gmail calendar.

- Read: `calendula event list --from YYYY-MM-DD --to YYYY-MM-DD` (`--json`).
- Create: `calendula event create -` with a raw iCalendar VEVENT on stdin.
- Other Google calendars: `-k <calendar-id>/events`. CalDAV has no discovery.
- Use CalDAV only: ortie's OAuth client lacks Calendar API v3, so the `gcal` backend fails.

Non-Google calendars (iCloud etc.): Calendar.app via `osascript`.
