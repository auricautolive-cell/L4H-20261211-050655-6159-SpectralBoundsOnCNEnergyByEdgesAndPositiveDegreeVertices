import Mathlib

open Classical in
/-- Source: CN matrix $\mathrm{CN}(H)=A^2-D$ and energy $E_{CN}(H)=\sum_i|\lambda_i(\mathrm{CN}(H))|$
(eigenvalues of the real symmetric matrix, with multiplicity). -/
noncomputable def cnEnergy {V : Type} [Fintype V] (G : SimpleGraph V) : ℝ :=
  if h : ((G.adjMatrix ℝ) ^ 2 - G.degMatrix ℝ).IsHermitian then ∑ i, |h.eigenvalues i| else 0

open Classical in
def wishpool_target_prop : Prop :=
  ∀ (V : Type) [Fintype V] (G : SimpleGraph V),
    cnEnergy G ≤ 4 * (G.edgeFinset.card : ℝ) ∧
    cnEnergy G ≤ 2 * ∑ v, max ((G.degree v : ℝ) - 1) 0 ∧
    2 * ∑ v, max ((G.degree v : ℝ) - 1) 0
      = 4 * (G.edgeFinset.card : ℝ) - 2 * ((Finset.univ.filter (fun v => 0 < G.degree v)).card : ℝ) ∧
    (cnEnergy G = 4 * (G.edgeFinset.card : ℝ) ↔ G.edgeFinset.card = 0)
