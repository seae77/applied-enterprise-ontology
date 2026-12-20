# Basic Formal Ontology, information and reference

*“I have found the missing two,” the driver says. “Shall I bring them round?”*

The clerk is about to say yes when she remembers that the van was carrying a second order for the same oil. “Which two have you found?”

This question opens a different line of inquiry. To count, we must decide what counts as one. To count again, we need some way of telling whether we have encountered the same thing twice. To credit the two cartons to the grocer, we need to know what connects these particular cartons, this driver and this act of delivery to this undertaking.

A small experiment will occupy us. Peel the label from one carton and put it on another. What has moved? There is a piece of paper at a new location. The words are still readable. The identity of the carton now carrying the paper is unchanged. The result of scanning it, however, may change at once.

> **The problem of this chapter**
>
> What must a description of the load preserve so that moving a label, copying a note and changing a creditor cannot be mistaken for one another?

We shall use Basic Formal Ontology (BFO) to distinguish things that persist from processes in which they participate. The Information Artifact Ontology (IAO) will help us distinguish an inscription from what it says. Referent tracking will then let us ask which individual a sign was intended to pick out.

These resources leave an important question open. If the two cartons are interchangeable and belong to the supplier, could the supplier simply allocate them to this order now? Keep that possibility in mind. It will matter when we return to the driver.

## 2.1 The work of an upper ontology

A warehouse manual can define a *dispatch unit* as whatever bears one shipping label. A quality inspector can define a *sample unit* as one unopened carton. If a pallet carries a single shipping label and forty cartons, the manual and the inspector give different answers to “How many units?” Both may be right.

An **upper ontology** supplies categories and relations that can be used across such domains. It gives us a way of asking whether the candidates are material wholes, collections, processes, qualities or information. A domain account must still identify which of these its users need to count.

### Why use BFO here?

BFO 2020, specified in ISO/IEC 21838-2:2021, is useful for this case because it gives separate accounts of persistence, participation and dependence. We need all three to explain how a carton can move, take part in more than one journey and bear different labels in succession. The standard does not define a consignment, a delivery term or a test of commercial acceptance.

Consider the statement *The shipment is late*. A shipment might mean the goods still on the truck, their transport, or a promised performance. The goods have a location. The transport has a start and a duration. The performance has a due time fixed by the undertaking. A vehicle arriving at the right time with the wrong consignment makes these distinctions visible.

### What a definition buys

Try defining *late* for the transport of one specified load. Fix an arrival event, a place, a clock and a deadline. You can now disagree about whether the arrival took place, or which deadline applied. You have also made a useful discovery. A journey that never began has no arrival time to compare. If the grocer’s claim can remain unmet even in that case, a query that examines only completed journeys will miss some of the cases that matter most.

## 2.2 What persists and what unfolds

Call the dented carton beside the tailgate $c$. It was loaded at noon and unloaded at 14:05. We can ask about its location at each time while continuing to speak of that very carton. In BFO it is a **continuant**. By contrast, the journey has an early stretch, a stop and a final approach. These occupy different parts of the journey’s time. The journey is a **process**, one kind of **occurrent**.

![Selected branches under entity in BFO, including three kinds of continuant, processes and their boundaries.](../images/bfo.svg)

*Figure 2.1* Read each branch as “is a kind of” from right to left. The examples in the last column are instances. The diagram omits several branches, including temporal and spatiotemporal regions.

A dent can develop during transport without dividing the carton into a morning part and an afternoon part. Photographs taken at noon and two o’clock are two records of a continuant. The first hour of the journey, by contrast, is a temporal part of the journey itself.

### A boundary case

It is tempting to say that every occurrent goes on for a while. BFO also includes **process boundaries**. The end of the unloading is a useful example. Asking how long that end lasted confuses it with a final phase, such as lowering the tailgate. A timestamp written down by the driver is a further item again. It can be rounded to the minute while the boundary it purports to locate remains the same.

## 2.3 Identity through change

At noon carton $c$ stood in the depot. At 14:05 it stood on the grocer’s dock. If these locations are incompatible, why have we not contradicted ourselves by attributing both to one thing?

The answer lies in the relation we assert. Let $D$ denote the depot, $G$ the dock and $t_1,t_2$ the two observation times. We can write

$$
\operatorname{at}(c,D,t_1) \land \operatorname{at}(c,G,t_2),
\qquad t_1 < t_2 .
$$

The same letter $c$ occurs twice. The times qualify its locations. Using the same letter records our judgement of identity. It supplies no evidence for that judgement. To justify it we might follow the carton continuously, check a distinctive tear across its taped seam, or inspect a chain of custody.

### The vanishing carton

Now let a wet box tear open. The driver transfers all twelve bottles into a spare box. At the dock the grocer says, “It is the same carton I ordered.” The driver objects, “I threw that carton away.” Which speaker is right?

For a packaging investigation the original box has been discarded. For a count of the twelve particular bottles, all twelve have travelled through. For an order priced in cartons of twelve, the buyer may have received one sale unit if the terms allow repacking. Three different criteria of identity have been invoked.

The remedy is to give each question an object. Name the cardboard container, the bottles and the quantity specified by the order separately. Record the repacking as an event relating the old container, its contents and the new container.

> **Identity test**
>
> Ask what could be replaced while the thing under discussion remained the same. Demand a second example in which that replacement would matter. The pair exposes a hidden choice of subject.

## 2.4 Objects, parts and aggregates

A warehouse worker points at a load and says, “Take the left half.” Before moving anything, try three interpretations of that instruction. Each involves a different relation between a whole and its parts.

![A single carton, an uncut portion demarcated through a carton and a group of four cartons.](../images/parts.svg)

*Figure 2.2* An object, a fiat object part and an object aggregate. The dashed plane marks a chosen division through a continuous panel. The gaps in the group separate distinct objects.

**Object.** Take a single empty carton with its seams intact. Its construction gives it enough physical unity for us to lift it by one edge. The edges can survive a change of label. The membership of a dispatch list has little to do with that unity.

**Fiat object part.** Mark the left half of the lid panel with chalk. There was no seam along the line. We have selected a portion of the panel by drawing a boundary through it. Rubbing out the chalk removes a guide to that boundary. Cutting the panel along the line would be a distinct intervention.

**Object aggregate.** Take the four separate cartons on the left of the pallet. They form a collection of objects. Remove one and we can still ask which three remain. Whether the revised load counts as the same consignment depends on how the consignment was individuated.

### A useful trap

The left half of an ordered list might select the last two cartons unloaded. Nothing in that description places either carton on the left of a pallet. Before using a spatial term in a data model, ask whether it locates a portion of matter, selects members of a collection or simply specifies positions in a representation.

## 2.5 Dependence and measurement

Set the carton on a scale. The display reads 12.4 kg. Print the ticket and remove the carton. The ticket continues to say 12.4 kg while the scale returns to zero. The exercise separates three things that are often grouped under *weight* in a warehouse.

The carton is an **independent continuant**. It can bear qualities and carry texts. Its own existence involves neither inhering in a bearer nor being concretised by a pattern. Its mass, by contrast, is a **quality** of this particular object. And there is a measurement datum that purports to report that mass at a time in a unit. The carton has its mass before anyone measures it. A faulty instrument can produce a perfectly legible ticket.

### Specific dependence

The mass of this carton depends on that very carton. If the grocer hands us another carton of equal mass, we have two bearers with matching values. We have no reason to say that one particular quality has travelled from the first carton to the second. This dependence on particular bearers is what *specific* marks.

One must be careful with the singular. The distance between two cartons, treated as a relational quality, depends on both of them. The rule “every specifically dependent continuant has exactly one bearer” would exclude this case. BFO distinguishes a relational quality from a quality such as the mass of a single carton.

### Why a value needs a subject

The scale operator now weighs the same box after removing a broken bottle. The second ticket reads 11.4 kg. Which ticket should we keep? Both can be accurate. The word *current* in a report must be relative to a time, and a historical question must specify whether the carton still contained the bottle.

A useful measurement record identifies the object measured, the quality, the value and unit, the occasion and the procedure. There is a further practical reason to preserve the procedure. If both tickets were printed after a single weighing, they tell us far less about the reliability of the instrument than two independent weighings would.

## 2.6 The person who signs

The driver hands a terminal to Lea, who is standing beside the grocer. Lea can write her name. She is employed by the shop. This morning she is authorised to acknowledge custody. Which of these facts would change if the grocer withdrew the authorisation at lunch?

BFO calls certain dependent continuants **realizable**. They can be present even while no process is realising them. A distinction among them helps to explain what Lea can do, what an instrument is for, and what an institution permits her to do.

| Kind | Example | What would realise it? |
| --- | --- | --- |
| Disposition | The bottle’s fragility | Its breaking under impact |
| Function | The scale’s designed capacity to weigh | A weighing |
| Role | Lea’s role as receiving clerk | Her receiving goods in that capacity |

A function in BFO is a special kind of disposition. An artefact’s design helps explain why a capacity counts as a function. The scale may also hold the office door open. That successful use gives us no evidence that its maker designed it as a doorstop.

### Role, permission and evidence

A role depends on circumstances the bearer need not always be in. Lea can resign without a change to her hand. Her particular receiving role can end and another employee can take up the same office. An account called *receiving* might remain unchanged throughout.

Authority needs a finer description. Suppose Lea can acknowledge custody but only the grocer can accept a shortage in full satisfaction. Lea’s signature may then provide evidence of a handover and still leave two cartons due. Even perfect identification of the signer cannot tell us which consequence follows.

> **Question for the modeller**
>
> Which record would show who used the terminal? Which rule would show what that person could do at that time? A single username cannot answer both questions on its own.

## 2.7 One instruction, two sheets

The packing clerk prints the instruction *Keep upright* on two labels. She pastes one on a carton and leaves the other on the desk. Pick up the second label. What have you picked up that the first label does not share?

You have a second piece of paper with a second arrangement of ink. The two arrangements can instantiate the same pattern. For the purpose of following the packing instruction, both can convey the same content. BFO uses **generic dependence** to capture how one such content can be present by way of different bearers.

![Two separate sheets bear two printed patterns. Both patterns concretise the content Keep upright.](../images/copies.svg)

*Figure 2.3* Each particular pattern inheres in its own sheet. Both concretise the instruction. Read the two relations separately before following a path across the diagram.

### What a copy preserves

The content is a **generically dependent continuant**. Each pattern, considered as a quality of its printed sheet, is specifically dependent. To say that the pattern *concretises* the content relates these two kinds of entity. The sheet bears the pattern. The physical sheet and the repeatable content have different identity conditions.

Tear up the spare. One pattern is lost while the other still conveys the instruction. Translate the words into French and print them again. A new question arises. Are we preserving a string of characters, the wording of an edition, or an instruction for handling a load? We can preserve what the handler is being asked to do while changing both language and typography. For an investigation of which exact warning was printed, that difference matters.

## 2.8 Aboutness and error

A folded note turns up in the cab. It says, “The grocer took all forty cartons at 14:05.” Suppose the first handover comprised thirty-eight. Does the note cease to be about that handover because it gets the count wrong?

The Information Artifact Ontology introduces **information content entity** (ICE) for generically dependent content with a relation of aboutness. The distinction allows us to ask what the note concerns before deciding whether the assertion it contains is accurate. In the present case we can identify the recipient and the handover independently of the number written on the note.

### Two relations, two opportunities for error

Let $u$ stand for a printed pattern, $i$ for the report it conveys and $h$ for the handover. In a simplified notation, with time held fixed, the situation includes

$$
\operatorname{concretises}(u,i)
\land \operatorname{about}(i,h) .
$$

A printing defect can make the text unreadable. A counting defect can leave the text perfectly legible and the report false. Reprinting helps in the first case. In the second it gives us a better copy of the same mistake.

### Can a report describe a handover that never occurred?

Suppose the note mentions a *second* handover at 14:06. Nobody came back. In the previous example a real handover was misdescribed. In this one we cannot simply introduce a second actual handover as the object of the relation. Doing so would treat the assertion as proof of the event it asserts.

One can still identify the note, its author, the grocer and the order. We can record that somebody asserted a second handover and investigate the reference separately. Smith and Ceusters’s work on aboutness examines precisely why a complex representation deserves more careful treatment than a single yes-or-no verdict on the whole document.

## 2.9 Three uses of a mark

The grocer writes *40* in three places. In the quantity column of an order she is asking for forty cartons. On a tally she is reporting how many she counted. Beside the word *Bay* she is identifying a place. A scanner may read all three marks with equal accuracy.

The three-stratum model uses a further distinction within $S_3$ to say what work a piece of content is doing. This is the book’s way of organising the case. IAO supplies relevant terms, including *directive information entity* and *measurement datum*. Its taxonomy has other branches and purposes.

| Use | An example from the load | What could go wrong? |
| --- | --- | --- |
| Descriptive $S_{3a}$ | “I counted forty.” | The assertion can be false. |
| Directive $S_{3b}$ | “Deliver forty.” | The instruction can be ignored. |
| Designative $S_{3c}$ | “Bay 40” | The sign can pick out the wrong bay. |

### Direction of fit

When the tally disagrees with the load, a competent observer rechecks the tally. When a packing instruction calls for forty and the packer has assembled thirty-eight, the packer ordinarily adds two. The direction in which a discrepancy calls for correction is a useful clue to the distinction between description and direction.

It is a clue with limits. If a clerk has mistyped a directive, changing the instruction itself may be the right response. One must first determine which requirement governs the task. A draft handling instruction can express exactly what its writer wants before anybody has adopted it.

A single form often contains all three uses. If a bay number occurs inside an instruction printed beneath a count, asking whether the *document* is descriptive or directive loses the interesting structure. Examine the components, then ask what was done with the form when it was issued.

## 2.10 Following a particular

The driver reads out *C17*. Unfortunately both depots have a carton C17. One clerk asks for the depot. Another asks for the date. A third asks whether the code was fixed to a carton or to the reusable cage in which it travelled. Each question excludes a different source of error.

Ceusters and Smith developed **referent tracking** for electronic health records. The motivating distinction travels well. A code for a kind of thing tells us what sort of thing we encountered. An identifier assigned to a particular should let us refer to that very individual again. The original framework uses instance unique identifiers (IUIs) and records their assignment. We shall borrow the distinction without assuming the depots already operate such a system.

![Two local codes converge on one carton, while the same bare code issued at another depot points elsewhere.](../images/identifiers.svg)

*Figure 2.4* One individual can acquire several local names. Conversely, the same characters can name different individuals in different registers. Each arrow represents an assignment supported by evidence.

### What an assignment records

An identifier practice needs an issuer, a scope, a target and an occasion of assignment. If identifiers are reused, it also needs the period in which an assignment applies. A record of the person who made the assignment helps us investigate a mistake.

Two consequences follow. First, the same carton can return to the depot and receive a different local number. Combining counts by string alone will count it twice. Second, two cartons can arrive bearing the same characters. Grouping by those characters will lose a carton. Neither failure requires a mistyped character. Both arise from forgetting the practice within which the sign had a use.

## 2.11 Unresolved, mistaken or empty?

The clerk cannot find *C17* in the local register. One possibility is that the carton came from the other depot. Another is that an operator typed a code from a training exercise and came to believe that there was an extra carton in the van. An unsuccessful lookup fits either story.

Smith and Ceusters distinguish representational units according to whether reference succeeds and how failure is understood. The following terminology comes from their 2015 paper on aboutness, page 4. The examples assume that we know the history in each case.

| Term | What it means in the example |
| --- | --- |
| RRU · Referring representational unit | The name picks out the particular carton intended. |
| NRU · Non-referring representational unit | The putative name fails to pick anything out. |
| UNRU · Unrecognised non-referring representational unit | The clerk still believes in the supposed extra carton. |
| RNRU · Recognised non-referring representational unit | The clerk has established how the fictitious extra carton arose. |

### Why the distinction matters

The last two rows refine the second. They presuppose failure of reference. A clerk who has yet to check a perfectly good code is in a different position. In our register we can write *unresolved* to express the present state of the investigation. That tells a later clerk where to resume without deciding whether any carton exists.

Now imagine that the clerk has verified two genuine names for the same carton. Both can refer successfully. A cross-reference preserves the history of both assignments. Marking one name as empty would erase the very information that explains how the apparent extra unit entered the count.

> **A further possibility**
>
> The driver reads the code of a real carton belonging to the other order. Reference succeeds in the issuer’s register. The proposed allocation is wrong. A lookup that checks only for existence cannot discover this error.

## 2.12 The life of an instruction

At 09:00 the supplier’s transport manager issues an instruction authorising delivery to a side door. At 11:00 she revokes the authorisation by the procedure the firm has adopted. A driver who left at ten still has the printed instruction. At noon he consults it and drives to the side door.

Is the instruction still in existence? A hurried answer either deprives the driver of something he plainly read, or leaves the manager unable to withdraw an authority without destroying every sheet. The question has fused two histories.

![The authorisation ends at eleven. The paper survives and is consulted at noon.](../images/revocation.svg)

*Figure 2.5* A surviving copy can influence conduct after its authority has ended. The example assumes that revocation takes effect on entry in the register, without prior notice to the driver.

### Validity and practical reach

The **content** remains available through its printed copy. The **permission** has ceased under the stated rule. The **driver’s reading** is an occurrence that helps explain the journey. The existence of the first, the end of the second and the occurrence of the third are perfectly compatible.

Vary the rule. Suppose withdrawal takes effect only when the driver acknowledges it. If the driver has received nothing, the same physical sequence now goes with a different institutional history. The printed text alone cannot choose between them.

The supplier needs two answers. When did the authorisation end? Which holders can still act on an obsolete instruction? The first depends on the rule of withdrawal. The second calls for a map of recipients and copies. Even where notice is unnecessary for validity, it can be indispensable to prevent an avoidable trip.

## 2.13 Can a claim change hands?

After delivery the grocer owes the agreed price to the supplier. Suppose their institution permits the supplier to assign its claim to a finance house. Under the rule we stipulate, the same outstanding claim continues with a new holder. The grocer owes the amount once.

A difficulty arises if we identified the claim with one bearer’s particular creditor role. A role that inheres in the supplier cannot simply detach itself and begin to inhere in the finance house. Yet our rule explicitly preserves the claim. Is there a contradiction?

### Two descriptions of the transaction

We can preserve the identity of the claim $k$ while recording who holds it at a time. Write $s$ for the supplier, $f$ for the finance house and $t_1,t_2$ for times on opposite sides of the assignment.

$$
\operatorname{holds}(s,k,t_1)
\land \operatorname{holds}(f,k,t_2)
\land s \ne f .
$$

The continuity belongs to $k$. The supplier’s role in respect of that claim can end and a different bearer’s role can begin. We have added a domain account of a continuing claim, its holders and the act that changes them. BFO’s account of a role alone would not tell us whether the institution recognises such continuity.

Consider a contrasting rule under which the parties extinguish one claim and create a successor. Then we would need two identifiers and a relation linking the successor to its predecessor. Both histories could end with exactly the same outstanding balance and the same payee.

### Why the difference matters

Suppose a question was raised against the original claim before the transfer. A clerk needs to know which history and which rule to consult before carrying that question forward. Overwriting the payee name suppresses the assignment. Cloning the balance risks presenting the grocer with two outstanding sums. A faithful record preserves how the present position came about.

## 2.14 What the two classifications explain

BFO distinguishes a process from its participants and a quality from its bearers. The three strata introduced in Chapter 1 distinguish material, institutional and informational entities. Should the strata simply replace the top branches of BFO?

Try the proposed substitution on the receipt. The movement of a pen across paper unfolds in time. So does the exercise of a power to accept a consignment. The movement can occur during a rehearsal, with no act of acceptance. Whether it constitutes acceptance depends on the participants, the circumstances and the applicable rule.

| Item in the case | Question about its persistence | Enterprise question |
| --- | --- | --- |
| Sheet | Is this the original piece of paper? | Where is the carrier? |
| Inscription content | Does another copy convey it? | What did the clerk report? |
| Signing | When did the process occur? | In what capacity did Lea act? |
| Claim | What preserves its identity? | Who can demand performance? |

### A relation to be explained

An institution can make the performance of a specified procedure count as acceptance. The physical movements provide a basis for the act. The words give it intelligible content. The rule and circumstances determine its effect. Our account distinguishes these contributions without requiring three independent trips to the dock.

There is a philosophical choice here. One might describe a single event under different aspects, or distinguish the constituting process from the act it constitutes. A warehouse model should make its choice explicit before asserting that two event identifiers count two performances. The case requires us to preserve the difference between valid acceptance and rehearsal. It does not by itself settle the metaphysics of event identity.

For the rest of this book we distinguish the institutional act from its material performance and link the two. This makes room for a failed attempt and for a later dispute about the effect of a signature.

## 2.15 The driver’s two cartons

We can now answer the question with which the chapter opened. The driver finds two sound cartons. Both bear the right product code. Can the clerk credit them to the grocer?

Let $A$ be the set of individual cartons in the first handover and $B$ the set offered for the second. The first count was 38. The second is 2. The number of distinct cartons represented by both counts is

$$
|A \cup B| = |A| + |B| - |A \cap B| .
$$

The vertical bars mean “number of members”. The last term subtracts cartons counted on both occasions. If the two newly scanned labels belonged to cartons already on the dock, the intersection could contain two and the total would remain thirty-eight. If the sets are disjoint, the total reaches forty. That is the first test.

### Beyond arithmetic

The second test concerns conformity. The two may be from a lot the grocer agreed to exclude. The third concerns allocation. The supplier may have reserved both for a different buyer under terms that forbid substitution. The fourth concerns performance. Cartons still on the van are available for a handover that has yet to occur.

Change the facts. The terms permit substitution, the cartons conform, they are free for allocation and the supplier directs this driver to deliver them. He hands them to the grocer at 14:42. Under the terms of Chapter 1 the required quantity has now been delivered. The grocer need never have acquired a right to those two particular cartons before the handover.

A final caution concerns our notation. An identifier set is an adequate proxy for $A$ only if the assignments support the count. Two unique strings on one box can make the arithmetic come out beautifully and the answer come out wrong.

## 2.16 From a name to a warranted entry

Consider an assistant allowed to propose an amendment to the register. It supplies a plausible carton identifier and an order number. The following procedure is one engineering use of the distinctions we have made. Each step can fail after its predecessor has succeeded.

### 1 · Recover the assignment

The driver supplies *North depot, C17, today’s run*. The assignment record picks out one carton. If two current assignments fit, preserve both candidates and ask for a discriminating observation. If no assignment is available, record which source was searched. The physical search can continue.

### 2 · Check the kind of target

The object so identified must be a carton. A cage containing two cartons can have a valid code and travel to the right address. The observation *one cage* cannot be added to *thirty-eight cartons*. If we rely on a packing list, we must also establish that the contents remained as listed.

### 3 · Establish the relation to the order

Check the undertaking’s substitution terms, the lot, any prior allocation and the authority of whoever assigned the goods. The result may be a real carton that the clerk must decline to credit. That is a valuable finding. Deleting the carton from the register would turn an allocation problem into an inventory error.

### 4 · Record the outcome at the proper time

A receiving observation connects the carton with the handover. A later message can correct or corroborate that observation. Keep the time of the occurrence and the time the information became available separately. Record which evidence warranted the change so that a contrary observation can be assessed against it.

> **A limit of automation**
>
> A system that checks every reference can still accept a false claim about two real things. The fact that both the carton and the grocer exist tells us nothing about whether one reached the other.

## 2.17 Problems

### 1 · The travelling label

A clerk peels label C17 off a damaged carton, attaches it to a new carton and transfers the twelve bottles. The code was originally assigned to the cardboard container. Identify what persisted through the operation and what changed. Give an alternative assignment policy under which keeping the label could be appropriate.

### 2 · Two signatures

Lea acknowledges custody at 10:55. At 11:00 the manager withdraws her authority. The terminal uploads its stored record at 11:05. The office rejects it because the list of authorised receivers no longer includes her. Under what rule would this rejection be a mistake? Under what rule could it be correct?

### 3 · The extra carton

The morning report contains forty-one carton references. Two codes identify the same carton. One further code came from a training record and was mistakenly believed to identify another carton. Every remaining code correctly identifies a distinct carton. How many distinct cartons do the references establish? What did the discovery about the training record change?

### 4 · Which promise did the data settle?

The supplier agrees to keep an up-to-date packing instruction available to both depots for the whole week. On Friday the assistant reads the current version from both sites and finds agreement. Give a counterexample to its proposed conclusion. Describe an evidence source that would narrow the gap, and specify a limitation of that source.

> **A design problem**
>
> Sketch the smallest register that would let a new clerk reconstruct the case in Section 2.15 after one label had been replaced. Ask a partner to create two different histories that your register cannot distinguish. Decide whether that difference could change the grocer’s claim.

## 2.18 Worked answers

**1 · The travelling label.** The piece of paper, its inscription and the twelve bottles can persist. The original box and the replacement are distinct. Reusing C17 without a record of the change will make a query about damaged packaging return the new box. If C17 identifies a particular collection of bottles whose membership has been preserved, moving the label can be appropriate. Record the sequence of containers either way.

**2 · Two signatures.** Under a rule that makes a properly authorised acknowledgement effective when signed at the dock, check authority at 10:55. Upload time measures delay. Under a different rule requiring valid authority on registration, the 11:05 check may decide the issue. A record of both times lets us apply either rule without changing the history.

**3 · The extra carton.** The pair of aliases contributes one excess reference. The training code contributes another. The remaining number of distinct referents is $41-1-1=39$. This gives a count of identified cartons, with no guarantee that all were on the van. The empty reference went from unrecognised to recognised. No carton disappeared at the moment of discovery.

**4 · A week of availability.** Both depots might have lost access on Tuesday. A correct reading on Friday cannot exclude that history. Time-stamped probes from each depot establish availability on the occasions sampled. An interruption between probes could still escape. If the undertaking tolerates short interruptions, specify their duration and consider whether the observations could detect every interruption that matters.

### One answer to the design problem

Begin with a carton register, a dated history of label assignments, a record of handovers with their participants, and a link allocating each accepted unit to an undertaking. Associate observations with the events they describe. A model with one mutable *current label* cannot reconstruct an earlier scan after relabelling. Add an effective period to the assignment and try the exercise again. The point is to discover what the missing distinction costs.

## 2.19 Guide to the sources

### Categories and relations

[ISO/IEC 21838-2:2021](https://www.iso.org/standard/74572.html) specifies Basic Formal Ontology. The [BFO 2020 repository](https://github.com/BFO-ontology/BFO-2020) provides the formal artefacts. In the [core vocabulary](https://github.com/BFO-ontology/BFO-2020/blob/master/21838-2/owl/bfo-core.ttl), compare *role* (BFO:0000023), *specifically dependent continuant* (BFO:0000020), *generically dependent continuant* (BFO:0000031), *inheres in* (BFO:0000197) and *concretizes* (BFO:0000059). Ask which relates an inscription to a bearer and which relates it to repeatable content.

### Information and aboutness

The OBO Foundry entry for the [Information Artifact Ontology](https://obofoundry.org/ontology/iao.html) links to its vocabulary and the ontology of document acts. Begin with *information content entity* (IAO:0000030) and *directive information entity* (IAO:0000033).

Barry Smith and Werner Ceusters, [“Aboutness”](https://ceur-ws.org/Vol-1515/regular10.pdf), *International Conference on Biomedical Ontology* (2015), examine how the parts of a representation relate to their targets. Compare the distinctions on page 4 with the examples in Section 2.11.

### Reference and correction

Werner Ceusters and Barry Smith, [“Strategies for Referent Tracking in Electronic Health Records”](https://pubmed.ncbi.nlm.nih.gov/16198639/), *Journal of Biomedical Informatics* (2006), explain why a code for a type cannot do the work of a name for a particular. Read Werner Ceusters’s [“Dealing with Mistakes in a Referent Tracking System”](https://www.referent-tracking.com/RTU/files/OIC2007CeustersRevised/1.0/OIC2007CeustersRevised.pdf) (2007) alongside the travelling-label problem.

### The next question

The grocer now holds the goods. The order, the permission to use a side door, the instruction on the label and the two records of handover all have different histories. The next task is to say which differences the three strata capture, and what connects an act in one stratum with a change in another.
