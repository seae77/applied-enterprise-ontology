# Formal reference for the six arguments

The following propositions state the working model used in the cases. The six groups concern persistence, settlement, propagation, evidence, parts and identity. Their numbers let a reader cite a particular assumption in a design discussion. They include rules a firm has to adopt if it wants this procedure to govern its acts. An implementation cannot derive those rules from BFO or OWL.

Use $t$ for a time in the world and $\tau$ for the time by which a register has acquired a basis for judgement. Write $I(n,t)$ for a position $n$ being in force at $t$, and $J(o,\tau)$ for the disposition justified by the register for undertaking $o$ at $\tau$. Failure to establish either predicate leaves a question open.

## A.1 Persistence and repair

**A1.1 · Material survival.** Let $d$ be the deletion of a description of goods $g$. Where $d$ has no physical effect on the goods, their existence just before and after $d$ agrees. This says nothing about a later disposal triggered by the deletion.

**A1.2 · Institutional survival.** Under a practice with specified grounds of termination, an ordinary loss of evidence is insufficient to terminate an active position. A constitutive register procedure can explicitly recognise a cancellation entry as a terminating act.

**A1.3 · Concretisation.** In the carrier model of Chapter 2 a persisting item of information $i$ has a concretisation in a pattern $q$ on some material bearer $m$ at the time concerned.

$$
\operatorname{Exists}(i,t)\Rightarrow
\exists q,m\,[\operatorname{Concretises}(q,i,t)
\land \operatorname{BorneBy}(q,m,t)].
$$

Losing a particular bearer does not establish loss of the last concretisation. A surviving copy, including a transformed one, needs its own identity test.

**A1.4 · Repair.** Select a remedy that changes the failed condition. A corrected report repairs the assertion. A valid amendment can change the obligation. A material intervention can change custody or condition. The three remedies can all be necessary.

**A1.5 · Fixity.** Under the depot convention a particular edition becomes fixed on relevant outward transmission or consequential reliance. The fact of transmission can be established even where the extent of subsequent reliance is unknown.

**A1.6 · Correction.** Preserve the identity of the earlier fixed edition and identify its competent supersession and affected holders. A purely private draft may instead be edited.

**A1.7 · Period closure.** An institutional close fixes the included records under the applicable practice. Later corrections use that practice’s adjustment route. The correction date and date of the corrected event can differ.

**A1.8 · Erasure.** Distinguish authorised removal of content from reversal of the effects of an act. The permissible scope of any remaining history depends on the applicable authority and retention requirements. Fixity alone grants no right to retain restricted material.

### Deriving persistence over an interval

For a continuing position already in force at $t_0$, suppose $E_n$ contains all effective endings for this occurrence of the position, including expiry. Assume no suspension or revival within the interval. Then

$$
I(n,t_0)\land t_0<t\ \Rightarrow\
\left(I(n,t)\iff E_n\cap(t_0,t]=\varnothing\right).
$$

The interval excludes the starting instant and includes the observation instant. If a register contains only a subset of the effective endings, absence from that register cannot establish the right side. This qualification is the connection to A4.9.

## A.2 Performance and judgement

**A2.1 · Source of obligation.** A finding records an assessment. A directed duty requires an applicable ground, such as an undertaking, an operative rule with a qualifying trigger or an authorised assignment.

**A2.2 · Individuation.** For each individually specified undertaking $o=\langle\phi,b,a,\kappa\rangle$ retain its identity across attempts. Two undertakings can have identical tuple values. Their originating occasions may still distinguish them.

**A2.3 · Execution.** In general, local performance of a procedure does not entail the required result. Another authorised route may produce the result without that particular procedure. Chapter 6 supplies both counterexamples.

**A2.4 · Admission.** An accepted judgement of performance requires the stipulated result, imputation, appropriation to this undertaking and admission of the supporting evidence. Table K selects OBS, ATT or PAIR from the applicable facts.

**A2.5 · Reports by the performer.** The performer’s declaration is evidence of a declaration. A claim of independent confirmation requires a further source.

**A2.6 · Endings.** SETTLED credits performance. WITHDRAWN records a competent removal of the demand. MOOT records a recognised loss of purpose under a rule allowing that disposition. A loss of commercial interest alone need not extinguish a claim.

**A2.7 · Consumption.** Allocations to different obligations share one capacity bound for each linear resource. Evidence about the resource remains available for further reasoning.

**A2.8 · Defeat.** A later discovery can defeat the warrant for $J(o,\tau_1)$ as a current conclusion while leaving the history of the judgement at $\tau_1$ intact. Record the new assessment, its grounds and any required corrective act.

**A2.9 · Horizon.** A provisional disposition identifies the conditions and time during which reconsideration is available. Where the ordinary route has closed, apply the appropriate remedy for later discoveries.

## A.3 Propagation and witnesses

**A3.1 · Validity.** For a fixed jurisdiction, time, version and scope, the standing of the underlying authority is a question about the issuing practice. Disagreement among displayed copies is possible.

**A3.2 · Liveness.** A copy $c$ can still be actionable at holder $h$ at $t$ when its holder is able to use it to cause the relevant effect. Evaluate $\operatorname{Live}(c,h,t)$ separately for each route.

**A3.3 · Divergence.** The invalidity of an authority does not entail the inability of every copy to cause action. Chapter 5 gives all four combinations of validity and liveness.

**A3.4 · Reach.** For an undertaking requiring full operational recall, bind the required destinations $H$ and versions. For each $h\in H$, establish the specified notice and the disposition of the actionable copies in its control. Include operational descendants or establish the effectiveness of a common control.

**A3.5 · Echoes.** A report whose only basis for proposition $p$ is the very assertion being checked adds no independent confirmation of $p$. It can support another proposition about the propagation of the assertion.

## A.4 Evidence and value forms

**A4.1 · Modal purity.** Use separate representations for a condition, a requirement governing it and an assessment of what is known. A prohibition on sale can coexist with positive stock.

**A4.2 · Orthogonality.** Each stratum admits descriptive claims and questions of evidence. An institutional position can itself be the subject of an uncertain observation.

**A4.3 · Scope of a hold.** Identify the source of the hold, its subject, applicable operation, period and authority for lifting it. An uncertain owner calls for investigation. It cannot by itself justify treating the hold as lifted.

**A4.4 · Reads.** Preserve the difference between an observed value, a complete empty result, a partial read, an unavailable source and a parse failure.

**A4.5 · Stated form.** A bounded interval, approximation or exercise of discretion may be the complete answer supplied by the source.

**A4.6 · Derived values.** If an estimator selects one value from such an answer, record its method and distinguish the estimate from the original statement.

**A4.7 · Polarity.** Over a genuinely empty population an existential statement is false and a universal statement true in classical logic. A separate requirement for a nonempty population needs its own test.

**A4.8 · Partial coverage.** Preserve reliable positive observations from a partial read. Limit all claims that depend on the missing part.

**A4.9 · Licensed negation.** To infer the absence of $H$ from the absence of $E$, establish $H\Rightarrow E$ over the scope at issue. A policy permitting action under unresolved uncertainty supplies authority for the action only.

**A4.10 · Defaults.** A consumer using a substitute value must be able to identify its origin and purpose. The substitute must remain distinguishable from a measurement in the result seen by that consumer.

## A.5 Parts, amounts and evaluation

**A5.1 · Composition.** Specify the relation on each part–whole edge. A mixed chain supports a further relation only under a justified composition rule.

**A5.2 · Aggregation.** For each composite predicate give the eligible parts and combination rule. For required lines $D(o)$, full coverage can be expressed as

$$
\operatorname{Full}(o)\iff
\forall i\in D(o)\ \operatorname{Covered}(i).
$$

A single uncovered required line refutes the universal. A nonempty order requirement must be added where intended.

**A5.3 · Quantities.** Keep at least magnitude, unit and article together. Where necessary specify lot, composition edition, time and basis.

**A5.4 · Interfaces.** A conversion across systems needs an agreed source unit and destination unit. Preserve the original amount where conversion is unresolved.

**A5.5 · Provenance of conversion.** Identify the source of the conversion and its scope. For discrete goods preserve the remainder and check permission to split.

**A5.6 · Capacity.** A linear allocation may use at most what remains available.

**A5.7 · Conservation.** For capacity $Q$, credited amounts $x_i$ and unassigned residual $R$, require $R+\sum_i x_i=Q$, with every quantity nonnegative. Model any permitted loss or reversal explicitly.

**A5.8 · Divisibility.** A divisible amount may be split into permitted parts summing to the whole. Numeric divisibility alone cannot authorise splitting a sealed assembly.

**A5.9 · Compensation.** Allow offsetting strengths and weaknesses only among criteria for which the trade is meaningful.

**A5.10 · Required criteria.** A failed mandatory requirement remains visible regardless of performance on optional criteria.

**A5.11 · Overall verdict.** Where eligibility requires every mandatory criterion, a favourable ranking among candidates cannot make an ineligible candidate eligible.

## A.6 Identity, attribution and authority

**A6.1 · Matching.** Similarity can support a candidate link. Identity under a naming practice requires a justified resolution at the relevant grain.

**A6.2 · Lookup.** Distinguish resolved, ambiguous, awaiting creation and absent after an adequate search. Source unavailability describes a different problem.

**A6.3 · Commitment.** Resolve the target under the applicable identity rule before exercising authority over it.

**A6.4 · Verification.** Separate the key supplied to a search from the key actually observed for the returned item.

**A6.5 · Origin.** Trace an assertion to its subject through the source and assignment history. Resemblance can guide the search.

**A6.6 · Dating.** Record consequential identification decisions with their evidence, scope and period of effect.

**A6.7 · Grain.** Transfer a property through a match only at a level for which the transfer is valid. Sharing a fund family cannot establish a share-class price.

**A6.8 · Attribution.** Distinguish the instrument, the performer and the principal. A communication channel can serve several principals.

**A6.9 · Delegation.** Attribution through a representative needs authority covering the act, subject and time.

**A6.10 · Unresolved attribution.** Record the performance even if its principal remains unclear. Any permitted later ratification is a distinct act.

**A6.11 · External decisions.** Preserve the identity of an outside decision maker. Receiving a decision does not make the receiving office its author.

**A6.12 · Enforcement.** A restriction on automated commitment needs an effective control at the path of commitment. A model’s instructions alone cannot establish that every route enforces it.

**A6.13 · Adoption.** A proposed change to a governing check takes effect through the competent adoption procedure.

**A6.14 · Independence.** In the three-zone arrangement a performer cannot unilaterally adopt, alter or disable the checks governing its own act. Observe the effect of a permitted and a prohibited example at the writer. Chapter 16 explains the scope of that evidence.
