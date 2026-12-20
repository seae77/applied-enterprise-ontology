# Semantic drift and realism

*At 14:07 the grocer calls. “I owe you a signature,” she says. “You owe me two cartons.”*

The order is for forty cartons of olive oil. The supplier’s clerk can see forty on the order, forty on the dispatch note and forty beside a green tick on the carrier’s screen. The grocer has counted thirty-eight. The driver has already left. If you were the clerk, what would you ask first?

One useful question is surprisingly small. *Where did the third forty come from?* The carrier’s screen might report a count made at the receiving dock. It might instead display the quantity on the label that the driver scanned. If the label was printed from the dispatch note, the screen tells us that the driver found the right label. It adds little to what we know about the contents of the pallet.

Imagine that the clerk can summon a second van. Sending it now could make good a shortage. It could also deliver two cartons the grocer already has. Waiting for the driver’s return might settle the question after the grocer has run out of stock. The cost of acting and the cost of waiting are both real.

> **The problem of this chapter**
>
> Which propositions can be true together when two competent people disagree about whether a delivery is complete?

We shall keep the people and the order fixed and vary the history of the delivery. By the end you should be able to explain why an accurate record can mislead, identify the first thing that needs repair, and give a counterexample to a proposed rule for closing an order.

## 1.1 When a field changes its meaning

The dispatch clerk enters the quantity expected on the van. The carrier imports it into a field called *quantity*. At the dock the driver scans the pallet label. The carrier adds a time and returns the field unchanged. The supplier’s portal displays it under *received*. Each program has preserved the integer perfectly.

![The order supplies forty to the label and the portal. A separate count at the dock gives thirty-eight.](../images/flow.svg)

*Figure 1.1* Follow the value, then follow the observer. The scan dates an encounter with a label. Its time says nothing about when someone last counted the cartons.

**Semantic drift** occurs here when the interpretation of a representation changes as it travels, while its consumers continue to treat the old and new interpretations as interchangeable. An engineer who compares the incoming and outgoing integers will find no discrepancy. An engineer who asks which question each integer answers will find it immediately.

Consider the converse. Suppose the carrier transmits *four* and the portal displays *forty*. The carrier reports cases of ten cartons and the portal converts cases to cartons. Given intact cases and the correct conversion, the different numbers express the same quantity. Equality of values is therefore a poor test in both directions.

### A simple diagnostic

Read each field aloud as a whole sentence. “The supplier undertook to deliver forty cartons.” “The clerk expected forty to leave the depot.” “The grocer counted thirty-eight on the dock.” Once the subjects, verbs, units and occasions have been restored, the apparent contradiction disappears. All three statements may be true. A shortage is still possible, and investigating it is now a well-posed task.

## 1.2 What would survive deletion?

Imagine a power failure that destroys the supplier’s only local copy of the order. The grocer still has her copy. The van is still on the road. Under the agreement in our example, destruction of a local record has no power to release either party.

The **deletion test** asks what would survive the loss of a specified representation, with other causes of change held fixed. We use it as a thought experiment. Nobody needs to erase a production record. Its value lies in forcing us to say exactly what we imagine losing.

| Stratum | What we are considering | What survives here |
| --- | --- | --- |
| Material $S_1$ | Cartons, van and journey | The van continues its journey. |
| Institutional $S_2$ | Duty to deliver and the grocer’s claim | Each party retains its position. |
| Informational $S_3$ | The stated terms of the order | The grocer’s copy still carries them. |

This distinction between **carrier**, **content** and **referent** will run through the book. The paper carries a description. The description is about a consignment. The consignment can be wet although the paper is dry. The paper can be in Geneva while the consignment is elsewhere. The description can be inaccurate in a way in which a piece of paper cannot.

Now remove every inscription of the order, every stored copy and every surviving recollection of its terms. We lose the particular means by which we could recover the wording. Whether the duty survives is a further question about the institution. Even if it survives, the parties may be unable to establish what was due.

### Where the test needs care

Suppose instead that the parties have given an authorised cancellation in a particular register the power to end the order. A clerk performs that act. Comparing this event with a disk failure changes two variables at once. One must distinguish the disappearance of a representation from the exercise of a power, even when a single keystroke brings about both.

## 1.3 The railway test

Take the computers out of the story. Imagine a freight office in 1850. A clerk writes an undertaking to carry fifty barrels of wheat to a merchant. The two parties adopt the terms in the manner their trading house recognises. An apprentice makes ten faithful transcripts for the stations on the route.

Does the railway now owe the merchant five hundred barrels? The obvious answer conceals an interesting difficulty. The clerk has produced ten things that did not exist before. They may be numbered, misplaced, found, read aloud and used by different people. A theory of the transaction ought to say what has multiplied and why the duty has stayed the same.

### Copies and repetitions

Imagine two further scenes. In the first the apprentice copies the same undertaking a second time because ink has run across a page. In the second the merchant orders a second consignment on precisely the same terms. The parties repeat the act that bound them the first time. We can arrange for the resulting pages to bear exactly the same words in both scenes.

In one history the railway owes fifty barrels. In the other it owes a hundred. Neither the number of sheets nor the wording alone can decide between them. We need to know how the sheets entered the transaction and which undertaking each records. The relevant unit of counting is determined by the question.

> **The 1850 test**
>
> Give an account of the transaction that a stationmaster could use. Then ask which features of the software preserve the distinctions the stationmaster relied on.

A modern order service faces this problem when it receives a message twice. The buyer may have repeated a request because the acknowledgement went missing. She may equally have placed another order. Combining all requests with the same contents will lose genuine business. Treating every arrival as a fresh undertaking will duplicate business.

The useful record ties each message to the act it is intended to convey. An identifier assigned to that act, together with a rule for reusing it on retries, can preserve the distinction. An identifier assigned afresh to every incoming packet answers a different question.

## 1.4 A standard and a debt

Return to the grocer. The depot has a standing rule. Every dispatch must be traceable to an order. At midday an inspector finds a pallet with a blank label. Who now owes whom a replacement label, and by when?

It is easy to invent a plausible answer. The warehouse manager should ask the packing clerk to print one. Yet the traceability rule alone leaves room for several arrangements. A supervisor might have to identify the pallet before the clerk can act. A different rule might require the supplier to take it back. A pallet that ought to be identifiable does not by that fact acquire a particular person who owes a particular remedy.

### Two uses of “ought”

We use *Seinsollen* for an ought-to-be, a requirement on the way things stand. We use *Tunsollen* for an ought-to-do. The directed form of the latter gives someone a claim against someone else for a performance. The book uses these terms to ask two separate questions. What condition should obtain? Who is answerable to whom for bringing it about?

A further rule could say that once the inspector records a missing label, the shift supervisor owes the dispatch manager an identification before the van leaves. This rule supplies the missing connection. If it was already in force, the finding may trigger the duty without a fresh instruction.

### The parties matter

An undertaking by the supplier to the grocer has a direction. The grocer can ask for the goods as something due to her. A passer-by who also wants the shop stocked occupies a different position. Reinach’s account of promising brings this correlation between claim and obligation into focus. We use it here without assuming that every commercial duty originates in a promise.

Suppose the grocer releases the supplier from the outstanding two cartons under a rule allowing her to do so. The position between the parties changes. The quantity received does not. A model with a single field called *complete* has already lost the distinction between performance and release.

## 1.5 What would count as delivery?

The grocer proposes a test. “Put forty sound cartons of the agreed oil into my custody at the shop by three. I do not mind how many trips it takes.” We shall assume the supplier accepts, partial deliveries count, and no earlier loss or delay has a separate consequence. The test gives us a way to compare attempts that look quite different.

An **attempt** is an occurrence directed towards an end. A **settlement-maker** is whatever fulfils the condition owed, with the right attribution and allocation. Here it is the supplier’s handing over the agreed quantity, possibly in instalments. The receiving note can help us find out whether this happened. The grocer could have received the goods and lost the note.

![The driver hands over thirty-eight cartons, a second trip adds two and the confirmation reaches the office later.](../images/timeline.svg)

*Figure 1.2* Three times matter. The first trip ends at 14:05. The required quantity is reached at 14:42. The office learns this at 15:10.

### Can the office close the order at 15:10?

Suppose a second driver brings the two missing cartons at 14:42. The grocer adds them to the thirty-eight and independently records the full count. The connection to the office is down until 15:10. Has the supplier performed late?

Under the stated terms, the answer is no. The deadline applies to the handover. The later observation can warrant a conclusion about the earlier event. If a separate undertaking required confirmation in the office by three, that undertaking would need its own assessment. We could then have one timely performance and one late confirmation.

The distinction protects both parties. A slow reporting channel should not turn timely delivery into a breach of our rule. A fast one should not turn an early announcement into a delivery.

## 1.6 Writing the condition precisely

We need a compact way to carry the grocer’s test from one stage of the argument to the next. Specify what is owed, who owes it, who can claim it and what would count as performance. In the notation used throughout the book,

$$
o = \langle \phi, b, a, \kappa \rangle
\qquad
\kappa = \langle L, M, R, C \rangle .
$$

Here $\phi$ states the particulars, including the oil, quantity, place and deadline. The supplier $b$ owes that performance to the grocer $a$. The four entries in $\kappa$ tell us what sort of result would count. They cannot supply missing particulars. A tuple shared by two orders does not make them the same order.

| Entry | Question | This undertaking |
| --- | --- | --- |
| Locus $L$ | Where must the result obtain? | $S_1$, a material handover |
| Mode $M$ | What change is required? | EXIST, the handover must occur |
| Reach $R$ | Whose receipt matters? | UPTAKE, the named grocer’s |
| Consumption $C$ | Can we count it again? | LIN, each unit counts once |

What would change if the grocer had asked for a copy of the price list? The content reaching her would now matter. A single edition could serve several customers. Its use by one customer does not exhaust it. Each customer’s receipt would still have to be established separately.

### The arithmetic of a short delivery

Let $q_i$ be the number of distinct, conforming cartons from handover $i$ credited to this order by the deadline. For full quantity we require

$$
\sum_i q_i \geq 40 .
$$

In the two-trip history, $38+2=40$. In a history with one trip and two photographs of it, the sum is still 38. The index ranges over handovers, and the quantities count distinct units. A second photograph can improve the evidence without adding a single unit to the sum.

## 1.7 When silence is evidence

At 14:07 the clerk searches for a second delivery. The search returns no rows. Before asking what that means, decide which of the following propositions interests us.

* No second delivery appears in the office register as it stands at 14:07.
* No second delivery has taken place at the dock by 14:07.
* No second delivery will take place before the deadline.

The first proposition concerns a particular information source. A successful, correctly scoped search of the register can establish it. The second concerns events outside that source. We need a reason to believe that every qualifying handover would already have left a visible entry. The third concerns a period that has yet to elapse.

### The missing premise

Write $H$ for a qualifying handover in the interval and $E$ for a corresponding entry visible at the time of the search. The argument from an empty register has a familiar form.

$$
H \Rightarrow E, \qquad \neg E \quad \vdash \quad \neg H .
$$

The inference is valid. The difficulty is earning its first premise. The disconnected terminal in Figure 1.2 supplies a counterexample to that premise. A handover can take place while the office register stays empty. A query that times out fails earlier still. It gives us no warrant even for $\neg E$.

> **Negative evidence**
>
> Name the domain searched, the period covered and the mechanism that would have registered the event. Then try to describe one way the event could have escaped it.

We can sometimes earn the premise. Suppose the question is whether a number has been assigned *in this register*, whose complete assignment history is available for the interval. The register itself defines the scope. The same empty search can justify a negative conclusion about assignment while leaving the existence of a physical carton open.

This is the point of distinguishing unknown from false. It allows a strong negative judgement when the circumstances support one, and it identifies precisely what is missing when they do not.

## 1.8 Who witnessed what?

The carrier sends a signed report. It agrees with the dispatch note. The supplier’s portal, the carrier and the driver now appear to give three independent accounts. Ask the driver what he counted. “One pallet,” he says.

There is no general reason to distrust him. His observation is excellent evidence that a pallet changed hands. Its strength depends on the proposition for which we offer it. We call a witness **independent for a claim** when the route by which it obtains the relevant information can detect the error under investigation without simply inheriting the disputed assertion.

### A test for an echo

Imagine changing the original quantity from forty to forty-one, while nobody touches the load. The printed label changes. So do the scanned quantity, the report and the portal. The grocer’s manual count need not move. Now imagine taking a carton away while leaving the label alone. The direction of sensitivity is reversed.

| Change made in thought | Copied quantity | Independent count |
| --- | --- | --- |
| Alter the order by one | Changes | Stays the same |
| Remove a carton before counting | Stays the same | Changes |
| Copy the report twice | Unchanged | Unchanged |

The table assumes an accurate count made without prompting. In practice a clerk who sees the expected quantity may stop at the expected number. A blind count can reduce this source of error. Two people reading the same display can still share a mistake, while a single person using a different method can discover it.

### The limits of independence

A witness may be independent and wrong. A second count of thirty-eight might omit a pair on a separate trolley. Ask where the observer stood, which units were included and whether the load moved during the count. A sensible response to disagreement is a search for the cause of the difference. Averaging the numbers would create a third quantity that neither party observed.

## 1.9 The first thing to repair

Imagine that a supervisor changes *received* from forty to thirty-eight. In one version of the story she has corrected a transcription. In another she has concealed a shortage by reducing the quantity promised. The two updates might affect adjacent cells of the same form. What determines which operation is appropriate?

**Repair asymmetry** is the principle that the remedy must reach the thing that went wrong. The carrier can bring two cartons. The parties can change their agreement by a recognised act. A clerk can correct a report of what happened. Each route has a different test of success.

### The report that has already travelled

Begin with an unsent tally on the clerk’s desk. She notices a transposition and corrects it. Now change one fact. The grocer has already used the tally to accept an invoice. Editing the clerk’s copy alone leaves the grocer reasoning from the old quantity.

The book calls this change **recipient-fixity**. Once a record has passed to another holder or has been relied upon, the correction must preserve the connection to what was relied upon. It must also reach the affected holders. The old claim need not remain the current view. Someone investigating the discrepancy must be able to tell what changed and why.

> **A counterexample to silent correction**
>
> Two users open the same link a day apart. One sees forty and the other thirty-eight. Without the earlier version, each can truthfully report what the page showed while neither can explain the disagreement.

### One incident, several repairs

In the short-delivery history, two cartons arrive later. The original count of thirty-eight was accurate at 14:05. Replacing it with forty would destroy good evidence. Keep the first count, add the second handover, and revise the cumulative total. If someone had previously received an incorrect report of forty at 14:05, correct that report as well.

A truthful current total can coexist with a false account of how it came about. A model that preserves both handovers can answer questions the final total cannot.

## 1.10 What realism commits us to

The grocer may be wrong, the driver may be wrong, and a later investigation may leave us unsure. What gives their disagreement its point is that there is something about which they can be wrong. With the place, time and counting unit fixed, a change of opinion cannot put another carton on the dock.

This modest commitment to **realism** changes how we design a record. We give the subject of a claim an identity apart from our claim about it. We can then preserve what was asserted, ask what would make it true, and revise our judgement without pretending that the subject changed when our evidence did. Smith and Ceusters develop this discipline in the context of scientific ontologies. Applying it to a trading house raises three objections.

### “The parties make the rules. How can a duty be objective?”

It took an agreement to make the cartons due. Once the agreement is in force, the clerk’s belief that delivery is optional need have no effect on it. Dependence on a recognised practice is compatible with independence from this clerk’s report. The question is which acts the practice empowers and who may perform them.

### “A good schema could have prevented the mistake.”

Indeed. Separate fields for ordered, loaded, observed and accepted quantities would have helped. To design them we first needed to recognise those differences. The test of the schema comes when a second handover, a corrected report or a release occurs. Can the clerk record each without fabricating either of the others?

### “Is all this worth doing for two cartons?”

Often a phone call is enough. Ask what makes the call work. The grocer can look behind the door, identify the second load and explain what her signature meant. We incur the cost of making those distinctions explicit when a machine takes over the decision, when the parties disagree, or when the next clerk cannot repeat the observation.

## 1.11 From explanation to design

Suppose the supplier gives an assistant access to the order. It reads the dispatch note, calls the carrier’s service and proposes to close the delivery. The service returns success. We can now locate the error in that proposal without knowing whether the assistant is a person, a language model or a scheduled job.

Let $\pi$ denote the successful lookup and $o$ the obligation to deliver. The claim that the response alone establishes performance is refuted by a single possible history.

$$
\operatorname{exec}(\pi)=\mathrm{OK}
\quad \nvdash \quad \operatorname{Settled}(o).
$$

Here ‘settled’ means discharged by performance. The middle symbol says that the conclusion cannot be derived from the premise alone. The carrier can answer perfectly while the missing two cartons are still on the van. In the opposite direction, a driver can deliver during a network outage. These examples establish two failures of implication. They make no claim about statistical independence.

### How the screen could help

At 14:07 a useful screen would show **40 ordered**, **38 reported received** and **2 still to account for**. It would identify the source and time of each count. The clerk could ask whether the driver still had the two. At 15:10 the same screen could show both handovers, the earlier time of fulfilment and the later time of confirmation.

In the architecture developed later in the book, a proposer in Zone A can suggest that an order be closed. A checker in Zone B asks whether the evidence meets the stipulated condition. A writer in Zone C records the warranted change. Those are responsibilities for running a system. The three strata classify what the system concerns. A checker can examine a claim about any stratum.

> **Design question**
>
> If the machine were wrong about delivery, which observation could prove it wrong? If every candidate comes from the machine’s own proposal, the design still needs a witness.

## 1.12 Problems

Try each problem before reading the following discussion. A good solution specifies what the evidence establishes, constructs an alternative history if one is possible, and identifies the smallest further observation or rule that would decide between the histories.

### 1 · The sealed case

A receiver counts four sealed cases marked “ten cartons each”. The receiver’s signature acknowledges four cases. The supplier promised forty sound cartons. Can the office close the delivery? Give a pair of histories consistent with this evidence. Change one term of the undertaking so that the signature becomes much stronger evidence.

### 2 · The duplicated message

The desk receives two identical messages requesting forty cartons. They arrive five seconds apart from the same account. A programmer proposes to treat all identical messages received within one minute as retries. Construct a false positive and a false negative for this rule. What should the buyer and seller agree to record?

### 3 · The quiet terminal

The receiving terminal stores signed counts locally until a connection is available. At 15:01 the office register shows thirty-eight. A supervisor wants to announce that the supplier missed the 15:00 deadline. State the missing premise in the notation of Section 1.7. What could the supervisor establish by inspecting the terminal itself?

### 4 · A closed order

The grocer sends a message at 14:20 saying, “Let us leave it at thirty-eight.” One assistant changes the quantity received to forty and closes the order. Another changes the quantity promised to thirty-eight. Criticise both responses. Give one history in which the message ends the remaining duty, and another in which it merely starts a negotiation.

> **Further variation**
>
> Suppose the supplier had separately undertaken to send a signed report to the grocer. Would performance of the delivery settle that second obligation? Write the two conditions in words before choosing their notation.

## 1.13 Answers and reading

**1 · The sealed case.** Four cases can contain ten cartons each. A packing error could equally leave nine in each of two cases, giving thirty-eight in total. The seal protects against some kinds of interference after packing. It tells us little about the original count. If the undertaking concerned custody of four specified sealed cases, a receiver who checked their identities and seals would be observing much closer to the promised result.

**2 · The duplicated message.** Two genuine orders inside one minute would be combined. A retry after a longer outage would be counted twice. Agree to identify the buyer’s act of ordering, reuse that reference for retries and give fresh orders fresh references. Preserve the identities of the transmissions as well. They allow the parties to investigate what went wrong.

**3 · The quiet terminal.** The supervisor needs $H \Rightarrow E$ by the search time for every qualifying handover through 15:00. Offline storage defeats this premise. Inspecting the terminal might disclose an earlier count awaiting transmission. A negative local result would still require assurance that all handovers passed through that terminal and were recorded reliably.

**4 · A closed order.** Forty received invents a handover. Thirty-eight originally promised rewrites the undertaking. If the rules allow a unilateral release and the message effectively exercises it, preserve the original forty, the thirty-eight and the release of two. If the rules require acceptance, retain the proposal and determine whether acceptance followed. Either way the report, if owed, requires its own evidence of receipt.

### Sources for this chapter

Barry Smith and Werner Ceusters, [“Ontological Realism”](https://pubmed.ncbi.nlm.nih.gov/21637730/) (2010), explain how representations can change as knowledge improves. For the distinction between a social act and its enduring effects, see [“Adolf Reinach”](https://plato.stanford.edu/entries/reinach/) in the *Stanford Encyclopedia of Philosophy*. Kevin Mulligan, Peter Simons and Barry Smith, [“Truth-Makers”](https://doi.org/10.2307/2107686) (1984), supply the background to the question of what makes a claim true. The settlement condition and repair rules here are proposals of this book.
