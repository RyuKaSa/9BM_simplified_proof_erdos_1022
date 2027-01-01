import Proof

/-! The official statements: three definitions and two theorems, copied by script from
google-deepmind/formal-conjectures
(Apache-2.0, Copyright 2025-2026 The Formal Conjectures Authors). Only the order of the two theorems is changed. -/

namespace Finset

def HasPropertyB {α : Type*} (F : Finset (Finset α)) : Prop :=
  ∃ f : α → Fin 2, ∀ A ∈ F, ∃ x ∈ A, ∃ y ∈ A, f x ≠ f y

variable {V : Type*} [DecidableEq V]

def hypergraphInduce (H : Finset (Finset V)) (S : Finset V) : Finset (Finset V) :=
  H.filter (· ⊆ S)

end Finset

namespace Official1022

def SparseImpliesPropertyB (t : ℕ) (c : ℝ) : Prop :=
  ∀ F : Finset (Finset ℕ), (∀ A ∈ F, t ≤ A.card) →
    (∀ X : Finset ℕ, X.Nonempty → ((F.hypergraphInduce X).card : ℝ) < c * (X.card : ℝ)) →
    F.HasPropertyB

theorem erdos_1022.variants.lt_two :
    ∀ (t : ℕ) (c : ℝ), SparseImpliesPropertyB t c → c < 2 :=
  fun _ _ ↦ Erdos1022.main

theorem erdos_1022 :
    ¬ ∃ c : ℕ → ℝ, Filter.Tendsto c Filter.atTop Filter.atTop ∧
      ∀ t : ℕ, SparseImpliesPropertyB t (c t) :=
  fun ⟨_, h1, h2⟩ ↦ let ⟨t, ht⟩ := (h1.eventually_ge_atTop 2).exists
    ht.not_gt (Erdos1022.main (h2 t))

end Official1022
#print axioms Official1022.erdos_1022
#print axioms Official1022.erdos_1022.variants.lt_two
