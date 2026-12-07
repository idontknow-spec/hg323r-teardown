# HG323R Teardown 🛰️🔧

> I just wanted to change my Wi-Fi password. I ended up with a plaintext dump
> of the entire router and a Boa web server from 2005 staring back at me.

A reverse-engineering write-up of the **NetLink HG323R** — a mass-market GPON
fiber ONT (the little box your ISP leaves on the wall). No firmware dumping, no
soldering, no hardware. Just a browser, the LAN, and a device that trusts *far*
too easily.

**Everything here comes from the author's own router.** It is published as a
security-education artifact for other people who own the same box. All personal
values — Wi-Fi name, ISP account, MAC addresses, passwords, the whole exported
config — have been stripped and replaced with obvious placeholders. See
[Sanitisation](#sanitisation-what-was-removed).

---

## The short version

The HG323R (Realtek RTL960x, Boa/0.93.15, ~2018 firmware) decides you are
"logged in" based on your **IP address**, not a password or a cookie. So once
*anyone* on the LAN opens the admin page, the whole machine is treated as
authenticated — and then:

```
POST /boaform/admin/formMgmConfig   action=saveconfigfile
→ the ENTIRE device config, 2475 settings, as plaintext XML, 126 KB
```

That dump contains the Wi-Fi key, the admin password (encrypted, but
**reversibly**, not hashed), the telnet password (byte-for-byte identical to the
admin one 🙃), the ISP's TR-069 management credentials, a hidden shell switch,
and a second superuser account above `admin`. All of it. No password required.

The full grown-up write-up — nine distinct weaknesses, the known-plaintext
attack lead, live port state and recommended hardening — lives in
**[`notes/FINDINGS.md`](notes/FINDINGS.md)**.

---

## What's in here

```
web_pages/     Full mirror of the router's admin web UI (sanitised)
                 70 .asp pages — every settings screen
                 24 help/*.html pages
                 common.js    — shared client-side helpers & validators
                 style/        — the CSS
                 admin/        — the login pages
notes/
  FINDINGS.md            Plain-English write-up of every weakness found
  SITEMAP.txt            Every mirrored page
  ENDPOINTS_boaform.txt  The device's real "API" — all /boaform/ handlers
  form_handlers.txt      Every form handler name referenced in the UI
```

The mirrored `.asp` pages are the interesting part: this firmware renders config
values straight into the HTML/JS, so the pages double as a map of **what the
device stores and how its front-end talks to the `/boaform/` back-end**.

---

## Highlights from the findings

| # | Weakness | Why it matters |
|---|----------|----------------|
| 1 | **IP-based auth** | One login marks your whole IP as admin. No cookie, no token. |
| 2 | **Unauth config export** | `formMgmConfig/saveconfigfile` hands out the full config to anyone on the LAN. |
| 3 | **Reversible passwords** | `CF_PASS_DECRY_ENABLE=1` → secrets are encrypted, not hashed. Recoverable. |
| 4 | **Admin == telnet secret** | Same 32-char blob for the web admin and the telnet account. |
| 5 | **Hidden shell** | `SHELL_KEY_SWITCH=1` + `SSH_PASSWD` fields sitting in the config. |
| 6 | **"e8" superuser** | `E8BDUSER_NAME=e8c`, a second admin above `admin` (China-Telecom "e8" heritage). |
| 7 | **ISP TR-069 remote mgmt** | ACS URL + credentials stored in cleartext-ish config. |
| 8 | **Fake captcha** | The "VerificationCode" is just a number printed into the page. |

Plus a **known-plaintext lead**: the sticker password `stdONU101` is the
decrypted form of the stored `SUSER_PASSWORD` blob — recover the encrypt routine
from firmware and the whole config-encryption scheme falls.

---

## If you own one of these

Short, actionable, do-it-today:

- **Change the admin password** (factory default is `stdONU101`) and the **Wi-Fi
  key** (factory default `12345678`).
- Don't trust the LAN. IP-based auth means *any* device on your network can pull
  the config. Keep guests off the main SSID.
- Ask your ISP to **disable TR-069 / remote management** if you don't need it.
- Never share your router's exported config file — it holds every secret in
  plaintext-equivalent form.

---

## Sanitisation (what was removed)

This repo is a clean, public copy. Before publishing, every real value was
replaced with a placeholder, and the raw config export was dropped entirely:

| Real thing (removed) | Replaced with |
|---|---|
| Exported config `lastgood.xml` (2475 real settings) | **not included at all** |
| Wi-Fi SSID | `MyWiFi` |
| ISP / PPPoE account (incl. base64) | `user1234_sid@ftth.isp.example` |
| TR-069 ACS URL + credentials | `acs.isp.example` + `acs-password` etc. |
| Router MAC addresses | `AA:BB:CC:DD:EE:F0/F1` |
| LAN device names & MACs (phones, PC, IoT) | `phone-01`, `desktop-01`, `02:00:00:00:00:xx` |
| Public WAN IP, ISP DNS/gateway | TEST-NET ranges (`203.0.113.x`, `192.0.2.x`) |
| Session CSRF tokens | zeroed |

If you spot anything that looks like it slipped through, open an issue — I'd
rather over-scrub than leak.

---

## Not done yet (the firmware lead)

Everything above is from the **web layer only**. The next step is static RE of
the firmware image (`img.tar`, uploaded via `formUpload`) to recover the
config-encryption routine and confirm the `stdONU101` known-plaintext pair — or
a UART serial console for a root shell. Neither is in this repo.

---

## Disclaimer

Educational / defensive security research on hardware the author **owns**. The
HG323R is a widely-deployed ISP device; these findings are published so other
owners can understand and harden their own units, in the spirit of coordinated
disclosure. Nothing here is a service, a credential, or an instruction to touch
a device you don't own. Not affiliated with NetLink, Realtek, or any ISP. Do not
point any of this at networks or equipment that aren't yours.

MIT licensed — see [`LICENSE`](LICENSE).
