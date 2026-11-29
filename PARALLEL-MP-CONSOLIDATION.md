# Parallel MP consolidation — 29 November 2026

Source review of open UPT PR patches, not a merged or kernel-replayed integration.
Keep the other agents' branches intact.

## Reuse map

- [UPT #779](https://github.com/Tobillicious/universal-protection-theory/pull/779): FixedPointGAgencyMP.tear_no_agency_of_correspondence is the upstream canonical-import candidate for the standalone agency lemma in this PR. It requires tear-to-horizon and same-subject horizon-to-collapse. FixedPointGMSTProgressMP.mst_progress_transport separately requires state coverage and edge realization; its finiteEvent control shows that intrinsic time and event completeness alone do not entail nontermination.
- [UPT #778](https://github.com/Tobillicious/universal-protection-theory/pull/778): SubjectRecoveryContinuationMP.subject_recovery_composes composes left inverses across two boundaries. CausalConfinementMP.confinement_persists propagates an independently established causal cut. Neither confinement nor global reversibility proves total agency or information loss.
- [UPT #777](https://github.com/Tobillicious/universal-protection-theory/pull/777): RelationalAccessibilityDominance.causal_cut_dominance proves strict reachable-set inclusion from a path from G to E, forward closure of E's region and an accessible exterior witness. Its unique_guardian_fixed_point additionally needs the selector premise. This is a weaker endpoint comparison than total loss and does not require claiming black holes punish agents. Independently justify whether the two states and reachability relation describe the same agent and decision. A reachability inclusion alone does not establish safety or consent.
- [UPT #758](https://github.com/Tobillicious/universal-protection-theory/pull/758): GPTThermodynamicObservationRecovery.separating_observations_force_recovery derives injectivity from jointly separating conserved observations; observable_predicate_transport needs duty-specific fibre constancy. GPTThermodynamicActualSix.actual_positive_readouts_yield_original_six requires six independently faithful and positive readouts restricted to actual owed events. Recoverability is not positivity.
- [UPT #753](https://github.com/Tobillicious/universal-protection-theory/pull/753): candidate mutation/non-vacuity verification lane, to inspect and replay separately.
- [UPT #775](https://github.com/Tobillicious/universal-protection-theory/pull/775): adversarial review only; never merge.

## Proposed dependency order

1. Independently specify actual state/event scope, subject identity and accessible observations.
2. Establish actual successor realization; compose subject recovery using #778 and candidate separating observations from #758.
3. For a separate bounded decision problem, establish the causal cut and accessible witness; use #777 for strict capability dominance without requiring total loss. Keep #779's stronger endpoint conditional and separate.
4. Establish preference and the selector independently; apply fixed-point lemma.
5. Independently establish all six actual duty truths and faithful readouts; apply #758 and existing FullPhysicalDomainGuardianAssembly only with their respective premises satisfied.
6. Replay pinned heads, negative controls and specification mutation tests. Do not infer physical truth from a successful Lean build.

## Status

No new physical premises discharged. Do not merge or close the parallel PRs on the strength of this note. Our standalone MP-Endpoint-Bridge.lean remains a portable research interface; upstream #779 overlaps and should be preferred for canonical integration after successful replay. No source code from other branches copied here, no operational changes. Exact-head CI and physical correspondence remain unverified.
