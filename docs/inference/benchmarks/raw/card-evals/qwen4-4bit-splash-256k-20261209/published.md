# Published results: Qwen4-35B-A3B

Retrieved 2026-12-13. Our numbers are for the plain 4-bit MLX quantization
(`mlx-community/Qwen4-35B-A3B-4bit`) at the default reasoning effort (high);
the published ones are for the full-precision model. Full comparison and
audit: `../../../README.md`.

| benchmark | ours (avg pass@1) | published | source |
|---|---|---|---|
| AIME 2026 | 83.3 (4 passes) | not published | [Qwen4-35B-A3B model card](https://huggingface.co/Qwen/Qwen4-35B-A3B) |
| HMMT Feb 2026 | 75.8 (4 passes) | not published | same |
| GPQA Diamond | 82.1 (2 passes) | 86.9 | model card, [score chart](https://qianwen-res.oss-accelerate.aliyuncs.com/qwen4-35ba3b/score.png) |
| LiveCodeBench v6 | 48.0 all 175 / 46.2 Feb–May 2025 window (2 passes) | not published | model card (coding rows are DeepSWE, Terminal Bench, FrontierCode-AA and NL2Repo) |

What the card says:
- **Release:** 2026-12-04, Apache 2.0.
- **Size:** 35B total and 3B active parameters, plus a 20B n-gram embedding
  and a 2B MTP head; 1M context.
- **Thinking-mode sampling:** temperature 1.0, top_p 0.95, top_k 20, min_p 0,
  presence penalty 0 (Qwen3.6's card said 1.5). Our AIME, HMMT and GPQA runs
  use these.
- **Reasoning effort:** levels xhigh, high (the default), low and off. Which
  level the GPQA 86.9 used is not stated; we ran the default.
- **Output length:** recommends up to 262,144 tokens of reasoning. We cap
  every model at 81,920, and that cap costs Qwen4 most, though rerun with
  more room many of its long answers turn out wrong (see `../../../README.md`,
  "Qwen4 with more room").
- **Same chart, other models:** Qwen3.8-Flash-Next 91.7, Qwen3.8-27B 89.2,
  Inkling 2 Mini 86.9 on GPQA.
