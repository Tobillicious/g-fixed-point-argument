# G3 research film — animation clips

Two silent, self-contained 1920 × 1080 animations designed for YouTube editing and independent review. No packages, analytics, external fonts, or network calls are needed.

## Playback and export

1. Check out this branch (or download `index.html`).
2. Open `media/g3-film/index.html` in a current desktop Chromium or Firefox browser.
3. Select a clip, press Play, or use the timeline to seek. Fullscreen is suitable for screen capture.
4. Export WebM records the canvas at 30 fps in real time when the browser supports MediaRecorder and a WebM encoder. Keep the tab visible. If unsupported, use screen recording. Add narration in a video editor.

## Clip 01 — G versus E (30 seconds)

| Time | Visual | Suggested narration |
| --- | --- | --- |
| 0–9 s | Two future trees emerge | Imagine two possible choices: one protects future possibilities; the other irreversibly terminates them. |
| 9–15 s | E terminates; G's branches remain | In this toy model, choosing E leaves no reachable future objectives, while choosing G preserves several. |
| 15–22 s | Illustrative option counts | The numbers are illustrative, not measurements. |
| 22–30 s | Inclusion statement | The mathematical question is whether every objective attainable under E is also attainable under G, and whether G permits more. |

## Clip 02 — Mathematics (42 seconds)

| Time | Visual | Suggested narration |
| --- | --- | --- |
| 0–6 s | Strict set inclusion P | Let R denote the set of attainable future objectives. Suppose R(E) is a strict subset of R(G). |
| 6–16 s | First implication and conclusion Q | If a selector rejects strictly dominated candidates, then E is rejected. |
| 16–26 s | Second implication and conclusion R | If G is feasible and the candidates are exactly G and E, then G is selected. |
| 26–37 s | Third implication and fixed-point conclusion S | If the same selection rule applies at both input states, F sends each to G. G is fixed, E is not, and there are no other states. |
| 37–42 s | Scope note | The deduction holds under these assumptions. Actual physical reachability, selector implementation, and runtime protection need separate evidence. |

The second animation is a pedagogical reconstruction of the conditional dominance argument, not a verbatim transcript of a specific Lean theorem. It does not establish that real AI systems implement this selector, that the physical universe satisfies the reachability premise, or that G3 has been independently validated.

Research context: [Choose-G-Pure-Modus-Ponens](https://zenodo.org/records/24648061), and the [UPT source repository](https://github.com/Tobillicious/universal-protection-theory). Check against the versioned paper and kernel replay before asserting exact correspondence.

## Review checklist

- [ ] Open locally; verify all labels fit the 16:9 canvas.
- [ ] Play, pause, seek, restart, and switch both clips.
- [ ] Export both clips in a supported browser; inspect durations and frame quality.
- [ ] Compare notation and premises to the source paper; check mathematical claims.
- [ ] No deployment, production integration, or publication before review.
