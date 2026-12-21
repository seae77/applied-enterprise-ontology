# Where to keep a graph

At 16:04 the recall desk knows that a cancelled instruction reached the warehouse printer. The manager asks for every bench that received a usable copy. A minute later the auditor asks a different question. Which evidence available at 16:00 justified telling the customer that the cancellation had been registered?

The first question runs forwards through copies, with the latest information available. The second runs backwards through evidence, with a strict limit on what could have been known at a past instant. A system tuned to retrieve the current state of one order in a thousandth of a second can struggle with both.

A choice of database begins with a collection of such questions. Try writing down the answer in a small case before inviting anyone to demonstrate a product. If the demonstration returns three paths to the same bench, you will know whether to applaud.

## 11.1 One relationship, three representations

Take the fact that the desk sent version 6 of instruction 73 to the printer at 15:58. Tomorrow we may want to know which person witnessed the transmission and whether a later notice covered it.

In a relational database a table can have one row per transmission. Its primary key identifies the occasion. Foreign keys refer to the sender, receiver and instruction edition. A second table can refer to that occasion when an acknowledgement arrives.

In an RDF store we can give the transmission an IRI. The following fragment uses a node with several outgoing properties. Each assertion remains an ordinary triple.

```turtle
@prefix d: <https://example.org/dock/> .
@prefix xsd: <http://www.w3.org/2001/XMLSchema#> .

d:send_A a d:Transmission ;
    d:from d:desk ; d:to d:printer ;
    d:edition d:pick73v6 ;
    d:at "2026-05-12T15:58:00+02:00"^^xsd:dateTime .

d:ack_9 d:acknowledges d:send_A .
```

In a labelled property graph we might draw an edge from the desk to the printer and put the identifier, edition and time on that edge. This is convenient for a traversal starting at the desk. When several later acts need to refer to the transmission, promoting the transmission to a node can simplify the model. Acknowledgements, disputes and reversals can all point to it.

Ask which thing has a life of its own. A relationship with an identity, dates, evidence and disputes often deserves an explicit node in either graph representation. Calling it an edge merely because a verb appeared in the source sentence can make later reference awkward.

## 11.2 Paths, holders and copies

The desk sends version 6 to a printer and to a terminal. Both send a copy to bench B. The terminal also sends one to bench C. The printer retains a spool from which another copy can be produced. On the forward traversal there are three routes to benches, two benches and at least three crossings into bench custody.

![A desk reaches B through both a printer and a terminal. The terminal also reaches C.](../images/routes.svg)

*Figure 11.1* If bench B can disable both copies in one operation, two bench acknowledgements may suffice. A retained print spool raises a separate question.

Start a recall by defining the unit of control. If a terminal can invalidate all its descendants by a single enforced expiry, one operation may provide coverage for several paths. If each bench holds a paper slip, asking the bench manager to destroy *the slip* can leave the second copy untouched. Counting distinct holders may be too coarse.

Now introduce a loop. A terminal sends a job back to the desk for reprinting. A traversal that follows every edge indefinitely will never finish. Marking just the desk as visited stops the loop but may hide a second edition. For a reachability question use a visited key appropriate to the state, perhaps the pair of holder and edition. For recall of physical printouts include copy identity. Keep the path separately if it explains why the destination was included.

## 11.3 What the storage engine must do

An RDF graph can be implemented by maintaining several orders of its triples. An index beginning with subject and predicate helps answer “where did this message go?” An index beginning with object and predicate helps with “which messages reached this printer?” A store may use dictionaries, compressed indexes, caches or other strategies. Inspect the actual query plan before relying on a simplified account of storage.

A property graph can support local expansion from a bound node through selected relationship types. The cost of visiting a node with two outgoing edges differs markedly from visiting the product category shared by a million articles. High-degree nodes occur in ordinary business graphs. A single country, currency or corporate parent may be linked to a large part of the database.

A modest calculation makes the issue visible. Suppose there are 10,000 editions, each sent to 20 holders. A traversal restricted to one indexed edition can begin with twenty transmissions. Beginning with every transmission and applying the edition filter at the end can involve 200,000 candidates. A competent optimiser may rearrange the work. Measure examined rows or expansions as well as elapsed time. The arithmetic describes candidates, not a prediction of elapsed seconds.

### When to compute consequences

A store can derive that every handover is an event once when data is loaded, or when a query requests events. Materialising consequences can speed repeated reads. A change to a general class rule might then affect many stored consequences. Computing them at query time can make adoption of a new rule easier while increasing the work per read.

Delete one of two assertions supporting the same derived fact. A correct maintenance strategy retains the fact if its other justification survives. A simple cascade that removes every consequence of the deleted assertion can remove true results. This is an excellent small case to include in a product demonstration.

## 11.4 Comparing actual engines

Use the vendors’ descriptions to identify candidate interfaces. Then put the same small case through the candidates. One of the benefits of a known answer is that it lets the evaluator distinguish a change of semantics from a change of speed.

| Documentation | Question to put to a demonstration |
| --- | --- |
| [GraphDB](https://graphdb.ontotext.com/documentation/11.0/) | Which rules were active when this RDF result was derived? |
| [Stardog](https://docs.stardog.com/) | What is evaluated against stored data and what is obtained from a connected source? |
| [AllegroGraph](https://franz.com/agraph/support/documentation/current/agraph-introduction.html) | Which indices and reasoning regime produced these bindings? |
| [Neo4j](https://neo4j.com/docs/getting-started/appendix/graphdb-concepts/) | How are repeated transmissions modelled and traversed in the property graph? |
| [Amazon Neptune](https://docs.aws.amazon.com/neptune/latest/userguide/intro.html) | Which of the RDF and property graph interfaces is being exercised? |

Support for more than one query language does not establish that an assertion made through one model is automatically visible with identical meaning through another. Specify the dataset, model, version and features used. Insist that a vendor show the negative case as well as the expected hit.

## 11.5 The reading that came too early

The cancellation desk writes its decision to the primary store. A screen at the dispatch gate reads a replica. For a brief interval both screens show internally consistent information and disagree about whether the driver can leave.

Draw a line representing the latest change known to the replica. If the recall has sequence number 810 and the replica has applied changes through 808, the screen cannot yet establish the effect of 810. Waiting for a specific position, reading an authoritative service or using a short-lived permission checked at the gate are different engineering choices. A stale replica may be quite adequate for yesterday’s volume chart.

The difficulty is sharper with a graph assembled from several systems. Position 810 in the order service has no obvious ordering relative to position 124 in the warehouse. Record a position for each source, or identify a common snapshot mechanism that genuinely covers them. One timestamp attached by the reporting job rarely establishes simultaneous observation of all sources.

## 11.6 A benchmark a clerk can score

Prepare a small graph whose correct answers fit on a page. Include the two paths to B, an expired copy at C, a loop, an archived slip with no operational power and an acknowledgement for edition 5. Ask for the outstanding controls on edition 6. Require the explanation for including B, excluding the archive and ignoring the old acknowledgement.

Then increase one dimension at a time. Add unrelated editions. Increase recipients per edition. Introduce a holder with a million historical links. Measure first and repeated reads, update latency, storage used by indexes and the delay before a newly recorded withdrawal changes the result. Retain the answer set beside every timing. A fast query that silently ignores reprints has removed work the desk still has to do.

Recovery is part of this exercise. Restore a snapshot into an isolated environment, replay the subsequent withdrawals and rerun the clerk’s question. Recovering the graph while losing the rules under which its edges were interpreted can change the answer.

### A small trap in measuring speed

Two systems answer the benchmark. The first returns bench B twice, once for each route. The second returns B once, together with a count of the two routes. The second transfers fewer rows to the client. Is that an improvement?

For the clerk who must phone each bench once, both answers may suffice. For the investigator who must account for each slip, the second has suppressed the actual paths. If she has to issue two more requests to discover them, the single-query timing understates her cost. Decide whether the operation being timed is *identify the benches*, *recover the routes* or *produce a defensible recall file*.

For that last operation give the evaluator a pencil. Let her trace each outstanding copy to its current holder and each exclusion to the evidence for retiring it. Stop the clock only when she has enough information to act. One result of the exercise may be that the best improvement is an extra relationship in the data, rather than a faster implementation of the original search.

## 11.7 Questions for the storage team

**1 · A count of two.** Bench B acknowledges version 6. Is the recall at B complete? State the missing fact for a terminal and for paper.

**2 · The cheaper join.** A file has 200,000 transmissions for 10,000 editions. One edition went to 80,000 destinations. What is wrong with estimating the cost of its recall from the mean?

**3 · Yesterday’s graph.** An auditor wants the basis for a decision at noon. A correcting assertion entered at 14:00 is effective from 09:00. Should the audit include it?

### Answers

**1.** A terminal acknowledgement suffices only if the procedure actually disables all relevant copies and prevents regeneration. With paper, account for the two paths and the physical output. One acknowledgement may cover both if it identifies them and attests to both dispositions.

**2.** Twenty is the average number of transmissions per edition. The selected edition is exceptional. Inspect the distribution, the available indexes and whether the question calls for every destination or simply the existence of one missing acknowledgement. The latter can sometimes stop early.

**3.** Reconstructing what the decision maker knew at noon excludes the later entry. Reconstructing the best current account of what was true at noon includes it if accepted. Store both effective and recording times so that the auditor need not choose one history to keep.

The clerk can now retrieve a graph. The next question is what she may insist on receiving before she will admit a new handover into it.
