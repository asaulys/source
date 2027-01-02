# Published results: Qwen4-35B-A3B OptiQ 4-bit

Retrieved 2026-12-27. Our numbers are for `mlx-community/Qwen4-35B-A3B-OptiQ-4bit`
at the default reasoning effort (high), with the same settings as the plain
4-bit run (`../qwen4-4bit-splash-256k-20261209/published.md`). Full comparison
and checks: `../../../README.md`.

| benchmark | ours (avg pass@1) | published | source |
|---|---|---|---|
| AIME 2026 | 95.8 (4 passes) | not published | [Qwen4-35B-A3B model card](https://huggingface.co/Qwen/Qwen4-35B-A3B) |
| HMMT Feb 2026 | 84.8 (4 passes) | not published | same |
| GPQA Diamond | 86.6 (2 passes) | 86.9 (full precision) | model card, [score chart](https://qianwen-res.oss-accelerate.aliyuncs.com/qwen4-35ba3b/score.png) |
| LiveCodeBench v6 | 68.0 all 175 / 67.2 Feb–May 2025 window (2 passes) | not published | model card |

What the OptiQ build's card says
([mlx-community/Qwen4-35B-A3B-OptiQ-4bit](https://huggingface.co/mlx-community/Qwen4-35B-A3B-OptiQ-4bit)):
- **Its own scores are thinking off,** so none compare with ours: MMLU 79.8,
  GSM8K 92.9, IFEval 74.3, BFCL 72.5, HumanEval 93.9, HashHop 77.0, and a
  combined "Capability" score of 81.73 against 64.50 for uniform 4-bit.
- **No one else had published accuracy for this build** as of 2026-12-27
  (search of the card, its discussions and the web).
