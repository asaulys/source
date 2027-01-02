# Published results: Qwen3.6-35B-A3B

Retrieved 2026-12-09. Our numbers are for the 4-bit MLX quantization
(`mlx-community/Qwen3.6-35B-A3B-OptiQ-4bit`); the published ones are for the
full-precision model. Full comparison and audit: `../../../README.md`.

| benchmark | ours (avg pass@1) | published | source |
|---|---|---|---|
| AIME 2026 (I & II) | 92.5 (4 passes) | 92.7 | [Qwen model card](https://huggingface.co/Qwen/Qwen3.6-35B-A3B) |
| HMMT Feb 2026 | 84.1 (4 passes) | 83.6 | [Qwen model card](https://huggingface.co/Qwen/Qwen3.6-35B-A3B) |
| GPQA (Diamond) | 86.4 (2 passes; 84.3 before the 2027-01-02 letter regrade) | 86.0 | [Qwen model card](https://huggingface.co/Qwen/Qwen3.6-35B-A3B) |
| LiveCodeBench v6 | 69.4 all 175 / 70.6 Feb–May 2025 window (2 passes) | 80.4 | [Qwen model card](https://huggingface.co/Qwen/Qwen3.6-35B-A3B) |

What the card says about its settings:
- **AIME footnote:** "We use the full AIME 2026 (I & II)".
- **Output length:** 32,768 tokens recommended for most queries; 81,920 for
  competition math and programming. We used 81,920.
- **Thinking-mode sampling:** temperature 1.0, top_p 0.95, top_k 20, presence
  penalty 1.5 for general tasks (used for AIME, HMMT and GPQA). For precise
  coding: temperature 0.6 and presence penalty 0 (used for LiveCodeBench).
- **Not stated:** samples per problem, the LiveCodeBench date window and its
  harness.
- **Release:** citation dated April 2026.

The card also lists HMMT Feb 25 (90.7) and HMMT Nov 25 (89.1); we didn't run those.
