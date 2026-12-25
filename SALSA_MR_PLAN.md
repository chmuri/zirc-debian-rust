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

## Live Salsa MR Status — 2026-12-25

Checked with `glab mr list --author=@me --all -R https://salsa.debian.org/rust-team/debcargo-conf` and `glab ci list/get -R https://salsa.debian.org/chmuri/debcargo-conf`. Pipeline IDs below are the latest known for each branch; earlier failed attempts are omitted unless relevant to the current fix.

**Summary:** 14 related MRs — 5 open, 8 merged, 1 closed. The latest pipelines for Wave 2 MRs !1728 and !1729 fail because `librust-keyboard-types-0.7+default-dev` is not yet available in Debian unstable; MR !1694 is merged, but its package is not in the build archive yet. Do not treat these as source-code failures or keep retrying them until the package is published. MR !1730 has a new pipeline running after the test fix was pushed.

| Plan item | Package(s) | MR(s) | MR state | Latest pipeline | Notes |
|---:|---|---|---|---|---|
| 1 | `longest-increasing-subsequence` | [!1689](https://salsa.debian.org/rust-team/debcargo-conf/-/merge_requests/1689), [!1710](https://salsa.debian.org/rust-team/debcargo-conf/-/merge_requests/1710) | Merged; copyright follow-up merged | #1244327 success; #1246703 success | Follow-up corrects copyright holders/years. |
| 2 | `warnings-macro` | [!1690](https://salsa.debian.org/rust-team/debcargo-conf/-/merge_requests/1690), [!1711](https://salsa.debian.org/rust-team/debcargo-conf/-/merge_requests/1711) | Merged; copyright follow-up merged | #1244328 success; #1246704 success | Follow-up adds Evan Almloff to copyright. |
| 3 | `warnings` | [!1691](https://salsa.debian.org/rust-team/debcargo-conf/-/merge_requests/1691) | Merged | #1246708 success |  |
| 4 | `dlopen2_derive` | [!1692](https://salsa.debian.org/rust-team/debcargo-conf/-/merge_requests/1692), [!1709](https://salsa.debian.org/rust-team/debcargo-conf/-/merge_requests/1709) | Merged; license/copyright follow-up merged | #1244331 success; #1246702 success | Follow-up records MIT-only licensing and copyright holders. |
| 5 | `dlopen2` | [!1693](https://salsa.debian.org/rust-team/debcargo-conf/-/merge_requests/1693) | Open | #1247646 success |  |
| 6 | `keyboard-types` | [!1694](https://salsa.debian.org/rust-team/debcargo-conf/-/merge_requests/1694) | Merged | #1244396 success | Merged in Salsa; not yet available in the unstable build archive. |
| 7 | `rustc-hash` | [!1695](https://salsa.debian.org/rust-team/debcargo-conf/-/merge_requests/1695) | Closed, not merged | #1244334 success | Revisit or replace if still required. |
| 8 | `tao-macros` | [!1727](https://salsa.debian.org/rust-team/debcargo-conf/-/merge_requests/1727) | Open | #1247714 success |  |
| 9 | `muda` | [!1728](https://salsa.debian.org/rust-team/debcargo-conf/-/merge_requests/1728) | Open | #1247715 failed | Build dependency `librust-keyboard-types-0.7+default-dev` is not in unstable yet. |
| 10 | `global-hotkey` | [!1729](https://salsa.debian.org/rust-team/debcargo-conf/-/merge_requests/1729) | Open | #1247716 failed (retry job #10918011 also failed) | Retry confirmed the same missing `keyboard-types` archive dependency. |
| 11 | `rfd` | — | Not submitted | — | No MR found. |
| 12 | `libappindicator-sys` | [!1730](https://salsa.debian.org/rust-team/debcargo-conf/-/merge_requests/1730) | Open | #1247765 running | Pushed commit `e05f7704`; replaces bindgen's null-pointer offset calculations with `std::mem::offset_of!`. Local offline crate tests: 13 passed. Previous pipeline #1247749 failed on this test. |
| 12 | `libappindicator` | — | Not submitted | — | No separate wrapper MR found. |
| 13 | `tray-icon` | — | Not submitted | — | No MR found. |
| 14 | `tao` | — | Not submitted | — | No MR found. |
| 15 | `wry` | — | Not submitted | — | No MR found. |
| 16 | `generational-box` | — | Not submitted | — | No MR found. |
| 17 | `dioxus-core-types` | — | Not submitted | — | No MR found. |
| 18 | `subsecond-types`, `subsecond` | — | Not submitted | — | No MR found. |
| 19 | `dioxus-core`, `dioxus-core-macro` | — | Not submitted | — | No MR found. |
| 20 | `dioxus-signals`, `dioxus-hooks` | — | Not submitted | — | No MR found. |
| 21 | `dioxus-config-macros`, `dioxus-rsx`, `dioxus-html`, `dioxus-document` | — | Not submitted | — | No MR found. |
| 22 | `dioxus-asset-resolver`, `dioxus-cli-config`, `dioxus-history`, `dioxus-interpreter-js` | — | Not submitted | — | No MR found. |
| 23 | `dioxus-desktop` | — | Not submitted | — | No MR found. |

### Follow-up actions

- Wait for `keyboard-types` to appear in the Debian unstable build archive, then retry pipelines for MRs !1728 and !1729.
- Check pipeline #1247765 on MR !1730; if it fails for a new reason, fix that failure before considering the MR ready.
