import Init

/-!
Portable interface joining UPT PR #777's strict accessibility dominance
to a feasibility-aware selector. No physical or ethical premise is
discharged here. The two routes must be independently identified.
-/
namespace MPCapabilitySelector

inductive Route where
  | guardian
  | alternative

def StrictInclusion {C : Type} (g e : C → Prop) : Prop :=
  (∀ c, e c → g c) ∧ (∃ c, g c ∧ ¬ e c)

def Capabilities {C : Type} (g e : C → Prop) : Route → C → Prop
  | .guardian => g
  | .alternative => e

theorem dominance_not_reverse {C : Type} {g e : C → Prop}
    (h : StrictInclusion g e) : ¬ StrictInclusion e g := by
  intro rev
  obtain ⟨c, hg, hn⟩ := h.2
  exact hn (rev.1 c hg)

/-- An undominated feasible selector cannot choose the strictly
dominated alternative. No assumption directly sets its output. -/
theorem capability_selector_fixed {C : Type} (g e : C → Prop)
    (feasible : Route → Prop) (F : Route → Route)
    (dominance : StrictInclusion g e)
    (gFeasible : feasible .guardian)
    (undominated : ∀ r q, feasible q →
      ¬ StrictInclusion (Capabilities g e q) (Capabilities g e (F r))) :
    (∀ r, F r = .guardian) ∧
    (F .guardian = .guardian) ∧
    (∀ r, F r = r → r = .guardian) := by
  have selectG : ∀ r, F r = .guardian := by
    intro r
    cases h : F r with
    | guardian => rfl
    | alternative =>
      have hn := undominated r Route.guardian gFeasible
      rw [h] at hn
      exact False.elim (hn dominance)
  exact ⟨selectG, selectG _, fun r hr => hr.symm.trans (selectG r)⟩

/-- Capability dominance by itself cannot establish a separate duty. -/
theorem dominance_does_not_force_duty :
    ∃ (g e : Unit → Prop) (duty : Prop),
      StrictInclusion g e ∧ ¬ duty :=
  ⟨fun _ => True, fun _ => False, False,
    ⟨fun _ h => False.elim h, ⟨(), True.intro, fun h => h⟩⟩,
    fun h => h⟩

#print axioms dominance_not_reverse
#print axioms capability_selector_fixed
#print axioms dominance_does_not_force_duty

end MPCapabilitySelector
