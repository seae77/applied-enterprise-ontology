# What an empty list can prove

Somewhere in a warehouse integration there is a function eight lines long. Its job is to list the stock reports that have arrived in a folder since the last run. It asks the operating system for the folder’s contents and returns the file names. Its author, a careful person, considered what should happen if the folder could not be read, and decided that the function should not crash the nightly run over a transient problem. So the function catches the error and returns an empty list.

One night the network drive on which the folder lives is not mounted. The function returns an empty list. The caller concludes that there are no new reports and hence nothing to do. It logs success. The next stage, which marks articles as out of stock when they have not appeared in a report for a day, runs on schedule. By morning a third of the catalogue is unavailable for sale.

The function told its caller “there are no reports.” What it knew was “I could not look.” Those are different statements. One is about the folder. The other is about the function. The return type had room for only one of them, and so the second was translated into the first.

There is a fourth possibility worth testing in the morning. On some machines the local directory is visible when the network drive is absent. The listing operation can succeed and return an empty list from precisely the wrong place. Separating success from error is a considerable improvement. It still leaves us with the problem of reference.

## 7.1 A statement and what makes it true

A **truthbearer** is something capable of being true or false, such as the proposition that three reports arrived before midnight. In truthmaker theory we ask which portion of reality accounts for its truth. The three arrivals, with their destinations and times, do work that a confidently worded assertion cannot. The [survey of truthmakers](https://plato.stanford.edu/entries/truthmakers/) also explains why negative truths pose a special difficulty. We can design a procedure for establishing a negative without assuming that every absence is a peculiar object waiting to be observed.

Separate three claims.

1. At 00:10 the directory listing returned no names to this account.
2. At 00:10 the designated folder contained no qualifying reports.
3. No qualifying report had arrived during the previous day.

The first may be established by a faithful trace of the call. The second needs more. The account might lack permission to see some files. The third needs a history. A diligent colleague might have removed each file after processing it. A perfectly empty directory can be the result of a very busy night.

This gives us an elementary method for designing monitors. State the strongest conclusion the operator wants. Work backwards to the condition under which the observable answer would be impossible if that conclusion were false. Test that condition by inventing someone else who uses the same system for a legitimate purpose.

## 7.2 Polarity and incomplete evidence

Let $U$ be the intended population and $V$ the members we actually inspected. Suppose $V\subseteq U$ and the local observations are reliable. A single witnessed counterexample in $V$ refutes a universal claim over $U$. Every member of $V$ passing tells us less. An unseen member of $U$ may fail.

$$
(\exists x\in V\ \neg P(x))\ \Rightarrow\
\neg(\forall x\in U\ P(x)).
$$

The corresponding rule for existence is a useful mirror image. A good witness can establish existence in a partial search. Exhausting only the first page of a list generally cannot establish absence.

| Question | One relevant hit | No hit in a partial search |
| --- | --- | --- |
| Is any shipment late? | Yes, if lateness is verified | Unresolved |
| Is every shipment timely? | One late shipment refutes it | Unresolved |
| Are at least four late? | A lower bound of one | Unresolved |
| Are exactly four late? | A lower bound of one | Unresolved |

Take 100 distinct loads. You inspect 90 and find four late ones. Assuming no classification error and one outcome per load, the final number lies between 4 and 14. You can already reject *at most three*. You can already establish *fewer than fifteen*. Completeness of the entire search is unnecessary for either decision. It is indispensable for a precise answer unless additional evidence narrows the range.

## 7.3 A licence to conclude absence

The depot keeps a numbered arrival book. Every report passing its single accepted intake is assigned a sequence number before it can be consumed. The auditor obtains a complete range of entries for Monday, evidence that the intake remained available and confirmation that the date boundary uses local time. There is no entry for the northern depot.

The inference to *no accepted report from the northern depot on Monday* rests on a bridge. Every accepted report of the relevant kind would have left an accessible entry in this search. Write $H$ for such an arrival and $E$ for such an entry. From $H\Rightarrow E$ and $\neg E$ one can infer $\neg H$.

Try attacking the bridge. A fallback queue may buffer arrivals before numbering. A depot may send under an old identifier. A retry on Tuesday may carry Monday’s business date. The log may have been compacted. These objections direct an investigator towards different pieces of evidence. Adding another search of the same index answers none of them.

A **licence for a negative conclusion** records the population, interval, identity rule, capture mechanism, read coverage, known exclusions and purpose. If management chooses to proceed despite gaps, distinguish that risk decision from the logical inference. A store may suspend offers while a report is missing. It should be able to explain the suspension without asserting that the store has run out of stock.

## 7.4 False, zero and unverifiable

Suppose the northern depot’s report is available after all. It contains a measured stock quantity of zero for article 4410. The proposition “there are units of 4410 available there” is false under that measurement convention. The amount is zero. If the file cannot be read the proposition may still be false, but the reader lacks the grounds to say so.

| Representation | What a consumer may infer |
| --- | --- |
| Observed count 0 | The measured count is zero in the stated scope. |
| Refuted claim | The particular claim fails on the evidence. |
| Unverifiable | The required check could not establish an answer. |
| Outside scope | This test does not apply to the subject. |
| Partial count 12 | At least twelve, given distinct verified units. |

Keeping the previous count on screen can be defensible. Label it with the previous observation time and mark the current read as failed. Otherwise a failure of observation becomes an apparently fresh measurement. A second consumer, perhaps a purchasing program, will draw its own conclusions from the time stamp.

### Averages under missing observation

Three depots last reported 0, 12 and 30 units. Today the first two report the same numbers and the third is unreachable. The measured subtotal is 12. The mean over reporting depots is 6. Filling the missing value with zero produces a mean of 4 across three apparent observations. Carrying yesterday’s 30 forward produces 14. All three numbers are arithmetically respectable answers to different questions.

Suppose the third depot’s hard capacity is 50 and stock cannot be negative. Today’s total lies in $[12,62]$. This can be more useful than an invented point estimate. A request for 70 units cannot be met from these depots alone even in the most favourable case. A request for 15 remains open to investigation.

## 7.5 Faithful records of imprecision

A fund prospectus states that the fund’s leverage “is expected to range between 100% and 200% of net assets.” An extraction pipeline has a numeric field for expected leverage. No single number is stated. The pipeline records the field as not found, and a downstream completeness score penalises the fund for failing to disclose its leverage, even though the document gives an explicit range.

A supplier’s specification gives a carton weight as “approx. 20 kg.” The product master has a numeric weight field. Someone enters 20. A freight calculator multiplies 20 by the number of cartons on a pallet and books a truck with no margin.

A range of expectations and a range of permitted values have different consequences. Recording the endpoints is a start. Preserve the wording that tells the reader how to use them. If an observed ratio falls outside an expectation, there may be something to investigate. Inferring a breach additionally requires an applicable restriction.

Consider a mandate that leaves currency hedging to the manager’s discretion. The text can answer the policy question completely while leaving tomorrow’s choice open. The model needs a way to represent **openness by design**. Asking an extractor to try harder until it finds a single permitted percentage rewards fabrication.

Approximation also deserves respect. Forty cartons at approximately 20 kg each suggest around 800 kg. Without a stated tolerance and assumptions about the individual weights there is no defensible hard upper bound at 800. If each carton is guaranteed to be between 19 and 21 kg, the combined range is 760 to 840 kg before the pallet. It matters very much which words were printed beside the number.

## 7.6 When colleagues know the convention

Imagine a clerk explaining at the counter how a single column does the work of three.

> “A free sample costs zero. A line we’re still pricing costs zero too. You can tell because I keep the quote open. A returned sample also costs zero. Look at the arrow in the margin.”

The convention is intelligible as long as the clerk, the quote and the arrow travel together. A nightly export takes just the number. A report of free samples now contains goods on which the price has yet to be negotiated.

The same pattern appears in an end date centuries in the future standing for indefinite duration, a fictitious customer standing for receipts awaiting identification and a stock count of zero standing for a prohibition on sale. Ask of each field whether it describes the world, reports what is known or directs someone to act. Keeping these uses distinct is what we mean by **modal purity**.

An engineer may reasonably object to wrapping every number in a dozen fields. Begin at boundaries where an ambiguity changes a decision. A reliable reading common to a whole batch can carry its scope and status once. Preserve exceptional states in individual records. A consumer that deliberately substitutes a default must say what it assumed and keep the observation from which it departed.

### A zero that is useful for one purpose

A buyer asks the warehouse for the quantity of tea she can safely offer for sale this afternoon. The east depot reports twelve cases. The west depot is unreachable. The buyer has no current confirmation of available units there.

For an immediate promise the buyer adopts a conservative policy. Count only stock the warehouse can confirm as available for her. The west depot contributes zero to that calculation. The buyer offers twelve cases. The same evening an accountant asks for total stock held across both depots. Using twelve as the total would conceal what the buyer did.

The two reports can share the east-depot observation and the west-depot failure. They should show different summaries. On the sales desk one can read *12 available to promise from confirmed stock, west excluded*. On the stock statement one can read *12 observed, western balance outstanding*. If the west depot later reports twenty, the earlier promise remains intelligible. There is no supposed increase of twenty cases to explain.

Distinguish what the source guarantees from what a consumer is prepared to assume. A complete roster may guarantee that every unlisted entry has zero stock. A consumer can instead decide to assign no saleable capacity to unobserved entries. In the first case zero is a conclusion about stock under the roster’s convention. In the second it is a term in a decision procedure. A column headed *quantity* could conceal both.

### Two ways of testing the bridge

The firm runs a controlled exercise. It sends three numbered sample reports through the normal intake while the directory reader has access to only the first page. Every arrival acquires an entry in the log. The reader returns two. The capture premise survives the exercise. The retrieval premise fails.

Next it restores full retrieval but routes one of the three reports through an authorised fallback that writes its own log. The main search again returns two. A reader with unlimited access to the main log could never find the third. The missing condition is now coverage of the intake routes.

Write $C$ for capture and $V$ for visibility to the reader. The inference behind a negative search often factors as $H\Rightarrow C$ and $C\Rightarrow V$. Prove the first by investigating how the business accepts events. Prove the second by examining the reader, its access and the bounds of its query. A single successful test of a known item rarely establishes either implication for the whole population.

## 7.7 Exercises in negative reasoning

**1 · The fourth late load.** An operator inspects 90 of 100 loads and identifies four late entries. Two entries may describe the same load. What becomes of the lower bound? State a condition under which the upper bound of 14 is still justified.

**2 · An unreadable archive.** Today’s folder is empty. Yesterday’s arrival log is intact except for a ten-minute outage. Propose one question you can answer, one you cannot, and an appropriate response if accepting duplicate reports would cost money.

**3 · A promise of accuracy.** A supplier states “usually dispatched in two to four days”. Give three pieces of information missing from a claim that a five-day dispatch breached the agreement.

### Reasoned answers

**1.** If the only possible overlap is that pair, at least three distinct loads were late. If the 90 inspected loads are independently known to be distinct, at most ten loads are outside the inspection. At most four inspected loads are late, assuming the remaining classifications are sound. If 90 was merely a count of rows, reconstruct the population before reusing that argument.

**2.** A successful complete read can describe the folder now. It cannot exclude a report that arrived and was consumed during the outage. Preserve the uncertain interval. Seek a sender’s sequence history or independent intake receipts. Treat a retry as a possible duplicate until identified. The temporary decision to delay processing says nothing about whether the original arrived.

**3.** Find a binding standard, the relevant start and end events, and the calendar or exceptions governing the interval. The word *usually* suggests a frequency statement. It may require an agreed population and proportion to test. One five-day case can refute an unconditional four-day maximum while being compatible with a high proportion of timely dispatches.

The empty list has now earned a precise meaning. We can turn to the larger question of how a system chooses the observation that will settle a particular piece of work.
