# Rule Table K and settlement

The supplier owes the grocer forty cartons. Before the van is loaded, a second merchant’s driver mistakes the shop for the delicatessen next door. He leaves forty cartons of exactly the right article in the grocer’s yard. Count the cartons, weigh them, photograph them from the street. Everything visible about them answers to the description on the order.

Has the supplier performed?

The question exposes a weakness in the attractive proposal that a task is done when the desired state obtains. A state can obtain by accident. We need to know what would count as a result, on whose account it occurred, which undertaking it was directed to and how the institution came to accept the evidence. The word *settlement* earns its place by keeping all four questions in view.

## 8.1 The lock and the key

Chapter 1 gave us the lock $\kappa=\langle L,M,R,C\rangle$. Think of the key as a particular candidate result with its evidence. The lock can be chosen before anyone attempts the work. The key must fit both the lock and the particular terms $\phi$.

**Locus.** Classify the object whose condition would answer the claimant. The movement of goods belongs to $S_1$. Lifting a hold belongs to $S_2$. Delivering an informational circular may concern $S_{3a}$. Supplying an agreed machine-readable specification may concern $S_{3b}$. A job described loosely as “send the order” can refer to placing a binding order or to forwarding a copy for information. Until we resolve that distinction we have no unique lock.

**Mode.** EXIST calls for a specified occurrence or state. ABSENT calls for the specified condition to have ceased or to be absent in the required scope. HOLD calls for a condition over an interval. Removing an obsolete name from a current index is compatible with preserving every historical occurrence. Include the scope in $\phi$.

**Reach.** SELF stays within the defined operation. UPTAKE requires the stipulated result at a named destination. REACH extends it across a population of relevant holders. The word *uptake* covers several tests in practice. Reaching a mailbox, a human understanding a proposal and a warehouse disabling a slip are distinct thresholds. Chapter 4 explains why the content must specify which one applies.

**Consumption.** LIN prevents reuse of the same capacity beyond what is available. SHR allows reuse for compatible purposes. A payment can be divided. A particular reply may be required separately for each application. A published weather observation can be consulted by many operations without running out.

## 8.2 How the table derives a gate

Table K is a design proposed in this book. It takes a resolved target, a normalised operation, the destinations and the resource rule from an adopted register. A register entry must distinguish an ordinary fulfilment from a reversal. That distinction matters even where two actions leave the same balance.

| Required result | Lock in order $L,M,R,C$ | Evidence route |
| --- | --- | --- |
| Hand over the oil | $S_1$, EXIST, UPTAKE, LIN | OBS at receiving bay |
| Deliver an advisory circular | $S_{3a}$, EXIST, UPTAKE, SHR | OBS at destination |
| Withdraw a distributed pick | $S_2$, ABSENT, REACH, SHR | PAIR |
| Extinguish a debt by performance | $S_2$, ABSENT, UPTAKE, LIN | OBS of applied payment |
| Maintain a stock floor | $S_1$, HOLD, SELF, SHR | OBS with interval coverage |

The first question is whether a previously externalised institutional act must be undone. If so, use **PAIR**. Require a competent counter-act and the notices or deactivations specified for the affected holders. This rule has priority over an ordinary reading of the issuing database.

Otherwise look for a designated independent observation of the result. If there is one, use **OBS**. If the practice relies instead on a named competent witness, use **ATT**, a written attestation open to challenge. If the required source is unavailable today, preserve that failure. A broken sensor cannot appoint the performer as a witness.

### Why the four entries alone can be insufficient

Construct two cases. A creditor receives the agreed payment. A creditor releases a debtor by a one-use signed instrument and the practice requires notice to that debtor. Both can be described as $S_2$, ABSENT, UPTAKE, LIN. The first is an ordinary discharge. The second withdraws a claim by an institutional act. Under these terms only the second requires evidence of that act and of its communication.

Any function taking only those four entries must return the same answer in the two cases. We therefore derive the gate from the resolved operation and the register as well as the tuple. This is a useful limit on compression. When two examples collapse to the same code, see which remaining decisions still distinguish them.

## 8.3 Three ways a result can fail

Let $m$ denote a candidate result. Define a relation $D(m,o)$ for a result that counts towards what is owed.

$$
D(m,o) \iff
\operatorname{Fits}(m,\phi,\kappa)
\land \operatorname{ImputedTo}(m,b)
\land \operatorname{AllocatedTo}(m,o).
$$

For a partial result, *fits* includes the permitted contribution and its unit. A separate aggregation test asks whether the credited results cover the full terms. The relation is a model of performance under the stated practice. An office still needs evidence before it can responsibly assert that the relation holds.

The mistaken neighbour’s delivery fails imputation and allocation. An authorised carrier can deliver the correct goods for the same supplier to the same buyer against next week’s order. That performance may fail only allocation to this week’s order. Finally the right carrier can deliver against the right order with two cartons damaged. Some units fail conformity. Treating all three cases as a shortage loses the reason to take three different next steps.

### The attempt proposition

Write $\operatorname{Exec}(\pi)$ for execution of an attempt. Consider a transfer whose entire local trace is identical in two histories. In one, the receiving service admits the new schedule. In the other, it discards it. Nothing in the local execution trace distinguishes them. When admission is required,

$$
\operatorname{Exec}(\pi)\ \not\Rightarrow\
\operatorname{Settled}(o).
$$

This is a counterexample to a general inference. It leaves room for a special case in which the act owed is precisely a local entry and a competent entry has constitutive effect. The clerk’s claim that she has made the entry can still be checked against the register. It is the undertaking that sets the boundary.

## 8.4 A payment that vanishes twice

One transfer of 500 arrives. Two invoices of 500 are open. A matcher asks, for each invoice, whether a payment of 500 from this customer exists, finds that it does, and marks both paid.

The proposition that the transfer occurred can be used in two proofs, ten audit reports and a training exercise. What is limited is the amount available for appropriation. In the terminology of [linear logic](https://plato.stanford.edu/entries/logic-linear/), the distinction worth borrowing is control over reuse of a premise as a resource. Ordinary classical logic can also express the constraint explicitly.

Let $q_r$ be the capacity of receipt $r$ and $x_{ri}$ the portion applied to claim $i$. In a common unit enforce

$$
x_{ri}\geq0,\qquad \sum_i x_{ri}\leq q_r.
$$

A receipt of 500 allocated as 300 and 200 is exhausted. If both claims were for 500, the residuals are 200 and 300. A later receipt of 200 can clear the first. Re-reading the original 500 cannot clear the second. If a receipt is reversed, preserve its historical allocations and apply the practice governing reversals. Reusing an old identifier to erase a payment would make a past statement incomprehensible.

Two processes can each observe 500 available and both allocate it. The inequality must hold at the instant the allocations take effect. The next chapter designs that boundary.

## 8.5 The grocer’s evidence, minute by minute

At 14:05 the receiver counts thirty-eight distinct sound cartons. The first observation contributes 38. At 14:07 the phone call reports the same shortage. It contributes information about the dispute and zero additional cartons. At 14:42 two new units are examined and accepted against the same order. At 15:10 the office receives the second signed observation.

| Time | Quantity justified at the dock | Quantity supported in the office if the first report is already there |
| --- | --- | --- |
| 14:05 | 38 | 38 |
| 14:07 | 38 | 38 |
| 14:42 | 40 | 38 |
| 15:10 | 40 | 40 |

A delay in reporting can delay a justified judgement without delaying performance. Conversely a timestamp of 14:42 typed by a clerk at 15:10 is a claim about an earlier event. Its force depends on the source. In this example the receiver observed the handover independently and the office can verify the origin of her report.

Now change the facts. At 16:00 the grocer shows that one of the second pair had already been counted. The office has grounds to reconsider. Preserve the judgement made at 15:10, the evidence then available and the later challenge. Recompute the supported count as 39 if the overlap is established. The deadline remains 15:00.

## 8.6 Finality and challenge

An enterprise cannot conduct all its business as if each earlier conclusion were permanently beyond reconsideration. Neither can it recalculate every closed period without regard to reliance. Distinguish the evidential judgement, the rule for challenging it and the form of remedy after a cut-off.

Suppose the depot allows direct reconsideration until the end of the shift. After that, discrepancies must be entered as adjustments linked to the closed shift. The duplicate carton discovered at 16:00 and the same discovery next morning could justify the same historical conclusion. They lead to different authorised entries. Finality governs which intervention is available. It supplies no missing carton.

A **defeater** is evidence or a circumstance that removes the warrant for an earlier conclusion. Discovering that the witness relied on the dispatch label defeats independence. It may leave the actual count uncertain. Finding a dated photograph of the duplicate seal might positively support a revised count. These outcomes deserve different words in the register.

### A claim that is no longer wanted

Before the driver returns, the grocer learns that the dinner for which she needed the last two cartons has been cancelled. She has enough oil for ordinary trade. The supplier asks whether he may close the order.

Under the original undertaking the grocer’s changed plans are insufficient to establish performance. She may still insist on delivery. Now suppose she is competent to release the supplier and does so under the accepted procedure. The register should explain that the final two were released. A warehouse report should still say that only thirty-eight arrived. A performance report should identify the basis on which the outstanding quantity was reduced.

In an internal task system a different ending can be appropriate. The clerk had been asked to reserve a place at the dinner. Its organiser has definitively cancelled the event. Under a rule allowing tasks with a lost purpose to be retired, the desk may record the reservation task as moot. It cannot claim to have secured a seat. Nor can that disposition release the oil supplier from the quite separate undertaking.

Compare the histories.

| History | Cartons handed over | Basis for no further delivery |
| --- | --- | --- |
| Second trip succeeds | 40 | Performance |
| Buyer releases the balance | 38 | Competent release of two |
| Dinner cancelled, buyer silent | 38 | None established |

A list of tasks with no further action might combine the first two histories. A study of supplier reliability needs to distinguish them. A study of lost sales needs the reason for the second. Information discarded by a single completion flag is surprisingly hard to recover later.

### Judgement at a particular time

Write $J(o,\tau)$ for the office’s best supported disposition at recording time $\tau$. Let $t_1$ denote 15:10 and $t_2$ denote 16:00. The register can then show both judgements.

$$
J(o,t_1)=\mathrm{SETTLED},\qquad J(o,t_2)=\mathrm{DISPUTED}.
$$

The second entry records a challenge to the first. The two entries can coexist even though the handover itself has only one history.

When is a challenge strong enough to change the current disposition? An unsigned rumour and the grocer producing two copies of one serial number need different treatment. A practice can record every challenge, reserve immediate suspension for specified grounds and require a competent decision before reversing an allocation. The status of a challenge and its effect on a settlement are separate facts. This keeps a customer’s right to question a result from becoming an automatic power to erase a duly established performance.

## 8.7 Problems in deriving closure

**1 · Phone call.** A buyer asks to be telephoned and told the revised delivery time. The telephone service reports a connection lasting eleven seconds. Derive the lock for communicating the information to this buyer. Compare an undertaking merely to attempt a call.

**2 · Partial allocation.** Two orders require 24 and 20 cartons. One authorised shipment of forty arrives. The allocation rule gives priority to the older order of 24. Calculate what remains. What would change if the goods were a single indivisible assembly?

**3 · Three caches.** An offer is withdrawn. The issuer confirms withdrawal and two channels return *unavailable*. The third times out. Can the issuer conclude that the act was withdrawn? Can the issuer assert operational recall throughout the network?

### Worked answers

**1.** One defensible lock is $S_{3a}$, EXIST, UPTAKE, LIN for an individually owed communication. The connection is compatible with a wrong number or an exchange that omitted the new time. Use the predesignated recipient evidence or the agreed attestation. An undertaking to attempt a call could instead be satisfied by evidence of dialling the specified number in the required interval.

**2.** Allocate 24 to the older order and 16 to the younger. Four remain due on the younger. With an indivisible assembly one must test eligibility and assignment of the whole. A fraction in a spreadsheet cannot perform the function of a complete machine.

**3.** A competent withdrawal can be established under a rule giving local effect to that act. Check that the two observations concern the right offer and the required form of deactivation. The third remains unresolved. A temporary timeout proves neither continuing availability nor successful recall. The paired undertaking remains open.

Appendix B gives the compact decision procedure. Appendix C lets you run the allocation argument with a duplicate observation and a competing order.
