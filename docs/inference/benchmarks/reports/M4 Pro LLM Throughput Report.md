Benchmark report · Apple M4 Pro, 20-core GPU, 48 GB · Nov 26 – Dec 2, 2026

# Local LLM throughput: Qwen3.6, Ornith 1.5 and Inkling 2 Mini

Four tests across two engines (mlx-serve and Splash with DFlash2 draft models). Every figure on this page comes from the recorded run data. Test 4 (long agent sessions) was added on Dec 2.

**\~2×**Splash vs mlx-serve generation speed, same Ornith files (98–119 vs 48–66 tok/s)

**163 tok/s**Fastest result: Qwen3.6 on short coding prompts

**286 / 287**Recall checks answered correctly across all three models, in agent sessions growing to 231K–248K tokens (Test 4)

**8% free**Lowest free memory in any run: Inkling, 4 long sessions at once (Test 4). Tests 1–3, at the 64K cap, kept at least 36% free.

## 1. Overall summary

Splash 1.7.3 with DFlash2 draft models is the fastest way to serve these models on this Mac. With the same Ornith model files, it generated output about twice as fast as mlx-serve (98–119 against 48–66 tokens/s) at similar memory use. On short coding prompts, the setup Splash publishes its own numbers for, Qwen3.6 was fastest (163 tokens/s), then Ornith 1.5 (136), then Inkling 2 Mini (85–91).

Reproduced Inkling 2 Mini's published speed reproduces once the hardware difference is accounted for. Splash's Qwen3.6 figure of 210 tokens/s on an M5 Pro puts this M4 Pro at about 78% of that machine, which predicts about 88 tokens/s for Inkling from its published 113. We measured 85 with the GGUF file and 91 with the MLX file. The first test's lower Inkling numbers (46–65 tokens/s) came from the workload: long prompts asking for summaries, with default sampling.

The ranking depends on the kind of work. On long prompts, Ornith and Qwen3.6 ran at the same speed and Inkling read prompts at under half their speed. On short coding prompts, Qwen3.6 pulled about 20% ahead of Ornith, because Splash uses Qwen3.6's draft model for Ornith and it accepts fewer of the draft's guesses. Tests 1–3 kept at least 36% of memory free, under the 64K context cap added after an earlier out-of-memory crash. **Recommendation:** Splash, with Qwen3.6 for speed or Ornith if its reported coding advantage (SWE-bench 79 against 73.4, third-party figures) matters more than the speed.

Long sessions hold up Test 4 ran simulated coding-agent sessions to about 235K tokens at the 256K context limit, one at a time and four at once. All three models recalled planted facts and early file details almost perfectly (286 of 287 checks), with no errors or crashes. Free memory fell to 8–12% with four sessions, and swap did not grow. The models differ in two ways. **Qwen3.6 often ignored a standing formatting rule** (kept in 57% of replies, against 100% for Ornith and Inkling). And at depth, every model waits about a minute before answering each new file when running alone, and 1½ minutes with four sessions at once.

## 2. Test configuration and parameters

### Common to Tests 1–3

Test 4 used a different context cap and concurrency; its setup is in section 5.

| Hardware | Apple M4 Pro, 20-core GPU, 48 GB unified memory · macOS 27 |
| --- | --- |
| Context cap | 64K tokens (65,536) in every test |
| Vision | Off (`--no-vision` / `--language-only`) |
| Concurrency | One request at a time |
| Timing | Measured by the client from the streamed reply. Wait for first token = request sent → first token, reasoning included. Generation speed = (output tokens − 1) ÷ (last token − first token). Test 1 uses mlx-serve's server-log figures instead. |

### Model files

| Model | File | Size | Draft model (Splash) |
| --- | --- | --- | --- |
| Qwen3.6 35B-A3B | `mlx-community/Qwen3.6-35B-A3B-OptiQ-4bit` | 21.4 GB | `incoai/Qwen3.6-35B-A3B-DFlash2`, picked automatically |
| Ornith 1.5 35B-A3B | `mlx-community/Ornith-1.5-35B-A3B-OptiQ-4bit` | 20.6 GB | `incoai/Qwen3.6-35B-A3B-DFlash2`, picked automatically (no Ornith draft model exists) |
| Inkling 2 Mini (MLX) | `mlx-community/Inkling-2-Mini-4bit` | 16.1 GB | `incoai/Inkling-2-Mini-DFlash2` |
| Inkling 2 Mini (GGUF) | `unsloth/Inkling-2-Mini-GGUF:UD-Q4_K_M` | not recorded | `incoai/Inkling-2-Mini-DFlash2` |

### Per-test parameters

|  | Test 1: mlx-serve baseline | Test 2: Splash, long context | Test 3: Splash, short coding |
| --- | --- | --- | --- |
| When | Nov 26 | Nov 27 | Nov 27 |
| Engine | mlx-serve 26.11.1 (MLX 0.32.3) | Splash 1.7.3 (Homebrew) | Splash 1.7.3 |
| Models | Ornith | Ornith, Inkling MLX, Qwen3.6 | Inkling GGUF, Inkling MLX, Qwen3.6, Ornith |
| Server flags | `--ctx-size 65536 --kv-quant 8 --mtp --no-vision --max-resident-models 1` | `--max-context 64K --language-only` | Test 2 flags + `--default-reasoning-effort medium` |
| Speed-up methods | Prompt lookup (on by default); the MTP flag had no effect because Ornith's files have no MTP weights | DFlash2 draft model | DFlash2 draft model |
| Context cache | 8-bit | 8-bit (Splash default) | 8-bit |
| Prompts | vLLM source + a question: 26 / 4,847 / 27,118 / 55,502 tokens | vLLM source text, \~5k / 20k / 50k tokens; a random first line prevents cache reuse | 5 short coding tasks (48–66 tokens): LRU cache, expression parser, Rust CSV tool, SQL schema, React hook |
| Output cap | 600 / 800 / 1,000 / 1,000 | 1,024 tokens | 1,024 and 256 tokens |
| Sampling | Model defaults | Model defaults | Temperature 0 |
| Reasoning | Model default (on) | Splash default (not set, not checked) | Medium |
| Runs | 1 per size | 2 per size | 3 per prompt per output cap |
| Memory | Sampled every second | Sampled every second | Not sampled (one reading: 43% free after the GGUF run) |

## 3. Detailed results summary

### Short coding prompts (Test 3)

Generation speed in tok/s, 1,024-token answers, average across 5 prompts

Inkling MLX Inkling GGUF (striped)

### Speed as prompts get longer (Tests 1 and 2)

Generation speed in tok/s against prompt length in tokens

Qwen3.6 · Splash Ornith · Splash Inkling MLX · Splash Ornith · mlx-serve

Generation speed in tok/s; Tests 2 and 3 are averages. Bold marks the best in each column.

| Engine · model | Short coding, 1,024 out | Short coding, 256 out | \~5k prompt | \~20k prompt | \~50k prompt | First token at \~50k | Peak wired |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Splash · Qwen3.6 | 163.1 | 159.4 | 123.3 | 103.7 | 87.8 | 67.1 s | 27.0 GB |
| Splash · Ornith 1.5 | 135.6 | 131.0 | 118.6 | 104.2 | 97.8 | 67.2 s | 27.8 GB |
| Splash · Inkling 2 Mini (MLX) | 91.2 | 78.4 | 64.0 | 54.8 | 47.7 | 124.3 s (61k tokens) | 24.7 GB |
| Splash · Inkling 2 Mini (GGUF) | 84.8 | 74.4 | not tested | not tested | not tested | not tested | not measured |
| mlx-serve · Ornith 1.5 | not tested | not tested | 65.6 (4.8k) | 52.6 (27k) | 48.0 (55k) | not measured | 26.4 GB |

### Draft-model acceptance

The share of guessed tokens the main model kept, cumulative per server session, warm-up included.

| Model | Test 2 | Test 3 |
| --- | --- | --- |
| Qwen3.6 | 42.4% | 52.2% |
| Ornith 1.5 | not recorded | 42.1% |
| Inkling 2 Mini (MLX) | 41.5% | 55.1% |
| Inkling 2 Mini (GGUF) | not tested | 49.7% |

### What the numbers show

- **Engine:** Splash roughly doubles Ornith's generation speed over mlx-serve at the same prompt sizes: 118.6 against 65.6 tok/s near 5k, and 97.8 against 48.0 near 50k.
- **Workload:** short coding prompts with temperature 0 suit the draft models best. Acceptance rose by 10–14 points for Qwen3.6 and Inkling, and every model ran faster than on long prompts.
- **Ornith against Qwen3.6:** tied on long prompts. On short coding prompts Ornith trails by about 17% (135.6 against 163.1), consistent with its lower acceptance (42.1% against 52.2%), because Splash borrows Qwen3.6's draft model for it.
- **Inkling:** the slowest model in every test. The gap to Ornith is about 1.5× on short coding and about 2× on long prompts. On long prompts it processes prompts at half the speed (493–627 against 721–1,138 tok/s), and its tokenizer produces 14–26% more tokens for the same text. Its first token on short prompts takes 0.24–0.28 s, against 0.09–0.10 s for the others.
- **Inkling file format:** the MLX file was 6–8% faster than the GGUF file on short coding, matching the unofficial M1 Max port's finding (73.1 against 68.5 tok/s).
- **Reproduction:** Qwen3.6 at 163.1 here against Splash's published 210 on a 16-core M5 Pro is a 0.777 ratio. Applied to Inkling's published 113 on the same M5 Pro, that predicts 87.8 tok/s, against 84.8 (GGUF) and 91.2 (MLX) measured.
- **Memory:** in all sampled runs of Tests 1–3, free memory never fell below 36% and nothing went to swap. Before that crash, mlx-serve had been allowed to wire up to 38 GB and reported about 2.8 GB available for new requests.

## 4. Per-test report

### Test 1: mlx-serve baseline (Ornith 1.5)

Purpose: confirm the new memory limits (64K context cap and 8-bit context cache) after an earlier out-of-memory crash, and get a speed baseline.

| Prompt tokens | Output tokens | Prompt speed | Generation speed | Lowest free memory | Peak wired |
| --- | --- | --- | --- | --- | --- |
| 26 | 50 | not recorded | not recorded | 48% | 23.6 GB |
| 4,847 | 191 | 928 tok/s | 65.6 tok/s | 45% | 24.9 GB |
| 27,118 | 471 | 747 tok/s | 52.6 tok/s | 44% | 25.2 GB |
| 55,502 (27,087 cached) | 1,000 (hit cap) | 462 tok/s\* | 48.0 tok/s | 42% | 26.4 GB |

- \*Mixes cached and newly read tokens; not comparable with the other rows.
- Context added little memory: 26 → 55k tokens raised peak wired memory by only about 2.8 GB.
- The 4.8k and 27k runs produced short replies (191 and 471 tokens), so their generation speeds rest on few tokens.

### Test 2: Splash, long context (5k / 20k / 50k)

Purpose: compare engines and models on long prompts, the shape of agent sessions. Values are run 1 / run 2.

| Model | Target | Prompt tokens | Wait for first token | Prompt speed (tok/s) | Generation speed (tok/s) |
| --- | --- | --- | --- | --- | --- |
| Ornith | 5k | 5,390 / 5,386 | 4.75 / 4.72 s | 1,136 / 1,141 | 121.8 / 115.3 |
| Ornith | 20k | 20,444 / 20,446 | 21.42 / 21.43 s | 955 / 954 | 108.1 / 100.2 |
| Ornith | 50k | 48,461 / 48,461 | 67.23 / 67.20 s | 721 / 721 | 103.9 / 91.6 |
| Inkling (MLX) | 5k | 6,131 / 6,130 | 9.79 / 9.77 s | 627 / 628 | 62.8 / 65.1 |
| Inkling (MLX) | 20k | 24,937 / 24,936 | 44.31 / 43.56 s | 563 / 573 | 54.7 / 54.8 |
| Inkling (MLX) | 50k | 61,281 / 61,281 | 124.32 / 124.33 s | 493 / 493 | 49.3 / 46.1 |
| Qwen3.6 | 5k | 5,387 / 5,390 | 4.73 / 4.82 s | 1,139 / 1,118 | 121.4 / 125.1 |
| Qwen3.6 | 20k | 20,445 / 20,445 | 21.41 / 21.39 s | 955 / 956 | 101.6 / 105.8 |
| Qwen3.6 | 50k | 48,458 / 48,461 | 66.96 / 67.27 s | 724 / 720 | 89.2 / 86.3 |

| Model | Lowest free memory | Peak wired | Peak compressed |
| --- | --- | --- | --- |
| Ornith | 36% | 27.8 GB | 2.4 GB |
| Inkling (MLX) | 43% | 24.7 GB | 1.9 GB |
| Qwen3.6 | 39% | 27.0 GB | 1.8 GB |

- Prompt speed and wait for first token are very consistent between runs (within 2%). Generation speed varies more, up to 12% between runs, because draft acceptance depends on what the model writes.
- No prompt tokens were reused from cache in any run.
- Inkling's "50k" prompt came to 61,281 tokens because of its tokenizer, close to the 64K cap.
- Splash's context cache pages for Inkling were about 9× larger than Ornith's (3,168 KB against 336 KB per page). Test 4 showed this applies only to a short recent window; see section 5.

### Test 3: Splash, short coding prompts (reproduction method)

Purpose: reproduce Splash's published Inkling 2 Mini result using Splash's own method (short coding prompts, temperature 0, medium reasoning), with Qwen3.6 as a hardware control. Average of 3 runs per prompt in tok/s, range in brackets.

| Prompt | Out | Qwen3.6 | Ornith | Inkling (MLX) | Inkling (GGUF) |
| --- | --- | --- | --- | --- | --- |
| LRU cache (Python) | 1,024 | 176.1 (148–205) | 144.4 (131–153) | 88.3 (80–100) | 88.6 (86–94) |
| Expression parser (Python) | 1,024 | 172.9 (170–175) | 137.2 (135–139) | 111.4 (108–118) | 103.6 (101–107) |
| CSV tool (Rust) | 1,024 | 150.1 (147–154) | 137.7 (122–153) | 81.9 (81–83) | 71.0 (69–74) |
| Library schema (SQL) | 1,024 | 167.4 (163–177) | 139.3 (133–144) | 90.4 (85–98) | 85.8 (85–86) |
| Debounced search hook (TypeScript) | 1,024 | 151.0 (145–158) | 120.8 (113–131) | 86.8 (81–93) | 78.3 (72–82) |
| Average across prompts | 1,024 | 163.1 | 135.6 | 91.2 | 84.8 |
| LRU cache | 256 | 160.4 | 132.2 | 78.3 | 67.7 |
| Expression parser | 256 | 167.1 | 143.4 | 90.2 | 91.7 |
| CSV tool | 256 | 160.2 | 130.6 | 69.3 | 63.0 |
| Library schema | 256 | 166.2 | 122.6 | 83.6 | 83.9 |
| Debounced search hook | 256 | 144.1 | 127.2 | 72.1 | 69.5 |
| Average across prompts | 256 | 159.4 | 131.0 | 78.4 | 74.4 |
| Wait for first token | all | 0.09–0.10 s | 0.09–0.10 s | 0.23–0.28 s | 0.24–0.27 s |

- Averages across prompts are geometric means of the per-prompt means. Every run produced the full output cap, so every speed covers the whole answer.
- Short answers penalize Inkling: it ran 10–16% slower with 256-token answers than with 1,024-token ones. Qwen3.6 and Ornith changed by only 2–3%.
- Content changes speed: the parser prompt was consistently Inkling's fastest and the Rust prompt its slowest, a 1.4× spread.
- **Reproduction verdict: reproduced.** Measured 84.8–91.2 tok/s against \~87.8 predicted from Splash's published figures. Splash's 68–79 tok/s for Inkling on a 24 GB M6 (256-token answers, smaller file) is also close to our 74–78 at 256 tokens.

## 5. Long agent sessions (Test 4)

Purpose: test coherence and stability in long, tool-using coding sessions, the conditions of the earlier out-of-memory crash that Tests 1–3 did not cover. Each session imitates a coding-agent session and grows to about 230K tokens. Each model ran one session alone (phase A), then four at once (phase B). No benchmark publishes long-context scores for these models, so the models are compared with each other, not with a published figure.

### Setup

| When | Ornith and Inkling: Dec 1 · Qwen3.6: Dec 1–2 |
| --- | --- |
| Engine and flags | Splash 1.7.3, `--max-context 256K --language-only --offline`; no `--max-memory`, so Splash's automatic 39.13 GB memory budget |
| Session shape | System prompt plus three read-only tools over the vLLM repository (`read_file`, `grep`, `list_dir`). Each turn asks the model to read one vLLM source file (12–60 KB) and write a review note of at most 150 words; the model calls the tools itself. Earlier turns stay in context, so Splash reuses its cache and processes only the new input. |
| Length | Files are added until the prompt passes 230K tokens; sessions ended at 231K–248K tokens |
| Recall checks | 8 random project facts (codename, port, ticket number and so on) are given in the first message. About every 20K tokens of growth, the session asks one fact, alternating with the name of the first class or function in a file read in the first third of the session. At the end all 8 facts are asked again at full depth. A check counts as correct if the expected value appears in the reply. |
| Standing rule | The system prompt requires every reply to end with the line `-- end of reply --`; every final reply is checked |
| Phases | A: 1 session alone · B: 4 sessions at once (Splash's default of 4 concurrent requests) |
| Same for all models | One random seed: session *n* reads the same files and gets the same facts for every model. 16,384-token output cap per reply. Splash's default sampling (each model family's published values), thinking on. |
| Memory | Sampled every second (free %, wired, compressed, swap); Splash's own pressure reading recorded with every request |

### Coherence results

| Measure | Ornith 1.5 | Inkling 2 Mini | Qwen3.6 |
| --- | --- | --- | --- |
| Recall checks correct, A / B | 19/19 · 77/77 | 19/19 · 77/77 | 19/19 · 75/76 |
| Recall checks at 192K+ tokens | 52/52 | 53/53 | 51/51 |
| Recall checks, total | 96/96 | 96/96 | 94/95 |
| Replies ending with the required line | 214/215 | 207/207 | 123/217 (57%) |
| Replies with no answer | 0 | 1 | 0 |
| Errors | 0 | 0 | 0 |
| Largest context, A / B | 235K · 231–248K | 237K · 235–247K | 235K · 233–238K |
| Files read, A / B | 23 · 92 | 21 · 86 | 21 · 96 |
| Wall time, A / B | 24 · 92 min | 24 · 117 min | 35 · 150 min |

- **Recall held at every depth.** The one miss was Qwen3.6 at 168K tokens, asked for the first class in a file it had read early (`SweepServeArgs`). It answered "I don't recall the exact class name from that file" rather than inventing a name.
- **Qwen3.6 often dropped the standing rule, and the choice was set early in each session.** Turn by turn, its five sessions kept the line in 5/41, 0/42, 45/47, 30/44 and 43/43 replies. Two sessions dropped it from the first file note at about 11K tokens, so this is instruction-following, not long-context drift. One session slipped late, at about 200K+ tokens. Ornith and Inkling kept it in every reply. Twice, at about 130K and 139K tokens, Ornith also added a stray `ANSWER:` line (such as `ANSWER: (recall question pending)`) when no recall question had been asked.
- **Inkling's one empty reply was a reasoning runaway.** At only 17K tokens, it spent the whole 16,384-token output cap reasoning about one file and gave no note. It did not recur.
- **Inkling's tokenizer makes the same text longer.** It read 21 and 86 files to reach the target, against 21–23 and 92–96 for the others.

### Speed by context depth

Medians per request. Generation counts replies over 50 tokens. "Wait at 192K+" is the time to process a new file of 3,000+ tokens before the reply starts, once the session is past 192K tokens.

| Phase · model | Gen 0–64K | 64–128K | 128–192K | 192K+ | Input 0–64K | 192K+ | Wait at 192K+ |
| --- | --- | --- | --- | --- | --- | --- | --- |
| A · Ornith | 85.2 | 58.0 | 48.9 | 45.5 | 719 | 165 | 48 s |
| A · Inkling | 72.1 | 40.6 | 31.5 | 31.4 | 507 | 199 | 55 s |
| A · Qwen3.6 | 117.6 | 76.3 | 61.0 | 52.3 | 776 | 174 | 60 s |
| B · Ornith | 18.7 | 16.0 | 11.2 | 12.5 | 362 | 109 | 92 s |
| B · Inkling | 16.9 | 13.1 | 15.5 | 27.2 | 247 | 149 | 71 s |
| B · Qwen3.6 | 29.5 | 24.7 | 18.3 | 14.7 | 284 | 91 | 96 s |

- **Depth costs every model.** Running alone, generation fell to about half its 0–64K speed past 192K tokens, and processing new input fell to about a quarter. Each new file then takes about a minute before the reply starts.
- **Qwen3.6 stayed fastest at generating.** Inkling processed new input fastest at depth (199 tok/s alone), likely because Splash stores most of its context in smaller pages; see the memory notes below.
- **Four sessions share the machine rather than add to it.** Each session generated at roughly a quarter of its solo speed, and waits at depth grew to 71–96 s. All output tokens divided by wall time came to 19.5 → 20.0 tok/s for Ornith, 18.7 → 23.2 for Inkling and 13.1 → 17.4 for Qwen3.6, from one session to four. Phase-B per-request medians at 192K+ rest on few long replies and are noisy.
- **Draft acceptance**, A / B: Ornith 30.1% / 35.5%, Inkling 39.4% / 43.2%, Qwen3.6 35.9% / 39.3%. All are lower than on short coding prompts (Test 3).

### Memory

| Model (whole run, A + B) | Lowest free | Time at ≤ 13% free | Peak wired | Peak compressed | Swap used | Splash "warning" readings |
| --- | --- | --- | --- | --- | --- | --- |
| Ornith 1.5 | 12% | 7 s | 36.1 GB | 5.3 GB | 451 MB, flat | 41 of 337 |
| Inkling 2 Mini | 8% | 13 min (3 min ≤ 10%) | 37.9 GB | 5.5 GB | 451 MB, flat | 107 of 328 |
| Qwen3.6 | 12% | 16 min | 36.4 GB | 5.6 GB | 451 MB, flat | 38 of 333 |

- Splash plans its memory within a 39.13 GB budget: Apple's recommended GPU working set (40.20 GB) minus 1 GiB. That leaves about 12.4 GB of the 51.5 GB for macOS and apps in the worst case. Peak wired memory stayed inside it for all three models, nothing crashed, and swap never grew.
- Splash keeps the context cache of finished requests and grows it toward the budget, so memory filled with four long sessions whatever the context limit. Compressed memory rose from about 1.3 GB to 5–5.6 GB as macOS made room.
- Splash's own pressure reading moved between "normal" and "warning" during phase B for every model, never higher. No request waited for memory.
- **Inkling's context is cheaper than Test 2 suggested.** Its full cache pages cost about 99 KiB per token, but Splash keeps full pages only for a recent window (about 3,100 tokens) and stores older context in slim pages of about 16.5 KiB per token. Four sessions near 240K tokens therefore fit, though they ran memory the tightest of the three. This reading comes from Splash's `/status` memory plan; the field meanings are undocumented and inferred.

## 6. Limits

- **Speed only, apart from Test 4:** no answer quality was measured. Test 4 measured recall and rule-following, not the quality of the review notes. The SWE-bench figures are third-party, not measured here.
- **Stand-in prompts:** Test 3 used five prompts written for this test, not Splash's SPEED-Bench prompts.
- **Different Qwen3.6 file:** our Qwen3.6 is the OptiQ 4-bit build, not the `mlx-community/Qwen3.6-35B-A3B-4bit` file in Splash's published figure, so the 0.777 hardware ratio is approximate.
- **Few runs:** 2–3 runs per point. Generation speed varied by up to 12% between runs (up to 39% on the LRU prompt). Test 4 ran once per model, with 2–5 recall checks per depth range per session.
- **Missing measurements:** memory wasn't sampled in Test 3, Ornith's acceptance wasn't recorded in Test 2, and Test 2's reasoning setting (Splash's default) wasn't checked.
- **Simulated, not real, client sessions:** Test 4 imitates a coding agent with a scripted user and read-only tools. No real agent session was measured, and nothing edited files or ran commands.
- **Lenient recall scoring:** a Test 4 check passes if the expected value appears anywhere in the reply. One Ornith reply in an earlier 25K-token trial answered a missed question one turn late and still passed.

Published figures referenced: Splash [performance docs](https://github.com/incoai/splash/blob/main/docs/performance.md) and [release notes](https://github.com/incoai/splash/releases); [paperniuk/splash PR #95](https://github.com/paperniuk/splash/pull/95); [Inkling 2 Mini release](https://thinkingmachines.ai/news/inkling-2-mini/).