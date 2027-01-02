# Published results: Inkling 2 Mini

Retrieved 2026-12-09. Our numbers are for the 4-bit MLX quantization
(`mlx-community/Inkling-2-Mini-4bit`) at reasoning effort xhigh; the published
ones are for the full-precision model. Full comparison and audit: `../../../README.md`.

| benchmark | ours (avg pass@1) | published | source |
|---|---|---|---|
| AIME 2026 | 91.7 (4 passes) | not published | [Thinking Machines model card](https://www.thinkingmachines.ai/model-card/inkling-2-mini/) |
| HMMT Feb 2026 | 85.6 (4 passes) | not published | same |
| GPQA Diamond | 85.6 (2 passes) | 86.6 (model card); 86.8 per Epoch AI | [model card](https://www.thinkingmachines.ai/model-card/inkling-2-mini/), [BenchLM](https://benchlm.ai/models/inkling-2-mini), [llmrun.dev](https://llmrun.dev/model/thinkingmachines-inkling-2-mini/benchmarks) |
| LiveCodeBench v6 | 58.0 all 175 / 57.3 Feb–May 2025 window (2 passes) | not published | model card (coding rows are SWE-bench and Terminal Bench only) |

What the card says:
- **Release:** 2026-11-20, Apache 2.0.
- **Size:** 26.4B total and 5.4B active parameters; up to 1M context.
- **Knowledge cutoff:** post-training knowledge up to 2026-09-26.
- **Not stated:** the reasoning effort, sampling and output limit behind
  the GPQA number.
- **Related models:** the Inkling flagship reports 97.1 on AIME 2026 and
  Inkling-Small reports 95.5. These are different models; see the
  [Inkling card](https://thinkingmachines.ai/model-card/inkling/) and the
  [Inkling-Small card](https://thinkingmachines.ai/model-card/inkling-small/).
