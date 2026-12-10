import Mathlib

/-- A circuit is the edge set of a simple closed cycle in the graph. -/
def CorryBookCycleSystems.Circuit {V : Type} [DecidableEq V] (G : SimpleGraph V)
    (C : Finset (Sym2 V)) : Prop :=
  ∃ (v : V) (p : G.Walk v v), p.IsCycle ∧ p.edges.toFinset = C

/-- Each edge of a matroid cycle lies in a circuit contained in that cycle. -/
def CorryBookCycleSystems.IsUnionOfCircuits {V : Type} [DecidableEq V] (G : SimpleGraph V)
    (A : Finset (Sym2 V)) : Prop :=
  ∀ e ∈ A, ∃ C ⊆ A, CorryBookCycleSystems.Circuit G C ∧ e ∈ C

/-- The edges that occur in exactly one member of the family. -/
def CorryBookCycleSystems.UniqueUnion {E : Type} (F : Finset (Finset E)) : Set E :=
  {e | ∃! A, A ∈ F ∧ e ∈ A}

noncomputable def CorryBookCycleSystems.corank {V : Type} (G : SimpleGraph V) : ℕ :=
  Nat.card G.edgeSet + Nat.card G.ConnectedComponent - Nat.card V

def CorryBookCycleSystems.IsCycleSystem {V : Type} [DecidableEq V] (G : SimpleGraph V)
    (F : Finset (Finset (Sym2 V))) : Prop :=
  F.card = CorryBookCycleSystems.corank G ∧
    (∀ A ∈ F, CorryBookCycleSystems.IsUnionOfCircuits G A) ∧
    ∀ S ⊆ F, S.Nonempty →
      ∃ C, CorryBookCycleSystems.Circuit G C ∧ (C : Set (Sym2 V)) ⊆ CorryBookCycleSystems.UniqueUnion S

abbrev CorryBookCycleSystems.CycleSystems {V : Type} [DecidableEq V] (G : SimpleGraph V) :=
  {F : Finset (Finset (Sym2 V)) // CorryBookCycleSystems.IsCycleSystem G F}

noncomputable def CorryBookCycleSystems.cycleSystemCount {V : Type} [DecidableEq V]
    (G : SimpleGraph V) : ℕ :=
  Nat.card (CorryBookCycleSystems.CycleSystems G)

/-- The book with m triangular pages. The common edge joins none and some none. -/
def CorryBookCycleSystems.book (m : ℕ) : SimpleGraph (Option (Option (Fin m))) where
  Adj x y :=
    match x, y with
    | none, none => False
    | none, some _ | some _, none => True
    | some i, some j => (i = none ↔ j ≠ none)
  symm.symm := by
    rintro (_ | i) (_ | j) h <;> try trivial
    change (i = none ↔ j ≠ none) at h
    change (j = none ↔ i ≠ none)
    tauto
  loopless.irrefl := by
    rintro (_ | i) h
    · exact h
    · change (i = none ↔ i ≠ none) at h
      tauto

abbrev CorryBookCycleSystems.bookOn (n : ℕ) : SimpleGraph (Option (Option (Fin (n - 2)))) :=
  CorryBookCycleSystems.book (n - 2)

/-- The exact count in Corry et al., Conjecture 6.5, first clause. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 3 ≤ n →
    CorryBookCycleSystems.cycleSystemCount (CorryBookCycleSystems.bookOn n) = (n - 1) ^ (n - 3)
