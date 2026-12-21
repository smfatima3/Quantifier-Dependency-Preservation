# Model generation and provenance

To verify the paper without new model calls, follow [the CPU reproduction guide](../analysis/README.md). The [analysis data](../analysis/data/) contain the archived calls, corrected four-model run, original proof files and source-level outcomes.

The folders here expose selected source files for inspection. For a fresh run, use the corresponding archive with its assets and environment instructions. Model generation needs external model downloads and GPU access. The historical launchers and hosted service settings may need updates.

## Follow the four model runs

| Model | Source to inspect | Provenance |
| --- | --- | --- |
| Qwen2.5-Coder-7B-Instruct | [run_model.py](qwen/run_model.py) and [record encoders](qwen/encoders.py) | The five Qwen modules match the code cells in the [original Colab input package](archives/quantifier_colab_inputs.zip). It includes the task bank, calibration examples, selector weights and Mathlib provenance. The historical notebook also has a StepFun stage, which is outside the paper. |
| InternLM2-Math-Plus-7B | [worker.py](internlm/worker.py) and [prompts](internlm/study.py) | Copied from the code directory of the [larger two-model run](../analysis/data/quantifier-L4-0ea8b6a3e798-complete.zip). This run reuses Qwen outputs. |
| DeepSeek-Math-7B-Instruct | [worker.py](deepseek/worker.py) and [prompts](deepseek/study.py) | The [original matched run](archives/math4-L4-0cae14527c78-complete.zip) retains the two earlier models and adds DeepSeek and an initial Rho run. The corrected Rho grader requires this exact archive. |
| Rho-Math-7B-v0.1 | [stopping rule](rho/stage/stop_rules.py), [inference](rho/space/app.py) and [grader](rho/grader/grade_corrected.py) | The [rerun kit](archives/RhoMath_HF_CPU_ZeroGPU.zip) stops generated answers at repeated prompt headers. Its frozen kit identifier matches the [corrected run](../analysis/data/math4-rho-corrected-2ee266b403e2.zip) used in the paper. |

## Which numbers to use

Use the corrected archive’s **run** directory for the four-model comparison. Its **original** directory preserves earlier Rho output for the stopping-rule audit. The larger two-model evaluation overlaps the matched sources. Count each source once within a comparison.

The three ZIPs in [archives](archives/) retain their original bytes. Each includes a checksum manifest. To verify the ZIP files themselves, run the following from the generation directory on a system with GNU coreutils.

    sha256sum -c SHA256SUMS

The Rho kit includes code to create a private Hugging Face Space and request GPU time. Review its README and current service terms before deployment. No account credentials or model weights for the four language models are included.
