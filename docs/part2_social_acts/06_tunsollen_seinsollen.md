# What ought to be and who ought to act

A distributor sells through an online marketplace. Each evening a job builds a file of current prices and uploads it to the marketplace’s file server. The job is well written. It builds the file, validates it against a schema, opens a connection, transfers the file, checks that the byte count on the far side equals the byte count sent, and exits with code zero. An orchestration layer sees the zero and marks the task *Publish price list* as done.

For nine days the marketplace displays the old prices.

The marketplace had changed one column name in its import format. Its ingestion process picked up each evening’s file, failed to parse it, wrote an error to a log on its own side, and discarded the file. Nothing on the distributor’s side failed. Every step the job was written to perform was performed, correctly, nine times.

Ask the people involved whether the price list was published and you get two answers. The engineer who owns the job points to nine successful runs. The sales manager points to the old price on the marketplace page. They agree on the facts and disagree over which achievement was owed. For the engineer, the action is the upload, and it happened. For the sales manager, the action is the publication, and it did not.

I would ask both of them to imagine a tenth evening. A colleague telephones the marketplace. Someone there enters the correct prices by hand. The upload still fails. Is the sales manager satisfied? Is the engineer? The reversal is a cheap way of discovering that there may be two pieces of work here.

## 6.1 Two uses of ought

The distinction between *Seinsollen* and *Tunsollen* gives us a vocabulary for this disagreement. An **ought-to-be** specifies a condition. An **ought-to-do** addresses conduct to a bearer. Think of the distance between *the exit ought to be clear* and *the night porter ought to move those boxes*.

In the ethical tradition associated with Nicolai Hartmann, the relation between what is valuable, what ought to be and what someone ought to do is a substantial philosophical question. In the logic of norms associated with G. H. von Wright one must also pay attention to actions, omissions, permissions and changes of state. For context see the entries on [Hartmann’s ethics](https://plato.stanford.edu/entries/nicolai-hartmann/) and [deontic logic](https://plato.stanford.edu/entries/logic-deontic/). The following account of commercial assignments is our own use of the distinction.

A sales director can describe a condition without deciding who is to achieve it. A marketplace can be required to show an authorised price throughout a campaign. A separate maintenance agreement can already oblige the supplier to upload a conforming file each evening. The first condition may be satisfied while the second duty is breached. The tenth evening has just shown how.

## 6.2 From a standard to a finding

State the standing requirement as an **invariant**, a condition stipulated to hold over the cases and times in its scope. Begin with one article in one region. Write $p(c,t)$ for the price visible to a buyer in context $c$ at time $t$ and $q(c,t)$ for the price authorised there.

$$
I(c,t) \equiv p(c,t)=q(c,t).
$$

Context includes the sales channel, currency, customer group, tax basis and unit of sale. If the shop quotes by the jar and the approved schedule quotes by the tray, comparing the two numerals is premature. A price of 24 for a tray of eight may agree perfectly with a price of 3 for a jar. Chapter 17 will examine where this simple division becomes unsafe.

What if the listing is absent? The displayed price then lacks a value. We can require every scheduled item to be listed, and separately demand that each listing carry the correct price. Otherwise an empty shop can pass a comparison that examines only visible products. This is the price-list analogue of the missing journey in Chapter 2.

A **gap** is an actual failure of a requirement in scope. A **finding** is a dated judgement about it on the available evidence. A stale browser cache may generate a false finding. A nine-day outage in the monitor may leave a real gap without a finding. Store each finding’s subject, standard, observation, observer, context and assessment time. Record a correction against it if necessary.

## 6.3 Who owes the repair?

A finding on Tuesday can reveal a duty that existed on Monday. It can also cause someone to issue a fresh instruction on Tuesday. These are different histories. Do not assign a fresh creation date to the old duty merely because a new system discovered it.

| Situation | What the finding supplies | What supplies the duty |
| --- | --- | --- |
| Maintenance contract already active | Evidence of possible breach | Earlier agreement |
| Standing escalation rule | Evidence of its trigger | Rule plus qualifying event |
| Manager commissions a repair | Reason to act | Fresh authorised assignment |
| Outside observer reports an anomaly | A lead to investigate | Still to be established |

A person who can fix an error is an attractive candidate for a task. Competence alone tells us little about what she owes and to whom. Suppose a consultant has retained read access to the sales page. She can explain the entire fault. Her engagement ended last month. Assigning her a repair because her name appears on the last successful run invents a relationship.

For the new assignment write

$$
o=\langle\phi,b,a,\kappa\rangle .
$$

Let $b$ be the catalogue team and $a$ the sales office under a procedure that lets one department commission work from the other. Let $\phi$ require the Swiss retail page to display the approved price for article 4410 in francs per jar by 18:00, including the specified tax. Identify the edition of the schedule or its selection rule. Only now ask what proof of performance would be adequate.

## 6.4 Means, results and due care

A result can be owed, a method can be owed, or reasonable care in trying can be owed. The settlement condition changes with the terms. It would be unjust to impose a guarantee of publication on a contractor who undertook only to prepare and lodge a conforming file.

Take three formulations to a contract meeting.

* **Lodge the file.** A validated file of the agreed edition must reach the designated inbound service by six. Evidence from the service may suffice.
* **Secure publication.** The intended buyers must be able to see the agreed offer by six. A file receipt cannot distinguish appearances on the public page.
* **Use the agreed recovery procedure.** On failure, check the rejection report, contact the marketplace and record the response or the permitted unsuccessful attempts within the agreed window.

The last formulation contains a sequence of independently assessable performances. If the agreement instead calls for professional judgement in unusual circumstances, no fixed checklist may capture all cases. Identify the independent assessor, the reasons to be recorded and the route to challenge that assessment. Calling a duty one of care does not make it immeasurable. It changes what counts as evidence.

### The imperfective trap

A person who was walking for half an hour was walking during much of that interval. A person who was drawing a circle for half an hour may never have drawn a circle. This familiar distinction between an activity and a performance with a natural endpoint helps explain why software that says *publishing* can run confidently for nine nights without publishing anything.

Specifying an interval creates a further possibility. A guard may owe an hour of attendance. The activity of watching need have no natural endpoint. The assigned watch does. A one-minute observation near midnight may be good evidence that the guard was present then. It cannot certify the whole hour without an additional account of coverage.

## 6.5 Restoration, prevention and the past

Suppose that at 18:02 the prices are correct. The team now has three quite different questions.

First, when did the page begin showing the correct price? A reliable observation at 18:02 bounds the answer from one side. It is compatible with both 17:59 and 18:01. A transaction history at the serving layer might narrow the interval.

Second, did all buyers see it? A request from the office network may bypass the public cache. Try an ordinary customer context, compare regional replicas, and specify which population the undertaking covers. All observable regions may agree while a private wholesale channel uses another schedule legitimately.

Third, what happened during the nine days? Correcting the page changes the present. Earlier transactions remain historical facts. Any undertaking to review affected orders, contact buyers or amend invoices has its own bearer and evidence. A blanket transition to *resolved* conceals these distinctions just when a customer most needs them.

> **A practical interview**
>
> Ask for a history in which the proposed procedure succeeds and the customer is still waiting. Then ask for a history in which the customer has what was promised and the procedure has failed. If both stories make sense, decide which result each party actually undertook to secure.

### An obligation that survives its own breach

At 18:05 the page still shows yesterday’s prices. The contract manager says the task is now impossible. The sales manager insists it remains urgent. Neither has misunderstood the clock.

Write the old requirement precisely. “Make the approved price visible by 18:00” can no longer be performed on time if the price was absent throughout the relevant period. A second condition, “keep the approved price visible during the campaign”, can still be satisfied for the remaining hours. The agreement might also require restoration as soon as possible after a failure. That obligation becomes particularly important at the very moment the first can no longer be satisfied punctually.

If the office replaces the original deadline with 19:00, it can produce an attractive chart of on-time performance while concealing the failure. If it leaves only the missed deadline on the board, nobody can tell what to do next. Retain the historical assessment, the basis for any continuing duty and the target time for recovery. Ask at the next review how long customers saw the wrong price. That question needs the failed interval and the restoration event together.

## 6.6 Problems and worked judgements

**1 · A duty before discovery.** A monitoring agreement requires an engineer to examine all rejected imports before 09:00. At 08:45 the monitor fails silently. The rejected import is discovered at noon. Identify the pre-existing duty, the new finding and one possible new duty. Can we infer fault?

**2 · Lucky compliance.** A regional manager orders a clerk to correct a price. Before the clerk acts, an unrelated promotion happens to put the same number on screen. Distinguish a condition that is now true from a performance that can be credited to the clerk.

**3 · Conflicting standards.** The supplier demands 3 francs a jar. A channel contract requires display of 24 francs per tray. A checker reports a conflict. List what must be resolved before granting an exception.

### Worked judgements

**1.** The agreement identifies the examination duty and its deadline. The noon observation supports a finding about a rejected import and possibly the failure of monitoring. A manager might now commission reconstruction of the missing report. Fault requires evidence about duties, performance and applicable excuses. The monitor’s silence is compatible with an engineer who inspected the imports by another route.

**2.** A narrowly worded condition on the visible numeral may hold. The promotion might apply to a different customer group or lapse at midnight. Even after those questions are settled, evidence of the clerk’s contribution is absent. The manager can withdraw unnecessary work or recognise achievement by another route under an applicable rule. Recording a fictitious performance will corrupt any later investigation.

**3.** Check article identity, eight-jar composition, effective times, price basis, tax, eligibility and whether a single jar can be bought. Equal rates per jar do not give the same purchase opportunity. If both standards apply to the same offer yet require incompatible displayed units, identify the authority that can resolve the conflict. Averaging 3 and 24 produces a price authorised by neither party.

We have made the sales director’s question precise. To answer it the office needs a reliable observation. The next chapter begins with a function that returns an impeccable answer on the very night it loses the ability to observe.
