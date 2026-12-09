# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Schnell–Ketzmerick–Eckardt’s generic three-mode Bose-selection bound for two power-law baths

## Original statement

    For a mode count $m\in\mathbb N$, write $I_m=\{i\in\mathbb N\mid i<m\}$ and $X_m=(\mathbb R^{I_m})^3$. Take energies $\varepsilon\in\mathbb R^{I_m}$ and coordinatewise positive coupling parameters $F,G\in\mathbb R^{I_m}$. Put
    $$
    f_i=\frac{F_i}{\sum_{j\in I_m}F_j},\qquad g_i=\frac{G_i}{\sum_{j\in I_m}G_j}.
    $$
    For a real exponent $d>0$, let $J_d(0)=0$ and $J_d(x)=x|x|^{d-1}$ for $x\ne 0$. Use opposite spectra $J_d$ and $-J_d$ for the two baths, so that the rate-asymmetry matrix is
    $$
    A_{ij}=J_d(\varepsilon_j-\varepsilon_i)(f_if_j-g_ig_j).
    $$
    A set $S\subseteq I_m$ is Bose-selected if there is a vector $w\in\mathbb R^{I_m}$ satisfying the following for every $i\in I_m$.
    $$
    \begin{aligned}
    i\in S &\implies w_i>0,\quad (Aw)_i=0,\\
    i\notin S &\implies w_i=0,\quad (Aw)_i<0.
    \end{aligned}
    $$
    Let $V_{d,m}\subseteq X_m$ consist of the triples $(\varepsilon,F,G)$ with positive coupling coordinates for which a Bose-selected set $S$ with $|S|\ge 4$ exists. Does $V_{d,m}$ have empty interior in $X_m$ for every $d>0$ and every $m\in\mathbb N$?

## Source or original work

    Alexander Schnell, Roland Ketzmerick, and André Eckardt, On the number of Bose-selected modes in driven-dissipative ideal Bose gases, Phys. Rev. E 97, 032136 (2018). DOI 10.1103/PhysRevE.97.032136. arXiv:1802.04088v2. §V, printed and PDF p. 11, the paragraph beginning “We expect that there is a generalization” and Eq. (55). The preceding genericity discussion concerns linear independence of the four vectors in Eq. (52). The two-bath model is on p. 10, Eqs. (49)–(50), and the selection criterion is on p. 3, Eq. (11).

## Definitions and assumptions

    The parameter space carries the usual product topology. The energies are arbitrary real numbers and may coincide. The coupling vectors describe rank-one projector weights after normalization. We set the common positive prefactor $2\pi/\hbar$ in Eq. (50) to one because positive scaling preserves the signs and zeros in Eq. (11). The selection conditions are homogeneous in $w$.
