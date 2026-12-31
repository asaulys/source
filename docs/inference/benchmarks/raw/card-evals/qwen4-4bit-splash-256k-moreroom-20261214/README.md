# Cut-off rerun of `qwen4-4bit-splash-256k-20261209`

This folder holds only the answers that `qwen4-4bit-splash-256k-20261209` cut off at its output
limit, rerun with more room (see `meta.jsonl` for the limit). Its rows are
not a full run. `summary.json` gives, per benchmark, the source run's score
(`original`) and the score with these rows replacing its cut-off ones
(`more_room`), as average pass@1 in percent, with the counts of cut-off,
rerun, recovered (now correct) and still cut-off answers.
