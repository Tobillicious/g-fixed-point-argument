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


/-- Abstract causal-cut join, using the same transitive reachability
relation for both endpoints. Inspired by UPT PR #777 causal_cut_dominance.
The entry path, closed region and exterior witness are explicit. -/
theorem causal_cut_strict_inclusion {S : Type}
    (R : S → S → Prop) (inside : S → Prop) (g e : S)
    (trans : ∀ a b c, R a b → R b c → R a c)
    (entry : R g e) (he : inside e)
    (closed : ∀ a b, inside a → R a b → inside b)
    (outside : ∃ w, R g w ∧ ¬ inside w) :
    StrictInclusion (R g) (R e) := by
  refine ⟨fun c h => trans g e c entry h, ?_⟩
  obtain ⟨w, hw, hn⟩ := outside
  exact ⟨w, hw, fun h => hn (closed e w he h)⟩

theorem causal_cut_selector_fixed {S : Type}
    (R : S → S → Prop) (inside : S → Prop) (g e : S)
    (trans : ∀ a b c, R a b → R b c → R a c)
    (entry : R g e) (he : inside e)
    (closed : ∀ a b, inside a → R a b → inside b)
    (outside : ∃ w, R g w ∧ ¬ inside w)
    (feasible : Route → Prop) (F : Route → Route)
    (gFeasible : feasible .guardian)
    (undominated : ∀ r q, feasible q →
      ¬ StrictInclusion (Capabilities (R g) (R e) q)
        (Capabilities (R g) (R e) (F r))) :
    (∀ r, F r = .guardian) ∧
    (F .guardian = .guardian) ∧
    (∀ r, F r = r → r = .guardian) :=
  capability_selector_fixed (R g) (R e) feasible F
    (causal_cut_strict_inclusion R inside g e trans entry he closed outside)
    gFeasible undominated

#print axioms causal_cut_strict_inclusion
#print axioms causal_cut_selector_fixed


/-! Finite non-vacuity witness: a reversible-choice state can reach
itself or a committed state, while the committed state can only
reach itself. This is an abstract option-retention example, not a
claim about black holes, cosmology, or actual subjects. -/

def exampleReach (a b : Bool) : Prop := a = false ∨ b = true

theorem example_trans (a b c : Bool)
    (hab : exampleReach a b) (hbc : exampleReach b c) :
    exampleReach a c := by
  rcases hab with ha | hb
  · exact Or.inl ha
  · rcases hbc with hb' | hc
    · cases hb.symm.trans hb'
    · exact Or.inr hc

theorem example_dominance :
    StrictInclusion (exampleReach false) (exampleReach true) := by
  apply causal_cut_strict_inclusion exampleReach (fun s => s = true)
    false true example_trans
  · exact Or.inl rfl
  · rfl
  · intro a b ha hab
    rcases hab with hn | ht
    · cases ha.symm.trans hn
    · exact ht
  · exact ⟨false, Or.inl rfl, by intro h; cases h⟩

/-- Count the two available destinations in this finite example. -/
def exampleScore : Route → Nat
  | .guardian => 2
  | .alternative => 1

def exampleSelector (_ : Route) : Route :=
  if exampleScore .guardian ≥ exampleScore .alternative
  then .guardian else .alternative

theorem example_selector_undominated :
    ∀ r q : Route, True →
      ¬ StrictInclusion
        (Capabilities (exampleReach false) (exampleReach true) q)
        (Capabilities (exampleReach false) (exampleReach true)
          (exampleSelector r)) := by
  intro r q _
  change ¬ StrictInclusion
    (Capabilities (exampleReach false) (exampleReach true) q)
    (exampleReach false)
  cases q with
  | guardian =>
    intro h
    obtain ⟨w, hw, hn⟩ := h.2
    exact hn hw
  | alternative => exact dominance_not_reverse example_dominance

theorem example_unique_fixed_point :
    (∀ r, exampleSelector r = .guardian) ∧
    (exampleSelector .guardian = .guardian) ∧
    (∀ r, exampleSelector r = r → r = .guardian) :=
  capability_selector_fixed (exampleReach false) (exampleReach true)
    (fun _ => True) exampleSelector example_dominance True.intro
    example_selector_undominated

#print axioms example_dominance
#print axioms example_selector_undominated
#print axioms example_unique_fixed_point

end MPCapabilitySelector
