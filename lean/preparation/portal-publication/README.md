# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Maximal mutual correlation bounds the square root of two-qubit geometric discord

## Original statement

    Prove that every two-qubit density matrix $\rho$ satisfies $\sqrt{D_G^A(\rho)}\le C_M(\rho)$.

## Source or original work

    Marek Gwóźdź and Lech Jakóbczyk, Spontaneous emission can locally create quantum discord out of classical correlations. arXiv:1306.0130v2, § II, p. 3, first inequality of Eq. (II.23) and the paragraph immediately below it.

## Definitions and assumptions

    Let $\rho$ be any positive semidefinite, trace-one operator on $\mathbb C^2_A\otimes\mathbb C^2_B$. For an orthonormal basis $(u_0,u_1)$ of the first factor $A$, put $P_k=u_ku_k^\dagger$ and define
    $$
    \mathcal P_A(\rho)=\sum_{k=0}^{1}(P_k\otimes I)\rho(P_k\otimes I).
    $$
    The normalized one-sided geometric discord is $D_G^A(\rho)=2\min_{\mathcal P_A}\|\rho-\mathcal P_A(\rho)\|_{\mathrm{HS}}^2$, minimized over all such bases, with $\|M\|_{\mathrm{HS}}^2=\operatorname{tr}(M^\dagger M)$. Write $\omega_\rho(X)=\operatorname{tr}(\rho X)$. The maximal mutual correlation is
    $$
    C_M(\rho)=\sup_{\|a\|_{\mathrm{op}}=\|b\|_{\mathrm{op}}=1}
    \bigl|\omega_\rho(a\otimes b)-\omega_\rho(a\otimes I)\omega_\rho(I\otimes b)\bigr|,
    $$
    where $a$ and $b$ range over complex $2\times 2$ matrices acting on $A$ and $B$, respectively.
