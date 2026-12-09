# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Geiger–Kedem Conjecture 1 on Phase Independence of Spin-1 Spin Entropy

## Original statement

    For the pure spin-$1$ state in Eq. (15), suppress the common phase $e^{i\varphi_y}$. In the $S_z$ eigenbasis ordered by $m=1,0,-1$, the amplitudes are $\sin\theta_\alpha\cos\theta_\beta\,e^{i\varphi_x}$, $\cos\theta_\alpha$, and $\sin\theta_\alpha\sin\theta_\beta\,e^{i\varphi_z}$. The polarization-angle density in Proposition 2 is
    
    $$
    \rho_1(\phi)=\frac{1}{2\pi}\left|
       \sin\theta_\alpha\cos\theta_\beta\,e^{i(\varphi_x+2\phi)}
       +\cos\theta_\alpha\,e^{i\phi}
       +\sin\theta_\alpha\sin\theta_\beta\,e^{i(\varphi_z-2\phi)}
    \right|^2.
    $$
    
    With $H(p)=-p\ln p-(1-p)\ln(1-p)$, the spin entropy in Eq. (17) is
    
    $$
    S_1(\theta_\alpha,\theta_\beta,\varphi_x,\varphi_z)=
    -\int_0^{2\pi}\rho_1(\phi)\ln\rho_1(\phi)\,d\phi
    +H(\cos^2\theta_\alpha)+\sin^2\theta_\alpha\,H(\cos^2\theta_\beta).
    $$
    
    For every $\theta_\alpha,\theta_\beta\in[0,\pi/2]$ and every $\varphi_x,\varphi_z\in[0,2\pi)$, does Eq. (17) equal its zero-phase specialization in Eq. (18)? Equivalently, does the following equality always hold?
    
    $$
    S_1(\theta_\alpha,\theta_\beta,\varphi_x,\varphi_z)
    = S_1(\theta_\alpha,\theta_\beta,0,0).
    $$

## Source or original work

    Davi Geiger and Zvi M. Kedem, Spin-Entropy, arXiv:2111.11605v3 (1 June 2022). Spin-Entropy for One Particle, “Spin 1,” Conjecture 1 and Eq. (18), p. 20. The spin-1 state and its parameter ranges are in Eq. (15), p. 19. Proposition 2 and its density are on pp. 19–20. The density in Eq. (18) is displayed on p. 21.

## Definitions and assumptions

    The angles satisfy $\theta_\alpha,\theta_\beta\in[0,\pi/2]$, and the relative phases satisfy $\varphi_x,\varphi_z\in[0,2\pi)$. The pure state is expressed in the $S_z$ eigenbasis for a fixed $z$ axis. Logarithms are natural, with $0\ln 0=0$.
