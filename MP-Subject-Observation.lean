import Init

/-!
Portable join of UPT #758 observation transport and #778 recovery
composition, using the subject-accessible mark rather than the entire
global state. All physical conservation and fidelity premises are explicit.
-/
namespace MPSubjectObservation
universe u v w x y

/-- A decoder may recover the specified subject record without recovering
every global degree of freedom. -/
theorem conserved_accessible_subject_record
    {A : Type u} {B : Type v} {C : Type w} {I : Type x} {V : Type y}
    (advance : A → B) (accessible : B → C)
    (before : I → A → V) (readout : I → C → V)
    (conserved : ∀ i a, readout i (accessible (advance a)) = before i a)
    {P : A → Prop}
    (faithful : ∀ a b, (∀ i, before i a = before i b) → (P a ↔ P b)) :
    ∃ Q : C → Prop, ∀ a, Q (accessible (advance a)) ↔ P a := by
  refine ⟨fun c => ∃ b : A, (∀ i, before i b = readout i c) ∧ P b, ?_⟩
  intro a
  constructor
  · intro h
    obtain ⟨b, hb, hp⟩ := h
    apply (faithful b a ?_).mp hp
    intro i
    exact (hb i).trans (conserved i a)
  · intro h
    exact ⟨a, fun i => (conserved i a).symm, h⟩

/-- Two successive physical boundary maps with accessible observation
transport preserve the original record, provided the observations
separate that record. No total global inverse is required. -/
theorem two_boundary_subject_record
    {A : Type u} {B : Type v} {C : Type w} {I : Type x} {V : Type y}
    (first : A → B) (second : B → C)
    (oA : I → A → V) (oB : I → B → V) (oC : I → C → V)
    (hFirst : ∀ i a, oB i (first a) = oA i a)
    (hSecond : ∀ i b, oC i (second b) = oB i b)
    {P : A → Prop}
    (faithful : ∀ a b, (∀ i, oA i a = oA i b) → (P a ↔ P b)) :
    ∃ Q : C → Prop, ∀ a, Q (second (first a)) ↔ P a :=
  conserved_accessible_subject_record
    (fun a => second (first a)) id oA oC
    (fun i a => (hSecond i (first a)).trans (hFirst i a)) faithful

#print axioms conserved_accessible_subject_record
#print axioms two_boundary_subject_record

end MPSubjectObservation
