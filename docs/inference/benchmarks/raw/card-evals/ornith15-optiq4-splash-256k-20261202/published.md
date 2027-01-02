# Published results: Ornith-1.5-35B-A3B

Retrieved 2026-12-09. Our numbers are for the 4-bit MLX quantization
(`mlx-community/Ornith-1.5-35B-A3B-OptiQ-4bit`); the published ones are for the
full-precision model. Full comparison and audit: `../../../README.md`.

| benchmark | ours (avg pass@1) | published | source |
|---|---|---|---|
| AIME 2026 | 92.5 (4 passes) | not published ("coming soon" on BenchLM) | [Ornith model card](https://huggingface.co/ornith-ai/Ornith-1.5-35B), [BenchLM](https://benchlm.ai/md/compare/mai-thinking-1-vs-ornith-1-5-35b-a3b.md) |
| HMMT Feb 2026 | 84.8 (4 passes) | not published ("coming soon" on BenchLM) | same |
| GPQA Diamond | 88.9 (2 passes) | 89.2 | [Ornith model card](https://huggingface.co/ornith-ai/Ornith-1.5-35B) |
| LiveCodeBench v6 | 66.9 all 175 / 63.7 Feb–May 2025 window (2 passes) | not published ("coming soon" on BenchLM) | same |

What the card says about its settings:
- **Runs:** "All results reported for Ornith-1.5 are averaged over five
  independent runs."
- **Sampling:** benchmarks reproduce with temperature 1.0. Recommended
  everyday settings are temperature 0.6, top_p 0.95, top_k 20.
- **Not stated:** the GPQA output limit.
- **Same table:** Ornith 1.0 scores 86.2 and Qwen3.6-35B-A3B 86 on GPQA Diamond.
- **Release:** no date on the card; the collection was updated in October 2026.

Secondary coverage: [MindStudio benchmark article](https://www.mindstudio.ai/blog/ornith-1-5-35b-a3b-benchmarks).
