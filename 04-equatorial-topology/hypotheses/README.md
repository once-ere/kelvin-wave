# Hypothesis

A change of local phase and a nonuniform grid should leave the computed integer unchanged to within $10^{-11}$. Rust evaluates each oriented grid cell using inner products $\psi_a^\dagger\psi_b$ along its four successive edges. Their product cancels every arbitrary phase. The negative argument (angle) of that product approximates the enclosed curvature integral for the chosen convention. The code sums these angles and divides by $2\pi$.

[Inspect the mesh study](calculations/experiment.csv). It changes $\theta$ to $\theta+0.35\sin\theta$ and adds phase $7\sin(2\phi+3\theta)$ on grids with 6 to 96 polar intervals. This checks a numerical representation of the invariant. The physical correspondence used above remains a cited theorem.
