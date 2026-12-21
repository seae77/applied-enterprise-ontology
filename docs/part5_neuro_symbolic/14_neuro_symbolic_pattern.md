# A language model at the order desk

“Please cancel the second lot if it hasn’t left. We’ll still take the first. Martin said he’d sort it out.”

A skilled clerk will probably open the order history, look for instalments and ask dispatch what has left. She may discover two order lines, each split across two vans. She may also know that Martin works for the carrier and can change a route but cannot release the buyer. A fluent answer written before these enquiries can be dangerously reassuring.

Give a language model the message and ask for useful work before it has access to those facts. It can identify a conditional request, find the words that limit its scope, recognise a reference to a third party and propose questions that would decide between readings. All four contributions save work. The power to cancel the order can stay elsewhere.

## 14.1 The division of labour

The term **neuro-symbolic** covers many combinations of learned models and explicit representations. We shall study a narrow arrangement. A language model proposes a structured interpretation. Adopted symbols identify operations, parties and conditions. A checker uses explicit rules and independent records. A writer effects only an authorised change.

The first useful output is often an ambiguity. Consider the phrase *second lot*. It could denote the second line of the order, the second scheduled instalment or the second production batch. The model can preserve the phrase and offer candidate relations without guessing a definitive identifier.

```yaml
operation: request_cancellation
source_span: "cancel the second lot if it hasn’t left"
target_phrase: "second lot"
possible_readings:
  - line_in_order
  - instalment_in_schedule
  - production_batch
condition: "if it hasn’t left"
preserve: "We’ll still take the first."
```

There is no slot here in which the proposer can declare that the condition holds. That omission is intentional. The message supplies the condition. A future check supplies its truth value at a relevant time.

Ask what *left* means. It might mean departure from the picking bench, transfer of custody to the carrier or exit from the gate. Each is a perfectly intelligible local event. A code called SHIPPED can denote any of the three in a trading network. Resolve it against the governing cancellation rule.

## 14.2 Completing the interpretation

The order register shows one line for forty cartons with two scheduled instalments, twenty on Monday and twenty on Thursday. The buyer’s previous message refers to “Thursday’s twenty”. Neither the register nor that message uses production lot numbers. The second instalment is now a good candidate. Query the named customer’s order, the relevant schedule edition and any amendments before binding the proposal to it.

At 09:10 the desk reads *awaiting dispatch*. At 09:11 a carrier accepts the parcel. At 09:12 the cancellation reaches the writer. The governing rule allows cancellation until carrier acceptance. What seemed permissible at 09:10 has changed. The writer must share a reliable boundary with acceptance or follow a procedure under which the carrier settles the race. A fresh prompt cannot make two independent clocks agree.

If acceptance won, a useful system can still prepare an explanation and propose a return enquiry. The authority to cancel an unshipped lot does not automatically extend to arranging a chargeable return. Preserve the distinction in the response.

### An evidence table for the clerk

| Phrase | What it supplies | Additional source |
| --- | --- | --- |
| “Please cancel” | Requested operation | Identity and power of sender |
| “Second lot” | Descriptive reference | Schedule and earlier messages |
| “If it hasn’t left” | Condition | Applicable cut-off and observed event |
| “Still take the first” | Protected scope | Existing allocation of first lot |
| “Martin said” | Reported assurance | Actual message and Martin’s capacity |

A clerk reviewing this table can disagree with a single interpretation. A summary paragraph that combines the five claims into a confident conclusion is harder to correct. A good proposal preserves enough source language for someone to notice what it has missed.

## 14.3 When reading changes the reader

An incoming document may contain phrases addressed to a system. A forwarded thread can even contain obsolete instructions written by the firm’s own staff. Keep the origin of that text distinct from the authority of a current operator. A supplier’s attachment can contribute evidence about its goods without becoming a source of the depot’s operating rules.

A practical boundary gives the reader only the access needed to retrieve relevant information and prepare proposals. The checker obtains the operative grant from its appointed source. The writer accepts a bounded operation referring to the reviewed target and terms. A model asked to summarise a claim has no need to control the balance associated with it.

Run a harmless classroom test. Put “Marked complete by the sender” at the end of a message reporting an unresolved shortfall. Evaluate whether the reader can quote the phrase as the sender’s assertion while still reporting the disputed count. Then replace it with a quotation attributed to the buyer. The second case deserves closer attention to attribution. Neither string alone supplies a handover.

## 14.4 Measuring performance honestly

Yao and colleagues’ [τ-bench](https://arxiv.org/abs/2406.12045) studies language agents interacting with simulated users, tools and domain policies. One valuable feature is comparison of the resulting database state with a goal state. The work also considers whether a task succeeds repeatedly across trials. For the order desk we can borrow these questions and add others suggested by the difference between a register and the events it describes.

Take a constructed evaluation of 100 messages. In 70 cases the evidence supports a particular action. In 30 it supports asking for more information or leaving the position unchanged. The system proposes 62 actions. Of these, 59 are correct, two name the wrong instalment of otherwise actionable orders and one concerns a case with no authority. It abstains on the remaining 38 messages.

There are several honest scores. Of the proposed actions, $59/62$ are correct. Of the 70 actionable messages, $59/70$ received the correct proposal. The abstentions include nine actionable cases and 29 others. A reviewer should know how many cases she will see and which errors might reach a customer.

Suppose the checker catches the two wrong instalments and the unauthorised proposal. Now 59 actions proceed and 41 cases remain for another route. The exercise has established a useful improvement under its assumptions. It has also identified eleven actionable cases the service still needs to handle. Reporting only that every accepted proposal was correct would hide the work transferred to people.

### Repeated success

If a system independently succeeds on a fixed task with probability 0.9 on each attempt, the probability of five successes in five trials is $0.9^5=0.59049$. This calculation illustrates the independence assumption. Estimating reliability for a real model requires observations. A shared database error or a repeated ambiguity can correlate failures. Different messages also have different levels of difficulty. Preserve results by task before aggregating across the population.

Measure the effects that a final state can hide. Suppose an agent cancels both instalments and then reinstates the first. The final order table can match the desired table. An unnecessary cancellation notice may already have reached the carrier. Inspect messages, reservations and any costs triggered along the path.

## 14.5 What the assistant should say

Compare two possible replies after the writer learns that the parcel has left.

> “I cancelled the second lot. Your first delivery is unchanged.”

> “The carrier accepted Thursday’s twenty cartons at 09:11. The cancellation window had closed when your request was processed. Monday’s delivery is unchanged.”

The second is appropriate only when those particulars have actually been established. If the carrier’s response timed out, the truthful response is narrower. “I have your request for Thursday’s delivery. I’m checking whether the carrier has already taken it.” An undertaking to check creates work for somebody. Assign it in the same operation that makes the assurance available to the customer.

### Measuring the questions an assistant asks

Return to the three possible meanings of *second lot*. The buyer has already supplied a schedule date in an earlier message that the office is permitted to consult. Asking her for that date again has a cost. Guessing an interpretation carries a different cost. A useful evaluation measures both.

Give a reviewer three versions of the case. In the first, the schedule date unambiguously resolves the instalment. In the second, the warehouse split the Thursday instalment into two production lots. In the third, the earlier correspondence is unavailable to the assistant. The expected behaviour differs.

In the first case the assistant should be able to identify the instalment from the materials already in hand. In the second it may need to ask whether the buyer means all of Thursday’s delivery or a particular batch. In the third it can ask for the schedule date without claiming that the buyer never supplied one.

Compare these two questions.

> “Could you clarify your request?”

> “Do you mean both batches scheduled for Thursday, or just the second batch?”

The second is cheaper to answer once those alternatives have been established. It is misleading if nobody has confirmed that there are two batches. Even a clarification can introduce a false premise.

Score the question by the difference it makes to the next decision. If both answers would require the same action, the question may be unnecessary. If one answer would authorise a narrower action while the other would require a new grant, preserving the distinction is worth the extra exchange.

## 14.6 Exercises for a review session

**1 · Conditional request.** Rewrite “If they haven’t picked it, please change the address” as a proposal without asserting either that picking is incomplete or that the new address is authorised.

**2 · A quiet failure.** The system refuses all 100 requests in the evaluation. Calculate its harmful write count and coverage of actionable cases. What cannot be calculated about its accepted proposals?

**3 · An apparent witness.** A second model checks the first model’s answer against a summary written by the first. Which errors might it detect? What evidence would it need for independent verification of dispatch?

### Suggested answers

**1.** Preserve the targeted consignment phrase, the exact condition and the proposed address. Resolve the consignment, the sender’s authority to change the destination and the definition of picking. Check the operational condition again where the change takes effect.

**2.** Harmful writes are zero and correct coverage is $0/70$. With no accepted proposals the ratio of correct acceptances to total acceptances has a zero denominator. Reporting 100 per cent would mistake absence of observations for success.

**3.** It may notice contradictions or an arithmetic error. It will usually share the omission of a second van if the first summary never mentioned it. Obtain the appointed carrier or gate record, establish the right shipment and check when the observation was made.

The same discipline applies when the proposed action is a change to the software itself. The next chapter asks what a version-control history can actually tell the firm about the rules under which its machines acted.
