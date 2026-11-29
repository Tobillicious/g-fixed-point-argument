import Init

/-!
Standalone constructive replay of the endpoint bridge.
The collapse-to-no-agency lemma mirrors the existing UPT
G3BlackHoleSyntaxError.collapsed_has_no_agency.
Physical correspondence is not assumed to be established.
-/
namespace MPEndpointBridge
universe u v

def iterate {S : Type u} (f : S → S) : Nat → S → S
  | 0, x => x
  | n+1, x => f (iterate f n x)

def HasAgency {S : Type u} (state : S) (act : S → S)
    (goal : S → Prop) : Prop :=
  ∃ n : Nat, goal (iterate act n state)

theorem unreachable_goals_no_agency {S : Type u}
    (state : S) (act : S → S) (goal : S → Prop)
    (unreachable : ∀ n, ¬ goal (iterate act n state)) :
    ¬ HasAgency state act goal := by
  intro h
  obtain ⟨n, hn⟩ := h
  exact unreachable n hn

theorem same_source_tear_no_agency {Event : Type u} {S : Type v}
    (tear : Event → Prop) (sourceAfter : Event → S)
    (act : Event → S → S) (goal : Event → S → Prop)
    (physicalBridge : ∀ e, tear e →
      ∀ n, ¬ goal e (iterate (act e) n (sourceAfter e)))
    (e : Event) (h : tear e) :
    ¬ HasAgency (sourceAfter e) (act e) (goal e) :=
  unreachable_goals_no_agency _ _ _ (physicalBridge e h)

/-- Separate loss predicates must concern the same source and event. -/
theorem endpoint_mp {Event : Type u}
    (tear collapse agencyLoss identityLoss informationLoss
      actionLoss computationLoss : Event → Prop)
    (tearCollapse : ∀ e, tear e → collapse e)
    (collapseAgency : ∀ e, collapse e → agencyLoss e)
    (collapseIdentity : ∀ e, collapse e → identityLoss e)
    (collapseInformation : ∀ e, collapse e → informationLoss e)
    (collapseAction : ∀ e, collapse e → actionLoss e)
    (collapseComputation : ∀ e, collapse e → computationLoss e)
    (e : Event) (h : tear e) :
    agencyLoss e ∧ identityLoss e ∧ informationLoss e ∧
      actionLoss e ∧ computationLoss e := by
  have hc := tearCollapse e h
  exact ⟨collapseAgency e hc, collapseIdentity e hc,
    collapseInformation e hc, collapseAction e hc,
    collapseComputation e hc⟩

#print axioms unreachable_goals_no_agency
#print axioms same_source_tear_no_agency
#print axioms endpoint_mp
end MPEndpointBridge
