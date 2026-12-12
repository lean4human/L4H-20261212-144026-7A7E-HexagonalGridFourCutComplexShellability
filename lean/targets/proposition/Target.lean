import Mathlib

private abbrev chandrakarGridOffset (m n : ℕ) : ℕ := n + m * n

private abbrev chandrakarGridHalf (m n : ℕ) : ℕ := m + chandrakarGridOffset m n

/-- The four edge families, oriented from the smaller one-based label. -/
private def chandrakarForwardEdge (m n i j : ℕ) : Prop :=
  (1 ≤ i ∧ (i ≤ m ∨ chandrakarGridOffset m n + 1 ≤ i ∧ i ≤ chandrakarGridHalf m n) ∧
    j = i + chandrakarGridHalf m n) ∨
  (m + 1 ≤ i ∧ i ≤ chandrakarGridHalf m n ∧ j = i + chandrakarGridOffset m n) ∨
  (1 ≤ i ∧ i ≤ chandrakarGridHalf m n - 1 ∧ j = i + chandrakarGridHalf m n + 1) ∨
  (∃ t : Fin n, 1 ≤ t.val ∧ t.val * (m + 1) ≤ i ∧
    i ≤ t.val * (m + 1) + m - 1 ∧ j = i + chandrakarGridHalf m n + 2)

/-- The graph in Definition 2.1, with paper label v.val + 1 at vertex v. -/
def chandrakarHexagonalGrid (m n : ℕ) : SimpleGraph (Fin (2 * m + 2 * n + 2 * m * n)) where
  Adj u v :=
    chandrakarForwardEdge m n (u.val + 1) (v.val + 1) ∨
    chandrakarForwardEdge m n (v.val + 1) (u.val + 1)
  symm := ⟨fun _ _ h => h.elim Or.inr Or.inl⟩
  loopless := by
    constructor
    intro v h
    have edge : chandrakarForwardEdge m n (v.val + 1) (v.val + 1) := h.elim id id
    simp only [chandrakarForwardEdge, chandrakarGridHalf, chandrakarGridOffset] at edge
    rcases edge with ⟨hi, range, eq⟩ | ⟨lo, hi, eq⟩ | ⟨_, _, eq⟩ | ⟨_, _, _, _, eq⟩
    · rcases range with hi' | ⟨_, hi'⟩ <;> omega
    · omega
    · omega
    · omega

private abbrev chandrakarDisconnectedSet {V : Type*} (G : SimpleGraph V) (k : ℕ) :=
  {T : Finset V // T.card = k ∧ ¬ (G.induce (↑T : Set V)).Connected}

/-- The faces lie in the complements of disconnected induced k-sets. -/
private def chandrakarCutFaces {V : Type*} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) (k : ℕ) : Set (Finset V) :=
  {F | ∃ T : chandrakarDisconnectedSet G k, F ⊆ T.valᶜ}

/-- A shelling enumerates the maximal faces and satisfies the paper's ridge criterion.
The empty enumeration covers the void complex. -/
def chandrakarHasCutShelling {V : Type*} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) (k : ℕ) : Prop :=
  ∃ (n : ℕ) (facets : Fin n ≃ {F : Finset V // Maximal (· ∈ chandrakarCutFaces G k) F}),
    (∀ i, (facets i).val.card = Fintype.card V - k) ∧
    ∀ ⦃i j⦄, i < j →
      ∃ l < j, ∃ w ∈ (facets j).val \ (facets i).val,
        (facets l).val ∩ (facets j).val = (facets j).val \ {w}

def wishpool_target_prop : Prop :=
  ∀ m n : ℕ, 1 ≤ m → 1 ≤ n → chandrakarHasCutShelling (chandrakarHexagonalGrid m n) 4
