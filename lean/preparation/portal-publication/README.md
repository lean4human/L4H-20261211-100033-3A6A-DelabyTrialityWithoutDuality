# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Delaby’s triality conjecture for symmetric and alternating groups

## Original statement

    For every integer $n\ge 10$ and each choice $G\in\{S_n,A_n\}$, there exists a rank-three incidence geometry $\Gamma=(X,\star,t)$ that is flag-transitive, residually connected and thin, admits a triality and has no duality, and whose group of type-preserving automorphisms satisfies $\operatorname{Aut}(\Gamma)\cong G$.

## Source or original work

    Rémi Delaby, Geometries admitting trialities for the symmetric and alternating groups, first arXiv version, July 2026. Conjecture Seven dot One is on printed page twenty-four. The opening of Section Seven gives the rank-three setting, and Section Two gives the definitions.

## Definitions and assumptions

    The groups $S_n$ and $A_n$ are the symmetric and alternating groups on $n$ letters. In the rank-three setting, the type map $t:X\to I$ takes values in a three-element set $I$, and $X$ is nonempty. The incidence relation $\star$ is reflexive and symmetric, and distinct incident elements have different types. A flag is a pairwise incident subset $F\subseteq X$, and a chamber is a flag of type set $I$. In an incidence geometry every maximal flag is a chamber, or equivalently here every flag is contained in a chamber.
    
    The residue of $F$ consists of the elements of $X\setminus F$ incident with every element of $F$, with induced incidence and type set $I\setminus t(F)$. Residual connectedness requires the incidence graph of every residue of rank at least two to be connected, including the residue of the empty flag. Graph edges join distinct incident elements. Thinness requires each flag of type $I\setminus\{i\}$, for any $i\in I$, to be contained in exactly two chambers.
    
    A correlation is a bijection of $X$ preserving incidence in both directions and inducing a permutation of $I$. A triality induces a single three-cycle on $I$, and a duality induces a single transposition on $I$. These conditions refer to the induced type permutation. The group $\operatorname{Aut}(\Gamma)$ consists of all correlations fixing each type. Flag transitivity means this group acts transitively on chambers.
