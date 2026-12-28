# Theory and retrospective analyses

The proof sources in **lean/** cover reference verification and several simultaneous witnesses. **CPU_REPORT.md** describes semantic grouping, starting conditions, copying controls and CPU timings. **NOVELTY.md** is a historical literature note. The results of the subsequent validation are in **../validation/**.

Use Python 3.11 or newer and Lean 4.19.0 with Std. Run the following from the repository root, with assertions enabled. Use a working copy because some commands regenerate files in place.

~~~sh
python -B check_paper_counts.py
python -B research/lean/check.py
python -B research/analysis/audit.py analysis --out rerun/audit
python -B research/analysis/benchmark.py analysis --lean lean --rounds 3 --out rerun/timing
python -B research/semantic/export.py analysis/data/Quantifier_memory_revision.zip
python -B research/semantic/deduplicate.py analysis
python -B research/semantic/proofs.py analysis
python -B research/semantic/separate.py analysis
lean -j1 research/semantic/Merges.lean
lean -j1 research/semantic/Separate.lean
python -B research/check_holdout.py .
python -B research/validation/selftest.py
~~~

The two original ZIP packages here preserve the pre-generation snapshots. Their descriptions of work still to be done refer to the time of freezing. The full validation was completed later. Its protocol is byte-identical to the version in **validation/** within this directory. The primary answers and additional certificates are distributed in the sibling directory **../validation/**.

The main memory comparison includes 20 tests at 64 tokens. The historical archive also lists an exploratory family of 504 contrasts. The separate transfer sensitivity analysis here adjusts 244 nonempty contrasts. These adjustment families have different definitions and are not interchangeable.
