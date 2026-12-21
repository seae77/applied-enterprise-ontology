# What a reasoner can prove

A modeller writes four sentences.

1. Every completed handover has a recipient.
2. Every recipient of a completed handover is a buyer.
3. No buyer is a carrier.
4. Every completed handover has a carrier as a recipient.

She asks whether the ontology is consistent. The reasoner says yes. She adds yesterday’s completed handover. The reasoner now says no.

Nothing about yesterday’s handover looks peculiar. The surprise lies in the question the modeller asked. Before she added the example, a world with no completed handovers at all could satisfy the four sentences. In fact, every world satisfying them had to be like that.

## 19.1 Three questions about a theory

A **model** in logic is an interpretation in which the stated axioms hold. An ontology is **consistent** when it has at least one model. A class is **satisfiable relative to the ontology** when it has at least one member in some model of the ontology. A statement is **entailed** when it holds in every model of the ontology.

Each definition contains a quantifier that matters to the engineer. To establish consistency it suffices to exhibit one model. To establish that a class is impossible we must exclude every interpretation that gives it a member. To disprove an entailment it suffices to construct one countermodel.

In the opening theory take a domain containing a single individual. Interpret all named classes as empty and all named relations as empty. All the universal restrictions hold. The domain itself is nonempty, as the semantics require. The model is commercially uninteresting and logically decisive.

As a practical check ask whether the important classes can have instances. A catalogue with no possible saleable products presents a more serious problem than an empty class reserved for obsolete examples. The reasoner identifies a logical consequence. The modeller decides which consequences matter to the business.

## 19.2 A tableau at the receiving bay

A tableau procedure tries to construct a model by expanding the consequences of the assertions. We shall use a small fragment of description logic. Let $H$ mean completed handover, $B$ buyer, $C$ carrier and $r$ the recipient relation. The symbol $\bot$ denotes the empty class.

$$
\begin{aligned}
H&\sqsubseteq \exists r.\top \\
H&\sqsubseteq \forall r.B \\
B\sqcap C&\sqsubseteq\bot \\
H&\sqsubseteq \exists r.C
\end{aligned}
$$

To test the satisfiability of $H$, introduce a hypothetical instance $h$. The last restriction requires a recipient $c$ related by $r$ with $c$ in $C$. The second restriction applies to **every** such recipient. Add $B$ to the labels on $c$. The third restriction now forbids the combination. This branch closes in a clash.

Could we escape by supplying a second recipient? No. The universal restriction applies to the carrier recipient however many other recipients there are. The first axiom is actually unnecessary for this contradiction. The last has already forced the required witness into the model.

Remove the last axiom instead. One buyer can now receive the goods. If we also remove the first axiom, the universal restriction alone allows no recipients at all. Every one of zero recipients satisfies the condition. This is a frequent mistake in definitions intended to ensure that a relationship is present.

### A genuine branch

Replace the second axiom by $H\sqsubseteq\forall r.(B\sqcup C)$. Carry out the earlier expansion again. For the required carrier recipient one branch tries buyer membership, which clashes. Another tries carrier membership, which it already has. That branch remains open. A single closed branch is insufficient to establish impossibility when a choice is available.

![An individual already typed Carrier must belong to Buyer or Carrier. The Buyer alternative clashes and the Carrier alternative is possible.](../images/tableau.svg)

*Figure 19.1* The disjunction allows a choice. To prove impossibility the construction would have to close every available branch.

The example illustrates expansion and branching. Full procedures have further machinery for equality, cardinality, repeated structures and termination. Different reasoners use different algorithms and optimisations. The [OWL 2 Direct Semantics](https://www.w3.org/TR/owl2-direct-semantics/) gives the target meaning against which those procedures can be judged.

## 19.3 From a clash to a correction

Ask a receiver why the carrier is listed as recipient. “Because our haulier collects the consignment at the wholesale gate and hands it to the shop later.” The word *recipient* has covered two transfers. At the first, the carrier takes custody. At the second, the buyer does.

One repair distinguishes the handover to the carrier from the handover to the buyer. Another uses separate roles for physical custodian and commercial beneficiary. Which treatment is better depends on whether the two events need independent times, locations and evidence. For this depot they do. A single trip can begin on Monday and end on Tuesday.

There is another problem. A transport company may buy its own supplies. Declaring all bearers of buyer and carrier roles globally disjoint is very strong. If the actual restriction is that a person cannot certify both sides of **this** handover, scope the restriction to the participations in that event. Test a case where the same company carries goods on Monday and buys stationery on Tuesday. A repair that rules out this harmless history is still too broad.

Never drop the first axiom that appears in a justification merely to get a green result. Several independent sets of axioms can explain the same clash. Obtain a small explanation, read it in trading language, revise the incorrect commitment and try a positive and a forbidden example.

## 19.4 Choosing a reasoning task

HermiT, Pellet and FaCT++ are familiar names in the history of OWL description logic reasoning. The [W3C overview of semantic web tools](https://www.w3.org/wiki/SemanticWebTools) is useful for orientation. For an actual run, establish the supported language fragment, datatype handling and import closure of the chosen version. A reasoner that skips an unsupported construct cannot justify an unrestricted conclusion about a theory containing it.

The [OWL 2 profiles](https://www.w3.org/TR/owl2-profiles/) identify useful restrictions on the language. EL is attractive for large class hierarchies with many existential restrictions. QL supports approaches that rewrite suitable queries for relational evaluation. RL is designed to support rule-based implementations. Check that the axioms on which your conclusion depends lie within the selected fragment.

In a receiving system there are several distinct tests. Classify the terminology to find inferred subclass relationships. Test whether the important classes are satisfiable. Check consistency after adding the instance data. Ask whether a particular fact follows. Finally check the submitted records against the admission shapes. An answer to one of these questions cannot stand in for all the others.

### An inference from inconsistency

Classical entailment quantifies over all models. When a theory has no models, every proposed conclusion vacuously holds in all its models. That is why it makes little sense to present an arbitrary inferred entitlement to a customer after the underlying theory has been found inconsistent. A tool may refuse the query or report the inconsistency. Establish the scope of the defective premises before relying on the answer.

## 19.5 A proof about allocation

Chapter 8 required that the amount credited against one receipt never exceed its capacity. Here is a proof for a simplified writer. Let $Q\geq0$ be the original capacity, $A$ the amount already allocated and $R$ the remainder. Initially $A=0$ and $R=Q$. An accepted transition chooses $x$ with $0<x\leq R$ and changes the pair to $(A+x,R-x)$.

Assume $A+R=Q$ and $R\geq0$ before the transition. Afterwards

$$
(A+x)+(R-x)=A+R=Q,\qquad R-x\geq0.
$$

A refused transition leaves the state unchanged. Induction on the number of transitions gives $A\leq Q$ in every reachable state. The proof works equally well for integer counts of jars and exact minor units of money when the domain of $x$ is restricted accordingly.

Now put the two clerks of Chapter 9 back in the room. If both read the original $R$ and write separate allocations without enforcing the precondition on the current state, their concurrent execution may be absent from the transition system just proved correct. The missing proof is that every committed history is accounted for by the model, including retries and partial failures.

Interactive proof assistants provide a useful analogy. In [Lean](https://lean-lang.org/faq/) tactics can help construct a proof term checked by a kernel. A clever proposal can be cheap to check. The analogy has limits. A formal proof of the inequality cannot establish that the original receipt was genuine, that the capacity was entered in the right currency or that a sensor observed the correct customer. Specify those assumptions where the claim leaves the formal system.

### A second proof, with a missing hypothesis

The developer now offers a stronger claim. “The writer never credits more cartons than the receiver took into custody.” She points to the invariant just proved. Her colleague objects that the proof concerns a number entered at the start. How could they close the gap?

Let $U$ be the set of actual units taken into custody. Suppose each credited identifier $i$ resolves to an element $f(i)$ of $U$. Suppose also that the resolution is injective over all credited identifiers, so that distinct credited identifiers denote distinct units. If $D$ is the set of credited identifiers, then $|D|=|f(D)|\leq |U|$.

Where did the substantive work enter the argument? The first premise excludes invented units and units that never reached the shop. The second excludes two names for the same carton. The proof is short because the warehouse and the identity register have been asked to establish the hardest parts.

Now let two labels refer to a single carton. We can still require every identifier to resolve to a real member of $U$. We have lost injectivity. The first equality fails, and an apparently complete receipt can exceed the number of goods actually received. Appendix C ends with this precise fault.

The distinction is helpful in commissioning formal work. Ask the proof author to list the claims that are being supplied as hypotheses. Assign each empirical hypothesis to an observation process and each institutional hypothesis to its governing practice. An elegant proof may reveal an expensive premise. That is valuable information before a system goes live.

## 19.6 Problems for the proof reader

**1 · Minimal clash.** Remove each of the four opening axioms in turn. In which cases can the completed handover have an instance? Provide a witness where possible.

**2 · Two names.** Every handover has at most one buyer recipient. A handover has two named recipients known to be buyers. What extra premise forces a clash? What would a maximum-count shape do on a graph with two distinct IRI values and no prior merging?

**3 · A counterfeit proof.** A developer proves that every recorded allocation is at most 500. Does this prove that a receipt of 500 has never been overused?

### Proof sketches

**1.** Removing the first changes nothing because the fourth supplies a recipient. Remove the second and a carrier alone works. Remove the third and one recipient may belong to both classes. Remove the fourth and a buyer alone works. The latter three axioms form a sufficient core for the clash when $H$ is inhabited.

**2.** State that the two names denote different individuals. Without this, they can co-refer. A shape counting distinct value nodes in the unmerged data graph can already reject the two values. That result concerns the submitted representation.

**3.** Two allocations of 400 each satisfy the developer’s statement and together exceed 500. The induction above uses a running residual shared across all allocations against one receipt. A per-row bound omits the very relation that needs protection.

Proof has given us a precise account of a limited guarantee. The next chapter turns to requirements whose meaning depends on an external text, a jurisdiction and a date.
