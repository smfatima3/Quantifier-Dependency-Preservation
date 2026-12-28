# Validation on five-input statements

The [two retrospective analyses](followup/README.md) check how often the fixed-role grammar applies and compare pairs of extra queries. Run `python -B validation/followup.py` at the root of a full checkout or the extracted anonymous supplement. Leave the original evidence ZIP intact for this command.

Read [the results](QDP128_Results.md) and [primary table](QDP128_Primary.csv). Download **QDP128_Results_and_Evidence.zip** to reproduce the completed study. Extract it into an empty directory. With Python 3.11 or newer and Lean 4.19.0 on PATH, run these commands inside the extracted directory.

~~~sh
python -B verify.py
python -B verify.py --lean
~~~

The full ZIP includes the four original model downloads, linked request records, prompts, exact case labels, probe answers, raw outputs, Lean certificates, deployed worker code, runtime versions and the notebook. It preserves all 1,024 responses. The smaller file ending in **-complete.zip** is the grader export without the companion analyses. These packages cover the same run.

A template distinguishes 128 designed cases by varying five permission bits and four matrix forms. The models share the cases. The strict reader gave 303 verdicts. The extra 13 verdicts from allowing surrounding prose and the separate first-paragraph analysis are sensitivity checks. New proof bodies were written after generation for CPU efficiency. The verifier checks the corresponding theorem statements and the archived output hashes.

To reproduce Figure 1, install ReportLab and run the following from the repository root.

~~~sh
python -B validation/draw_probes.py
~~~

The figure displays all seven strict coordinate misses. The CSV includes the leading zeros of bit words, which should be read as text. The Colab notebook is an alternative runner. The actual experiment used private ZeroGPU workers. No account or model download is required for offline analysis.
