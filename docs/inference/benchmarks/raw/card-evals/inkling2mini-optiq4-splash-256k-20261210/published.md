# Published results: Inkling 2 Mini (OptiQ 4-bit)

Retrieved 2026-12-13. Our numbers are for the OptiQ mixed-precision 4-bit MLX
quantization (`mlx-community/Inkling-2-Mini-OptiQ-4bit`) at reasoning effort
xhigh, with the same settings as the plain 4-bit run
(`../inkling2mini-4bit-splash-256k-20261202`). The published ones are for the
full-precision model. Full comparison and audit: `../../../README.md`.

| benchmark | ours (avg pass@1) | plain 4-bit (ours) | published | source |
|---|---|---|---|---|
| AIME 2026 | 94.2 (4 passes) | 91.7 | not published | [Thinking Machines model card](https://www.thinkingmachines.ai/model-card/inkling-2-mini/) |
| HMMT Feb 2026 | 89.4 (4 passes) | 85.6 | not published | same |
| GPQA Diamond | 85.6 (2 passes) | 85.6 | 86.6 (model card); 86.9 in Qwen's Qwen4 chart | model card, [Qwen4 score chart](https://qianwen-res.oss-accelerate.aliyuncs.com/qwen4-35ba3b/score.png) |
| LiveCodeBench v6 | 61.7 all 175 / 61.5 Feb–May 2025 window (2 passes) | 58.0 / 57.3 | not published | model card |

The card facts are in `../inkling2mini-4bit-splash-256k-20261202/published.md`.
