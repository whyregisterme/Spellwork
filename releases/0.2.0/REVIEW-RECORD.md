# Spellwork 0.2.0 release review (2026-12-08)

Baseline: GitHub release v0.1.8 zip.
Scope: 0.1.8 -> 0.2.0: Magelight 1.11 card (Soul Study tab + button, Practice Ward tab with Conjure/Move and
Dismiss, Settings: page or boxes, powers known or taken away), SW_UseMagelight now only governs the power's choice.
The plugin is unchanged.

Author-tested: on 0.2.0-test1: card opens, study from the card, ward tab, settings. The release zip differs from
test1 only in the two manifest version strings and the .pex compile timestamps (scripts otherwise byte-identical).

Findings:
- D2 DEFINITE: README and Nexus description out of date; no 0.2.0 changelog. Author: fix. Done (line endings kept).
- D3 DEFINITE: version strings to 0.2.0. Author: fix. Done.
- D4 DEFINITE: imports/Magelight.psc (1.11.0 header, build-only) has CRLF; git normalizes it. Author: yes.
- S2 SUSPECTED: Dismiss from the card fades the ward out (Disable(true)) while the game is paused, so the Ward tab
  may show it standing until the card closes. Author tested Dismiss from the card: leave.
Save compatibility: SAFE (plugin unchanged; no scripts or properties removed).
