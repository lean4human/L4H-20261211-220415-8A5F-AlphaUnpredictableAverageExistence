# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Does every alpha unpredictable function have an average?

## Original statement

    Akhmet and Tilessov ask whether every alpha unpredictable function has an average. The remark leaves the convention unspecified. For each of the two ordinary Cesàro conventions, ask whether the displayed limit exists as a finite real number for every alpha unpredictable function $f:\mathbb R\to\mathbb R$.
    
    - The one-sided average is $\displaystyle\lim_{T\to+\infty}\frac{1}{T}\int_0^T f(t)\,dt$.
    - The symmetric average is $\displaystyle\lim_{T\to+\infty}\frac{1}{2T}\int_{-T}^T f(t)\,dt$.
    
    The formal target asserts that at least one of these two universal statements holds.

## Source or original work

    Marat Akhmet and Nurlan Tilessov, Integral of an Alpha Unpredictable Function, Mathematics, volume 14, issue 18, article 3391, 2026. Section Three, Remark One, page seven. Definitions One and Two are on page two.

## Definitions and assumptions

    An alpha unpredictable function $f:\mathbb R\to\mathbb R$ is bounded and uniformly continuous. There are two strictly increasing real sequences $(q_n)$ and $(s_n)$ tending to $+\infty$, and constants $\varepsilon_0>0$ and $\delta>0$. The functions $t\mapsto f(t+q_n)$ converge uniformly to $f$ on every bounded interval. For that same return sequence $(q_n)$, the displayed condition in Definition Two requires
    $$
    |f(t+q_n)-f(t)|>\varepsilon_0
    \qquad\text{for every } n\in\mathbb N \text{ and } t\in[s_n,s_n+\delta].
    $$
