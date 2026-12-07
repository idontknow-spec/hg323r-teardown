# HG323R Router — Reverse Engineering Findings

**Target:** NetLink HG323R / HG323RGW (GPON/GEPON ONT)
**Chipset:** Realtek RTL960x family  (config DEVICE_NAME = `RTK_GW`)
**Web server:** Boa/0.93.15  (abandoned since 2005, known-vulnerable)
**Firmware vintage:** ~2018 (developer comments dated 2018-03-22)
**Date analysed:** 2026-10-12
**Method:** HTTP recon from the LAN (no hardware), authenticated session.

> This write-up is about the **analyst's own device**. The raw config dump
> (`lastgood.xml`) is intentionally **NOT** included in this repo — it holds
> real credentials. Every value in the mirrored pages has been replaced with
> placeholders. See the top-level README for the sanitisation details.

> NOTE: All of this was obtained WITHOUT a password, because the device
> tracks "logged in" by IP address, not a cookie. A browser login on this
> machine marked the whole machine as authenticated.

---

## Weaknesses found

1. **Unauthenticated config theft (most serious).**
   `POST /boaform/admin/formMgmConfig` with `action=saveconfigfile` returns the
   ENTIRE device config as plaintext XML (`lastgood.xml`, 126 KB, 2475 settings).
   Session is IP-based, so anyone sharing the LAN/NAT can pull it.

2. **Vendor/ISP backdoor field.**
   Config contains `PROVINCE_BACKDOOR_PWDTYPE` — an ISP backdoor password scheme.

3. **Shared admin + telnet secret.**
   `SUSER_PASSWORD` (web admin) == `TELNET_PASSWD`, byte-for-byte.
   Both are the same 32-char encrypted blob.

4. **Reversible password storage.**
   `CF_PASS_DECRY_ENABLE = 1` -> passwords are ENCRYPTED, not hashed.
   They can be decrypted back to plaintext by the device, so the scheme is
   reversible once the routine is recovered from firmware.

5. **Hidden shell present.**
   `SHELL_KEY_SWITCH = 1`, plus `SHELL_KEY_STRING` and `SSH_PASSWD` fields.

6. **"e8" superuser account.**
   `E8BDUSER_NAME = e8c` with `E8BDUSER_PASSWORD` — a second admin above `admin`
   (China Telecom "e8" heritage).

7. **ISP remote management (TR069 / CWMP).**
   `CWMP_ACS_URL` + `CWMP_ACS_USERNAME` + `CWMP_ACS_PASSWORD` stored in config.
   The ISP can remotely manage / reconfigure / upgrade the device.

8. **Developer/source cruft shipped to customers.**
   Comments like `peichao for mission#0007440`, `Bohannon`, `BUG#3205`.

9. **Fake verification code.**
   Login "VerificationCode" is just a value printed into the page
   (`CreateCode()` / button value) — not a real captcha.

---

## Known-plaintext opportunity (the RE lead)

- Sticker admin password = `stdONU101` (known plaintext).
- `SUSER_PASSWORD` = its ENCRYPTED form (32-char blob, stored in the device config).
- => We have a known plaintext/ciphertext PAIR.
- Next step: find the encrypt/decrypt routine in the firmware binary (with REA),
  confirm it maps `stdONU101` -> the stored blob, and we have broken the whole
  config-encryption scheme for every secret in the file.

---

## Live state (recon 2026-10-12)

- Open ports: **80, 443** only.  Telnet(23), SSH(22), 2323 = CLOSED.
  -> No network shell yet; would need UART, a config change, or a web exploit.
- Firmware upload: `POST /boaform/admin/formUpload`, multipart, file field
  `binary`, expects an **`img.tar`** image.  Upgrades are **password-locked**
  (`formUploadPassword` / `UnlockPasswd`).

---

## Recommended hardening (for the owner)

- Change the admin password (default `stdONU101`) and the Wi-Fi key (default `12345678`).
- Restrict/disable TR069 if the ISP allows.
- Treat the exported config (`lastgood.xml`) as SECRET — it holds real credentials. Never commit it.
