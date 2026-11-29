import Init

namespace FixedPointG

inductive Route where
  | G
  | E

def Dominates {S : Type} (G E : S → Prop) : Prop :=
  (∀ s, E s → G s) ∧ (∃ s, G s ∧ ¬ E s)

def Reachable {S : Type} (g e : S → Prop) :
    Route → S → Prop
  | .G => g
  | .E => e

theorem causal_dominance {S : Type}
    (R : S → S → Prop) (inside : S → Prop) (g e : S)
    (trans : ∀ a b c, R a b → R b c → R a c)
    (entry : R g e) (confined : inside e)
    (closed : ∀ a b, inside a → R a b → inside b)
    (outside : ∃ w, R g w ∧ ¬ inside w) :
    Dominates (R g) (R e) := by
  refine ⟨fun s h => trans g e s entry h, ?_⟩
  obtain ⟨w, hw, hn⟩ := outside
  exact ⟨w, hw, fun h => hn (closed e w confined h)⟩

theorem FIXED_POINT_G {S : Type}
    (g e : S → Prop) (feasible : Route → Prop)
    (F : Route → Route) (dominance : Dominates g e)
    (available : feasible .G)
    (select : ∀ r q, feasible q →
      ¬ Dominates (Reachable g e q) (Reachable g e (F r))) :
    F .G = .G ∧ F .E = .G ∧
    (∀ r, F r = r → r = .G) := by
  have hG : ∀ r, F r = .G := by
    intro r
    cases h : F r with
    | G => rfl
    | E =>
      have hn := select r Route.G available
      rw [h] at hn
      exact False.elim (hn dominance)
  exact ⟨hG _, hG _, fun r h => h.symm.trans (hG r)⟩

-- Strict capability dominance and feasibility are independent premises.
-- This is a decision theorem, not a universal physical protection claim.

#print axioms causal_dominance
#print axioms FIXED_POINT_G

end FixedPointG
