# Adjacent divisor ratios · 相邻约数比的定量局部极限定理

**What is the frequency of a prescribed ratio of divisor counts?** Fix coprime positive odd integers $a,b$. Put $U=\log\log X$ and let $\tau$ count positive divisors. The [Lean theorem](lean/Results.lean) holds at every sufficiently large real cutoff $X$, uniformly over **all** integer exponents $m$.

$$
\frac{1}{X}\#\left\{1\le n\le X:\frac{\tau(n+1)}{\tau(n)}=2^m\frac ab\right\}
=c_{a,b}\frac{\exp(-m^2/(4U))}{2\sqrt{\pi U}}+O_{a,b}(U^{-5/8}).
$$

**相邻两数的约数个数恰好成指定比例的频率是多少？** 固定互素正奇数 $a,b$，每个充分大的实数截点 $X$ 上，上式对所有整数 $m$ 一致成立。$a=b=1,m=0$ 给出约数个数相等的情形。常数随奇数部分变化。

The same positive $c_{a,b}$ equals both the density of $b\,\mathrm{odd}(\tau(n+1))=a\,\mathrm{odd}(\tau(n))$ and the probability of the corresponding prime model, where $\mathrm{odd}$ removes all factors of two. In the window $m^2/(4U)\le(1/8-\delta)\log U$ with $0<\delta<1/8$, the relative error is $O_{a,b}(U^{-\delta})$. Outside this window the displayed absolute bound still holds.

[概率常数与合并结论](lean/Constant.lean)把正系数同时认定为上面奇数部分事件的自然密度和素数模型概率。在上述中心窗内有相对误差界，窗外只承诺绝对误差界。这里不要求 $a,b$ 随 $X$ 增长时仍有统一误差。

## Proof route · 证明入口

* [Chinese manuscript](papers/adjacent-divisor-ratio.zh.md) and [application modules](lean/Item1). The odd parts select the arithmetic weight. A lattice local limit theorem handles the remaining power of two.
* `ElliottItem1.adjacent_divisor_ratio_unconditional` and `adjacent_divisor_ratio_central_unconditional` apply the four discharged inputs. `ElliottItem1.adjacent_divisor_ratio_with_probability` identifies the coefficient in both conclusions.
* [Tao–Teräväinen, §4.5](https://arxiv.org/abs/2512.01739v2) treated the uniform exponent on a set of good scales. [Ringer, Cor. 4.7](https://hexagonmath.org/pdf/2612.01141v1#page=27) treats fixed ratios. The scope here combines all sufficiently large cutoffs and a uniform integer exponent. [Erdős #946](https://www.erdosproblems.com/946) and [#964](https://www.erdosproblems.com/964) concern earlier, weaker questions.

## Provenance · 来源

[lXiaoSel1](https://github.com/lXiaoSel1/two-point-local-limit-notes/tree/598e10eeda73b06aba70b5e33b9f24559de9fd4d) published the application manuscripts by 2026-12-11 05:50 UTC. The joint [Goldbach-Proofs integration](https://github.com/Goldbach-Proofs/two-point-local-limit-notes/commit/77808b9c2e9059f106b15d7fb638f53d0da4db10) was pushed at 2026-12-12 13:10:52 UTC. This focused edition adapts the [pinned integration](https://github.com/Goldbach-Proofs/two-point-local-limit-notes/tree/da4a4ce6d9eb74be5c6d1ab08d2b23403bc42d86). Its four analytic hypotheses are supplied by [proved declarations](https://github.com/Visio-Vanitas/all-scales-eps-elliott/blob/c0eb4c84dda75f7c2baaa7927cfa5b72f695a960/lean/AllScalesEPSElliott/Community/AllDischargedInputs.lean). The community application lemmas are credited separately to Hengbote and nero-oss in [CREDITS.md](CREDITS.md).

本仓把原合卷中的这条结论单独整理出来。原稿与证明作者保留署名。四项解析输入均有证明，终点定理没有留下待传入的解析假设。中英文说明与源码按同一口径给出。这里不主张重新取得优先权。

The dependency map contains 349 project modules apart from the entry and audit files. The download script verifies 335 pinned external sources against SHA-256 before writing them. The external sources retain their original terms.

## Verification and citation · 复核与引用

Lean 4.36.0 · [Mathlib fc4f59e5](https://github.com/leanprover-community/mathlib4/tree/fc4f59e577feb1a4956671bc04ac18aaaf8cd842). Use an isolated checkout with Lean installed through elan. The project pins the dependencies in [lake-manifest.json](lake-manifest.json).

~~~sh
python scripts/fetch.py
python scripts/fetch.py --check
lake exe cache get
lake build
lake env lean --trust=0 -s65536 Audit.lean
~~~

[Audit.lean](Audit.lean) imports the result separately. [Verification record](verification.json) lists the tested files, source hashes, exit codes and inferred axioms. Each recorded declaration uses only `propext`, `Classical.choice` and `Quot.sound`. The tests used the pinned local Mathlib build. For this edition the application entry and audit were compiled anew, with the reachable dependencies reused after matching both their source and compiled object hashes. These records cover the formal statements. Human peer review and global priority are separate questions.

[贡献与上游来源](CREDITS.md) · [逐模块来源](sources.json) · [文件哈希](SHA256SUMS)。引用时请注明证明作者、本文对应的定理名和所用 Git 提交。独立导入审计只记录列出的声明，三条标准公理以外未见额外公理。
