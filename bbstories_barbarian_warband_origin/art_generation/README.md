# BBStories Blocker Art Pack

This folder contains the blocker-only art handoff for the current BBStories
rework pass.

What this pack covers:
- custom soul-rune icons
- custom trait/perk icons
- custom inventory weapon art for the berserker's named axes

What this pack does not cover:
- attachable Legends gear-rune icons
- event illustration art
- tactical in-hand sprites
- brush-sheet or bust-armament art
- new Dark Vala spell art

Important integration rule:
- do not switch live script icon paths to the custom BBStories files until the
  generated PNGs actually exist in the mod
- keep current fallback icons active until the import pass

Workflow:
1. Generate the PNG masters listed in `blocker_art_prompts.md`.
2. Drop the generated source files into a working folder of your choice.
3. In a later import pass, resize/copy them into the runtime paths listed in
   `blocker_art_prompts.md`.
4. Only after the files are present, update the relevant item/trait/perk
   scripts to point at the BBStories-specific paths.
