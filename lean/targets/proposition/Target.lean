import Mathlib

/-- The ordinary Laplacian eigenvalues are ordered by decreasing value,
counted with multiplicity. Index `1` is the second entry in this order. -/
noncomputable def CazenaveConjecture5.secondLaplacianEigenvalue {n : ℕ}
    (G : SimpleGraph (Fin (n + 2))) [DecidableRel G.Adj] : ℝ :=
  (G.isHermitian_lapMatrix ℝ).eigenvalues₀
    (Fin.cast (Fintype.card_fin (n + 2)).symm (1 : Fin (n + 2)))

/-- Cazenave, arXiv:2611.03879v1, §7, Conjecture 5 (corpus entry 239534). -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (G : SimpleGraph (Fin (n + 2))) [DecidableRel G.Adj],
    G.Connected →
      CazenaveConjecture5.secondLaplacianEigenvalue G + ((G.adjMatrix ℝ).rank : ℝ) ≤
        2 * (G.edgeFinset.card : ℝ)
