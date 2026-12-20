# Salsa `rust-team/debcargo-conf` Merge Request Plan

This document orders the missing `librust-*-dev` crates packaged in `zirc-debian-rust` into dependency waves so each Merge Request to `https://salsa.debian.org/rust-team/debcargo-conf` builds cleanly against packages already accepted in Debian Sid.

## General Checklist (per crate)

- [ ] Verify the crate is not already in Debian Sid (`rmadison rust-<crate>` or `apt-cache policy librust-<crate>-dev`).
- [ ] Run `debcargo package` using `src/<crate>/debian/debcargo.toml` (no `FIXME` left in `debian/changelog` or `debian/copyright`).
- [ ] Include any required patch from `src/<crate>/debian/patches/`.
- [ ] Verify build with `dpkg-buildpackage -us -uc -b` and `lintian`.
- [ ] Open one small Merge Request per crate (or tightly coupled pair like `*-sys` + wrapper).

## Wave 1 — Leaf Crates (no new overlay dependencies)

1. `longest-increasing-subsequence` `0.1.0`
2. `warnings-macro` `0.2.0`
3. `warnings` `0.2.1`
4. `dlopen2_derive` `0.4.3`
5. `dlopen2` `0.7.0`
6. `keyboard-types` `0.7.0`
7. `rustc-hash` `2.1.1` (`semver_suffix = true`)

## Wave 2 — Windowing & WebView Stack

8. `tao-macros` `0.1.4`
9. `muda` `0.17.0`
10. `global-hotkey` `0.7.0`
11. `rfd` `0.17.2` (include `src/rfd/debian/patches/rust-1.85-ptr-null.patch` for `rustc 1.85` compatibility)
12. `libappindicator-sys` `0.9.0` & `libappindicator` `0.9.0`
13. `tray-icon` `0.21.0`
14. `tao` `0.34.0` (include `src/tao/debian/patches/gtk-prelude.patch`)
15. `wry` `0.53.5`

## Wave 3 — Dioxus `0.7.10`

16. `generational-box` `0.7.10`
17. `dioxus-core-types` `0.7.10`
18. `subsecond-types` `0.7.10` & `subsecond` `0.7.10`
19. `dioxus-core` `0.7.10` & `dioxus-core-macro` `0.7.10`
20. `dioxus-signals` `0.7.10` & `dioxus-hooks` `0.7.10`
21. `dioxus-config-macros` `0.7.10`, `dioxus-rsx` `0.7.10`, `dioxus-html` `0.7.10`, `dioxus-document` `0.7.10`
22. `dioxus-asset-resolver` `0.7.10`, `dioxus-cli-config` `0.7.10`, `dioxus-history` `0.7.10`, `dioxus-interpreter-js` `0.7.10`
23. `dioxus-desktop` `0.7.10` (include `src/dioxus-desktop/debian/patches/gate-devtools.patch`)

## MR Description Template

```markdown
Add `src/<crate>` (`<crate> <version>`) required for packaging `zirc`
(https://github.com/chmuri/zirc), a modern IRCv3 desktop client in Rust.

- Built cleanly in Debian Sid / Trixie container with `debcargo`
- Checked with `lintian`
- Patches (if any): `<list from src/<crate>/debian/patches/>`
```
