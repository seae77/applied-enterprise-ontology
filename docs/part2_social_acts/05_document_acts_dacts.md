# Document acts and the life of a copy

On Monday at two in the afternoon, an automated bridge between a distributor’s order system and its contract warehouse exports the day’s picking instructions. Each order becomes a small file. The files are placed on the warehouse’s server, where the warehouse’s own management system collects them a few minutes later and turns them into pick tasks.

At four, a customer telephones to cancel one of those orders. The clerk opens the order and cancels it. The order system does everything it should. The status becomes cancelled. The reserved stock is released. The payment authorisation is voided. The customer receives a confirmation. Every record under the distributor’s control now agrees that the order has been cancelled.

On Tuesday morning a warehouse worker picks the goods, packs them and hands them to the carrier.

In the morning’s dispute the warehouse manager lays a picking slip on the table. “Show me what you expected my colleague to do differently.” For the first time the clerk sees the back of the slip. It contains a telephone number for queries, a batch code and a time of issue. There is no place for an expiry time. The picker has no terminal.

![An order is copied to a warehouse and printed. The cancellation never travels to the picker.](../images/holdings.svg)

*Figure 5.1* The branch that carries the cancellation ends at the distributor. Follow the other branch to find the intervention that is still possible.

## 5.1 The work performed with a document

Compare four operations on an inspection certificate. A trainee prepares it. An inspector signs it in an exercise. A competent inspector issues one for an actual load. A colleague makes a photocopy for the archive. Each operation can put apparently identical words and marks on paper. Only the third, under our arrangement, certifies the load.

A **document act** is an act performed by means of a document. We are interested in the cases in which performing it changes a right, a duty, a power or another institutional position. The [Document Acts Ontology](https://ontobee.org/ontology/d-acts) and its [source repository](https://github.com/d-acts/d-acts) provide a point of comparison for this account. We will separate the carrier, the content, the act and its continuing effect even when a single business noun covers all four.

Consider a digitally signed schedule. If the agreement makes deposit with a registrar necessary, a signature may be a necessary intermediate step. The registrar can reject an incomplete schedule. There is a signed document, a real act of signing and a failed application. The applicant can truthfully say “I signed” while the registrar truthfully says “No appointment was made.”

## 5.2 What passes from a draft into force?

A depot writes a six-hour limit for a picking permit into a draft. At 10:00 the authorised committee adopts that revision with effect at noon. At 11:00 an editor changes six to eight in the working file. At 13:00 a disk fails.

Ask the permit desk for the applicable limit at 11:30 and at 12:30. If yesterday’s limit was four hours, the answers under this procedure are four and six. Nobody adopted eight. The disk failure may make it hard to establish what happened. It is absent from the list of events that bring a limit to an end.

Write $i$ for the adopted content, $e$ for the act, $n$ for the rule, $a$ for the acting body and $t$ for the time of adoption. The following is a necessary condition in this practice.

$$
\operatorname{Adopts}(e,a,i,n,t)
\Rightarrow
\operatorname{Competent}(a,e,t)
\land \operatorname{Available}(i,t)
\land \operatorname{Binds}(e,i,n).
$$

The arrow points one way. A competent committee can consider exactly that draft and vote it down. A model that infers adoption from the right participants and the presence of a file has lost the vote. Record both the act and its effective date. A procedure can postpone the latter, as this one does.

A further subtlety arises if the committee adopts “the table published each morning by the exchange”. It has adopted a method of selection. Tomorrow’s table can affect tomorrow’s permits without a fresh committee vote. Reconstruct the adopted reference, the rule for selecting an edition and the edition actually applicable. Pinning Monday’s table forever would misrepresent the decision as seriously as silently editing a fixed schedule.

## 5.3 Four senses of a right

A supervisor says that the warehouse has a right to release the load. Ask what changes for the driver. Hohfeld’s vocabulary is useful precisely because it forces a second position into view. The [analysis of rights in the Stanford Encyclopedia](https://plato.stanford.edu/entries/rights/) develops the four pairs.

| Position of the first party | Correlative of the other | Example under depot rules |
| --- | --- | --- |
| Claim | Duty | Buyer can insist on handover. |
| Liberty | No claim to the contrary | Driver may use either open gate. |
| Power | Liability to change | Inspector may impose a hold. |
| Immunity | Disability | A trainee cannot lift the buyer’s protection. |

A **liability** here is exposure to another party’s exercise of a power. It can be welcome. A buyer may be able to release a debtor from an undertaking. A **disability** concerns the absence of the power to bring about the relevant change.

The liberty example is easy to overread. The driver is under no duty to the depot to avoid the west gate. Does the depot owe it to him to keep that gate open? A further claim would be needed. If the depot shuts the gate for repairs, the driver may still be at liberty to use any gate that is open. A route planner should distinguish a permission, a guarantee of access and an observation that the gate is open right now.

## 5.4 Drawing the holder graph

In a smaller depot the clerk who took a cancellation call knew that the picking slip was already on a clipboard. She walked over to have it pulled. The knowledge of where the copies were lived in her head. So did the knowledge that pulling the slip was part of cancelling. A new office ten miles away would need a way to preserve that knowledge.

Let $\mathcal H_t$ be a graph at time $t$. A node is a holder in a capacity that matters to the case. An edge records transmission or derivation of a particular version. A warehouse and a picker can be different nodes even when the picker is an employee of the warehouse. The question is whether the office can still prevent action at the picking bench.

A useful edge records the issuing holder, receiving holder, version, time, permitted onward use and the route by which it can be withdrawn. Include a transformed copy when it can do the same work. A barcode on a tray may suffice to authorise a move after the file that generated it has gone.

Distinguish **validity**, the standing of the authority under the rules, from **liveness**, the capacity of a particular copy to cause action at a particular holder.

| Authority in force | Copy usable | Example |
| --- | --- | --- |
| Yes | Yes | Current instruction at the bench |
| Yes | No | Approved issue stranded in a failed queue |
| No | Yes | Cancelled pick still on the clipboard |
| No | No | Superseded slip marked void and archived |

Only the third line explains Tuesday morning. A query restricted to valid orders misses it by construction. A search for every historical copy brings back a mountain of harmless archive material. Start with channels that could still cause action.

## 5.5 The return journey of a claim

A pricing routine computes a selling price for an article and writes it to the shop. A market-monitoring routine, built by someone else, gathers “observed market prices” from a set of web pages in order to check that the distributor’s prices are in line. Among those pages are the distributor’s own shop and a reseller’s page that copies from it. The monitor reports that the market price of the article is, remarkably, exactly what the pricing routine set, confirmed by two sources. The pricing routine reads the monitor’s history as evidence and holds its price with increased confidence.

Follow the arrows backwards from the two observations. They meet at the distributor’s original price. The reseller’s page can be excellent evidence that the reseller has copied the new price. It adds little to an estimate of what an independent shop would charge. Independence is relative to the proposition under review.

This gives us two searches over closely related records. When withdrawing a directive we follow the edges forwards to the places where it might still act. When testing a report we follow the edges backwards to the places where its information originated. Both searches need a stopping rule. For a report, stop at an observation or an authority that actually answers the question. For withdrawal, stop at evidence of deactivation, expiry under an enforced rule, or a recorded limit on what is known.

## 5.6 Cancelling at four

At 16:01 the distributor can record the valid withdrawal. At 16:03 the warehouse desk confirms removal of the electronic task. At 16:04 it reports that a paper slip went to the floor at 15:58. The picker is away from the desk. At 16:11 a supervisor recovers the slip and checks that the parcel has yet to leave.

The first event can end the authority. The last can finish the operational task of making the withdrawal effective throughout this network. Between them we can tell the customer exactly what has been accomplished. If the parcel has already left, a truthful answer may create a new task of interception. Billing a customer who validly cancelled requires its own basis. A physical dispatch alone supplies none.

### How far is far enough?

Any instruction that has left the building may have been forwarded, printed, photographed or cached by parties you will never know. Requiring acknowledgement from every holder before a cancellation counts means cancellations never complete, or you spend more on tracing than the orders are worth.

Bound the undertaking. In the depot example the parties register the office, the terminal and the clipboard as operational destinations. They require the warehouse to identify further operational copies. The archive is excluded because archived slips cannot be presented for picking. A newly discovered subcontractor is evidence that the boundary was incomplete. Record the discovery and reconsider any conclusion that relied on completeness.

A short lease on an instruction reduces the time in which an unreachable holder can act. It also makes a network outage capable of stopping good shipments. A firm can choose a check at handover, an earlier cut-off for same-day cancellations or a staffed recall process. The costs fall on different people. Ask who waits, who pays for a wasted trip and who bears the residual risk before declaring one design superior.

## 5.7 Workshop with a warehouse clerk

**1 · The third copy.** A release goes to the desk and to a printer. The printer reports success twice. The desk reports cancellation. How many holders remain to be checked?

**2 · The changed edition.** A policy refers to “the schedule in force at dispatch”. The customer ordered on Monday. A new schedule took effect on Tuesday. Dispatch occurred on Wednesday. Name the two records needed in addition to the original order.

**3 · A liberty or a claim?** Write two agreements that both allow the driver to use the west gate. Only one should require the depot to open it.

### Answers

**1.** The office has evidence about the desk. Two print acknowledgements could describe a retry, two pieces of paper, or a report duplicated in transit. Determine where usable output went, including a reprint tray and any picker who collected it. Holder count cannot be recovered from acknowledgement count alone.

**2.** Find evidence of the Wednesday dispatch and the effective history of the schedule, including any intervening replacement. Under the stated selection rule Tuesday’s edition applies if it was still in force on Wednesday. A copy downloaded on Monday is evidence of what the buyer could then read.

**3.** “The driver may use either gate while open” leaves a choice among available gates. “The depot shall keep the west gate open for the driver from two until three, and the driver may use it” adds a directed duty. Its fulfilment can be tested even if the driver chooses the east gate.

The depot now knows who can change a position and how far copies can travel. It still needs an answer to a more ordinary question. When a condition is wrong, whose job is it to put it right?
