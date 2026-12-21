# Moving the register without losing the case

At 11:59 the old system shows thirty-eight cartons received. At 12:00 the migration team takes a snapshot. At 12:01 the receiving desk enters a second handover of two. At 12:02 an importer corrects an identifier on the first handover. At 12:03 the new graph reports seventy-eight.

Someone suggests postponing the migration until the warehouse closes. The warehouse manager laughs. One depot is about to open on another continent. Several of the morning’s receipts will arrive from offline devices after everybody here has left.

In this final case the timing is deliberately different from the grocer’s delivery. We want to test how the registers behave as work continues. Once we understand that problem, we shall reconstruct the original afternoon.

## 21.1 Begin with a reader and a question

The warehouse has a relational order system, a collection of signed documents and a reporting store assembled from nightly extracts. The proposal is to connect their contents in a knowledge graph. The first useful consumer is the clerk answering a dispute. Give her three questions.

1. What was owed under the applicable terms, and to whom?
2. Which distinct contributions were credited to it, on what evidence and when?
3. Which people or systems still hold an instruction that could cause an unwanted dispatch?

These questions justify the first mapping. Product photographs, advertising preferences and last year’s page views can remain where they are. A migration that tries to settle the identity of every object in the firm before answering one clerk’s question will be expensive to learn from.

For each question write a case where the old answer is reliable, a case where it is known to fail and one where no adequate evidence survives. The first protects continuity. The second prevents the project from reproducing a defect with greater elegance. The third tests whether the new system can say what it does not know.

## 21.2 Reconstructing identities

Begin with the following rows from a simplified legacy database. A handover identifier is unique only within a depot. The report table identifies pieces of evidence. A repeated report about the same handover is entirely legitimate.

| Depot | Handover | Report | Order | Quantity |
| --- | --- | --- | --- | --- |
| North | 81 | R1 | 73 | 38 |
| North | 81 | R2 | 73 | 38 |
| North | 82 | R3 | 73 | 2 |
| South | 81 | R4 | 74 | 6 |

A map using only the handover number merges two depots. A map using the report number splits North 81 into two handovers. The composite of depot and handover is a reasonable starting key if the source guarantees its scope and stability. Keep the report identities separate.

The [W3C R2RML Recommendation](https://www.w3.org/TR/r2rml/) defines a mapping language from relational data to RDF. A logical table selects rows, a subject map constructs the subject terms and predicate-object maps express their properties. The following fragment describes the handover names for a view whose rows have already been reconciled.

```turtle
@prefix rr: <http://www.w3.org/ns/r2rml#> .
@prefix d: <https://example.org/dock/> .

d:HandoverMap
    rr:logicalTable [ rr:tableName "HANDOVER_VIEW" ] ;
    rr:subjectMap [
        rr:template "https://example.org/h/{DEPOT}/{EVENT_ID}" ;
        rr:class d:Handover
    ] ;
    rr:predicateObjectMap [
        rr:predicate d:count ;
        rr:objectMap [ rr:column "QUANTITY" ]
    ] .
```

The view supplies one accepted quantity per event. A separate mapping links reports to the same subjects. The fragment leaves the remaining properties of Appendix D to other maps. Test the database’s actual column names, null handling and numeric datatypes. The string “038” and the integer 38 may be interchangeable counts but make very different identifiers.

What if an identifier can be corrected? Preserve the old assignment, the effective time, the source event and the evidence linking the corrected reference to the same handover. An identifier change cannot safely be treated as a fresh delivery. If the earlier reference actually conflated two events, a single alias would be equally wrong. Resolution requires the history.

## 21.3 Snapshot plus change history

Choose a source mechanism that can relate a consistent snapshot to a position in the subsequent change history. Call that position $s$. Import the snapshot as of $s$, then apply the changes after $s$ in the order required by the source. Starting an uncoordinated change reader after the copy has completed leaves a gap. Starting it early without recognising overlaps can duplicate effects.

![Snapshot at source position 80, then a new event at 81 and an identifier correction at 82. Replay may repeat only the delivery of the change.](../images/cutover.svg)

*Figure 21.1* Positions order changes in the source history. The time the warehouse received the goods is a different coordinate.

For the opening incident let position 80 contain the first 38. Position 81 creates a handover for two. Position 82 corrects the reference on the first. A faulty importer inserts a new event at 82 and leaves the original contribution intact. Its sum is $38+2+38=78$. A faithful import records a second identifier assignment on the existing event. The total stays 40.

The same answer of 78 appeared in Chapter 10 because of a join through two reports. Here it arose from duplicating an event during migration. The correction that worked in Chapter 10 cannot fix this one. This is why an acceptance exercise needs to inspect the contribution identities behind the number.

### Repeated, late and missing changes

Deliver change 81 twice to the importer. A stable change identity and an atomic record of application let the importer recognise a retry. The second delivery of the message must leave the number of handovers unchanged. Now deliver a distinct handover also containing two cartons. A filter that deduplicates on quantity will hide it.

Suppose change 82 arrives before 81. If the source promises ordered positions for this stream and includes a way to identify missing predecessors, the consumer can hold an incomplete view until it catches up. In some systems position values legitimately skip. Arithmetic gaps alone are insufficient evidence of loss. Use the source’s actual continuity guarantee.

A late offline report has a further distinction. It can describe a handover at 11:00 yet enter the register at 13:00. Capture both times. The register’s position tells us when a transaction became visible there. It cannot rewrite the time of the handover.

## 21.4 Running beside the existing service

For the first stage keep the existing writer authoritative. Build the graph as a read projection. Run the clerk’s questions against both stores at comparable positions. If the graph is three changes behind, classify that fact before comparing results.

Classify a disagreement by examining the contributing records.

* **Different populations.** The old report omits cancelled orders while the new one includes them for history.
* **Different identities.** The graph has merged the two depots’ event 81.
* **Different timing.** A corrected identifier is visible to one side only.
* **Different rules.** One calculation credits the first successful dispatch. The other requires receipt.
* **Different evidence.** The signed docket exists only in the archive and has yet to be linked.

Record the disposition of each material difference. A deliberate semantic correction may cause persistent disagreement with the old report. For example, an old *delivered* query may return true as soon as any line ships. Keep a case in which one line remains due and have the clerk inspect the new answer.

### An acceptance rehearsal

Take the four rows already shown. At North the sum over reports is 78 and the sum over events is 40. At South the event total is 6. Across both depots there are three handovers and four reports. There are two distinct local event numbers. Each count has a meaning. A migration dashboard that merely says *four records in, four records out* is silent about all the relationships that matter.

Ask for a trace of North 81. It should show R1 and R2, one accepted contribution of 38 and the corrected identifier history. Ask for South 81. It should have its own order and contribution. Finally ask which source first established each quantity. A document regenerated from the accepted count is useful for presentation. It cannot supply independent corroboration.

## 21.5 Cutover and the way back

A first release can give the dispute desk the graph view while leaving the underlying writer intact. If a query proves misleading, return readers to the established view and preserve the failed comparison for diagnosis. This is a relatively reversible experiment.

Moving a writer is harder. Establish a point through which all accepted changes are represented. Ensure that only the intended writer can accept new acts for that scope. Carry over outstanding request identities so that a retry across the boundary cannot reproduce a dispatch. Observe an ordinary authorised change through the actual consumer and verify its downstream effect.

Rehearse the return path before relying on it. If the new writer accepted ten changes, restoring the old snapshot alone would lose ten decisions. The return procedure must preserve or safely replay those changes into a representation capable of expressing them. A new distinction such as *accepted in part with disputed surplus* may have no place in the old schema. In that case a simple reversal of traffic cannot restore semantic continuity.

Remember the warehouse picker. A carrier who has left with a parcel cannot be rolled back by restoring a database. List external effects separately. Reconciliation and, where applicable, a recognised counter-act may be the only route back to agreement.

## 21.6 Final examination at the dock

Return to the original order. The supplier promised forty sound cartons of the agreed oil at the shop by 15:00. Partial deliveries count. The receiver observes thirty-eight at 14:05. Two more arrive and are accepted at 14:42. The office learns of the second handover at 15:10.

**1.** Draw the smallest graph that can answer the grocer, a warehouse auditor and the clerk investigating when the office knew. What would be lost by putting one field called *completed at* on the order?

**2.** The office discovers a report at 15:20 that also describes the first thirty-eight. What should increase? What should remain unchanged?

**3.** During migration the connection between one report and its source becomes uncertain. Can the company continue to say that the delivery happened? Distinguish the fact, the institution’s current judgement and what a new reader can establish.

**4.** The supplier asks to retire the old register. What would you show the grocer before agreeing?

### A possible solution

Represent the undertaking, both parties, the terms and the unit. Give each handover its own identity, time, participants and credited units. Relate the receiver’s observations to the events. Date their arrival at the office separately. Link the office’s decision to the evidence it used. Preserve the rule that allows partial contributions and the assignments that keep the counted units disjoint.

The last two cartons completed the stipulated quantity at 14:42. A later office entry can record that time and its own 15:10 basis for doing so. A single field cannot answer both *when did the supplier perform?* and *when could this office responsibly say so?*

A further report increases the number of reports. It may improve the grounds for the count if independently produced. It contributes no further oil. If a source link is lost, the delivery history itself has not changed. The office may possess other good grounds, or the new view may be unable to reproduce the earlier judgement. Say which evidence is affected. Recover it where possible without inventing a fresh handover.

Before retiring the old route, let the grocer ask for her two receipts, the calculation of the remaining quantity at 14:07 and the final answer after the second trip. Let her challenge one carton and see whether the underlying evidence can still be found. A view that can show only the correct final balance has lost part of her case.

### The question to ask a year later

A new clerk joins the office. She has never met the grocer or the drivers. Give her the order number and ask her to answer the original telephone call as it stood at 14:07. Then ask her to answer it with the evidence available at 15:10. She should be able to find both answers without knowing the names of the people who built the system.

There is one more test. Ask her why the order could be closed when the office received confirmation ten minutes after the deadline. If she can point to the terms governing the handover and to the receiver’s dated observation, the migration has preserved an argument. If she can point only to the old green tick, it has preserved somebody else’s conclusion.

## 21.7 The clerk’s answer

At 14:07 the grocer was entitled to ask for two more cartons. By 14:42 she had them. At 15:10 the office could explain why the supplier had performed on time.

There is a pleasure in how little the clerk needs to say once the work has been done well.

> “You counted thirty-eight on the first trip. Here is your receipt for the other two. They arrived at 14:42.”

The order, the observations, the authority to credit them and the history of their arrival at the office make it possible to give that answer. The grocer can put her finger on either receipt and disagree. She can ask about a damaged seal, point to a repeated number or produce a later agreement. The system has kept enough of the world in view for the conversation to continue.
