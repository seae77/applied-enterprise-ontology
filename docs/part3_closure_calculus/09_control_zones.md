# Who may change the register?

At the end of Chapter 8 two clerks saw a receipt with 500 still available. Each applied 500 to an invoice. Ask either clerk to show the figures on which she relied. Both can produce an accurate statement. Ask why the firm disposed of 1,000. Neither statement contains the answer.

A review meeting often begins with the question “Which clerk made the mistake?” In this case both were entitled to propose their allocation. Both could even demonstrate that their proposal was admissible at the time they checked. The firm allowed two judgements about an earlier state to take effect together in a later state. Where should the second proposal have met resistance?

## 9.1 Three responsibilities

The political analogy of a separation of powers suggests a useful design question. Can someone who wants a particular decision also define the test, supply the entire evidence and make the decision effective? The following division is a software design. Its three zones describe responsibilities in the path of an act. Chapter 3’s three strata describe what the act concerns.

![A proposal goes to a checker, informed separately by authority and observation, then to a writer and its register.](../images/zone.svg)

*Figure 9.1* A proposal carries an evidential claim. The checker can obtain its grounds independently, and the writer must still test the current state.

**Zone A proposes.** A clerk, a language model, a batch matcher or a combination of these can assemble a candidate. A useful proposal names the result sought, the subject, the principal, the evidence references and the intended effect. A free explanation can help the next reader spot a mistake.

**Zone B checks.** Given the relevant facts and the adopted rules, it reconstructs the decision. It resolves identity, checks that the proposed act falls within a grant, asks whether the required evidence is present and determines any additional conditions. When a correction changes the target or amount, return a new proposal for checking. An invisible repair halfway through would leave the approval attached to the wrong object.

**Zone C commits.** A small writer alone is empowered to make the relevant change. It checks that the decision applies to this exact operation under still applicable conditions. It records the disposition and its grounds together with the change whenever the same transaction can cover them.

Putting three names on three functions in a single program changes little if all callers can write the register directly. Conversely, an office with two people and a well-designed register can implement the three responsibilities. Identify the ordinary route, exceptional route and manual correction route for every consequential change.

## 9.2 Grounding at two points

Before work starts, an authorised party fixes the terms and the admissible evidence. When work is claimed complete, an observation independent of the performer’s account reaches the result. Either point can be missing.

Suppose the order clerk cannot tamper with the carrier’s portal but can change *delivered* to *dispatched* in the task definition after seeing a delay. An honest reading can now satisfy a weaker standard. Conversely imagine an immutable undertaking paired with a portal that simply republishes the clerk’s declaration. The goal is excellent. The evidence is circular.

This gives a practical test. Ask whether the performer could produce precisely the accepted evidence in a history in which the agreed result did not occur. A carrier’s van-location report could be identical with or without handover. It might answer a query about arrival at the gate. To establish receipt we need more.

A witness can still be mistaken. A receiver may overlook a damaged carton. Independent evidence earns the clerk a reason to act under stated precautions. It leaves room for the challenge and correction described in Chapter 8.

## 9.3 The race reconstructed

Let the receipt start at revision 17, with an unallocated amount of 500. The two proposals identify different claims. For clarity each consumes the full amount.

| Time | Clerk L | Clerk R |
| --- | --- | --- |
| 10:01 | Reads 500 at revision 17 | Reads 500 at revision 17 |
| 10:02 | Check passes | Check passes |
| 10:03 | Applies 500, creates revision 18 | Waits |
| 10:04 | Receives confirmation | Finds revision 17 superseded |

One implementation makes the following conditional change within a transaction. The amounts are positive integers in a common minor unit. The caller has already established the unit and the claimant.

```sql
UPDATE receipt
   SET remaining = remaining - :amount,
       revision  = revision + 1
 WHERE id = :receipt
   AND revision = :seen
   AND :amount > 0
   AND remaining >= :amount;
```

If exactly one row is affected, the writer must also insert the allocation and update the correct outstanding claim within the same transaction. Check the claim’s capacity too. If either update fails, roll back the lot. A zero-row result could reflect a stale revision, an unknown receipt or inadequate funds. Inspect the current state before explaining it.

Now alter the requests to 200 and 300. The same version check may turn away the second clerk even though both allocations would fit. Re-read the balance, recheck the second proposal and try it against the new revision. This is the cost of the conservative concurrency rule. A rejected attempt can be entirely legitimate work.

## 9.4 A reply lost in transit

At 10:03 the register commits and the acknowledgement disappears into a network failure. Clerk L presses the button again. A second request with a fresh name poses a different problem from a request repeated under its original identity.

Assign an operation identifier when the clerk forms the intent to allocate. Persist that identifier, the exact terms and the disposition in the same transaction. A repeat carrying the same identifier and terms can be answered from the first result. A repeat carrying the same identifier with a different amount is a conflict. Make uniqueness effective where competing requests meet.

There are two independent questions here. Was the original request repeated? Was the same economic resource consumed by two distinct requests? An idempotency key answers the first. The capacity constraint answers the second. Asking one check to answer both is a common cause of double credit.

### Across an organisational boundary

A warehouse cannot generally include an independent carrier’s dispatch in the same local transaction as its own register entry. It can atomically record an intention and an outgoing message, then have a separate worker deliver that message. A receiving service that recognises the operation identifier can avoid acting twice on retries. Otherwise a timeout may require reconciliation before a second dispatch.

Follow the states in plain language. The request has been recorded. It has been transmitted. The carrier has acknowledged intake. A truck has been assigned. The consignment has left. The customer has taken delivery. Each assertion can become true at a different time. Restrict the visible promise to the last state independently established.

## 9.5 Who watches the checker?

The principal adopts the rule used in Zone B. The checker’s author may propose an amendment. The operative edition changes only through the recognised procedure. In particular, a candidate change to the checker should be judged under an already authorised rule. Applying the candidate to itself gives the proposal power to decide the question under review.

Take a real case that ought to be refused, such as the second attempted appropriation of an exhausted receipt. In a controlled copy of the register, observe the result at the writer. A red warning on screen followed by a changed balance is an instructive failure. Also try an authorised partial allocation. A writer that rejects everything is easy to defend in a demonstration and impossible to use.

The same lesson applies to human override. A supervisor with exceptional authority can have a narrow, dated route for a stated purpose. Record what the supervisor actually overrode, who may review it and what remains to be established. Permission to continue shipping during a communications failure does not magically establish receipt.

## 9.6 Design studio

**1 · The wrong edition.** A proposal is checked under rule 6. Rule 7 takes effect before the writer acts. Give two legitimate rules for deciding which edition applies.

**2 · One account for all three zones.** The checker runs in a separate process. Its database account can alter both its own rules and the allocation table. What has the separation achieved? Describe one repair that reaches the authority boundary.

**3 · Lost confirmation.** A sender times out after requesting dispatch. The recipient supports lookup by order number, but multiple dispatches per order are legitimate. What would make a retry safe?

### Discussion

**1.** The practice could grandfather decisions for a defined period, binding each to the edition and facts reviewed. Or it could require the current rule at the instant of the write. Under the first, establish that this decision still qualifies. Under the second, reassess it. The programmer cannot determine the business choice by looking at which edition is cached.

**2.** Separate processes may improve diagnosis and reduce accidental coupling. The account still combines powers. Have the checker read an adopted edition and return a bounded decision. Restrict application of that decision to the writer and reserve rule adoption to its proper authority. Check the actual permissions at the register.

**3.** Obtain an identity for this dispatch, evidence of its disposition and a recipient rule recognising repeats of that identity. Order number alone would incorrectly suppress a legitimate second instalment. If the carrier supplies no such mechanism, reconcile the uncertain request with the carrier before risking duplication.

We can now ask how to represent the register itself. The next four chapters use the same order to distinguish the meaning of a graph, its storage, the admissibility of a submitted record and the vocabulary shared with other institutions.
