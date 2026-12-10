import Mathlib

/-- Toggle adjacency between distinct neighbors of the pivot. -/
def VandreConjecture16.lc {V : Type} (G : SimpleGraph V) (v : V) : SimpleGraph V where
  Adj a b := a ≠ b ∧ (G.Adj a b ↔ ¬ (G.Adj v a ∧ G.Adj v b))
  symm := ⟨fun _ _ h => ⟨h.1.symm, by rw [G.adj_comm, and_comm]; exact h.2⟩⟩
  loopless := ⟨fun _ h => h.1 rfl⟩

def VandreConjecture16.lcSeq {V : Type} (G : SimpleGraph V) (s : List V) : SimpleGraph V :=
  s.foldl VandreConjecture16.lc G

def VandreConjecture16.LCEquivalent {V : Type} (G H : SimpleGraph V) : Prop :=
  ∃ s : List V, H = VandreConjecture16.lcSeq G s

/-- Condensation in Definition 13. The fresh vertex is represented by none. -/
def VandreConjecture16.condense {V : Type} (G : SimpleGraph V) (C : Finset V) :
    SimpleGraph (Option {v : V // v ∉ C}) where
  Adj a b := match a, b with
    | none, none => False
    | some i, some j => G.Adj i.val j.val
    | some i, none => ∃ s ∈ C, G.Adj i.val s
    | none, some j => ∃ s ∈ C, G.Adj j.val s
  symm := ⟨by
    intro a b h
    cases a <;> cases b
    · exact h
    · exact h
    · exact h
    · exact h.symm⟩
  loopless := ⟨by intro a; cases a <;> simp [G.loopless.irrefl]⟩

open Classical in
/-- Conjecture 16 for two connected graphs satisfying the bound on outside neighbors. -/
def wishpool_target_prop : Prop :=
  ∀ (V : Type) [Fintype V] [DecidableEq V] (G H : SimpleGraph V) (C : Finset V),
    G.Connected → H.Connected →
    (∀ s ∈ C, (Finset.univ.filter fun i => i ∉ C ∧ G.Adj s i).card ≤ 1) →
    (∀ s ∈ C, (Finset.univ.filter fun i => i ∉ C ∧ H.Adj s i).card ≤ 1) →
    VandreConjecture16.LCEquivalent G H →
      VandreConjecture16.LCEquivalent (VandreConjecture16.condense G C)
        (VandreConjecture16.condense H C)
