# Three strata and seven sublayers

A distributor of organic groceries keeps its goods in a warehouse run by another company. Every night the warehouse sends a file listing what is on its shelves. Every night a reconciliation job at the distributor compares that file with the distributor’s own stock ledger and, where the two disagree, adjusts the ledger to match the file. The job has run for years. It is considered one of the most reliable parts of the system, because after it runs, the two sides always agree.

One morning the ledger shows forty cartons of herbal tea fewer than the day before. Nobody sold forty cartons of herbal tea. There is no order, no delivery note, no invoice. There is only an adjustment line, written by the reconciliation job at 02:14, reading *quantity corrected by −40*.

Three stories fit the entry. Someone miscounted. Someone loaded a truck without issuing the usual papers. Or someone tipped forty sodden cartons into the waste container after the roof leaked. We need a recount, an investigation of a dispatch, or an assessment of damage. Tomorrow morning the one thing nobody will need is a fourth copy of the new balance.

Suppose you have half an hour with the warehouse manager before the next shift starts. Which question will you ask first? It is worth committing yourself to a question before reading on. I would ask what the warehouse meant by *on the shelf*. The tea may be in the warehouse, intact and accounted for, just outside the area covered by the file.

## 3.1 Who has the last word?

If two internal reports disagree about a customer’s address, one of them should be declared authoritative and the other should follow it. The phrase “single source of truth” expresses a sound objection to maintaining the same fact in two places.

Notice the quiet slide in the phrase. There is a difference between the place where one looks to find out what is true and what makes it true. The address in the master table is authoritative for the other tables. The customer’s actual front door is authoritative for the master table. When the phrase is shortened to “the truth,” the second relation disappears, and with it the possibility that the master table is simply wrong about the world.

The apparent exception is interesting. Suppose a theatrical company declares that all correspondence delivered to the address entered in a certain register counts as properly served under its internal procedure. The register can now settle a dispute about the proper address even when the company has moved. The courier who asks where to unload the scenery still needs the actual door.

Write both questions on the same card. Change the registered address while leaving the building alone. Change the loading entrance while leaving the register alone. A record that answers both questions yesterday can give the wrong answer to either tomorrow. The way forward is to make the two dependencies explicit.

## 3.2 Drawing the seven distinctions

We shall call the subject whose condition matters for a given question its **locus**. A locus is selected by the question. The organisation that holds the database and the location of the server rarely settle it. Begin with the material, institutional and informational strata introduced in Chapter 1. Refine the first into two, the second into two and the third into three.

![Material participants and processes, institutional positions and acts, informational descriptions, directives and designators.](../images/seven.svg)

*Figure 3.1* Seven places to ask what has changed. Read each row from left to right. The columns have no significance across rows.

### Material participants and processes

The cartons, the pallet, the warehouse and the worker persist as the loading proceeds. The loading unfolds. In the working vocabulary of this book we put the material participants in $S_{1a}$ and their processes in $S_{1b}$. Questions about the weight and condition of a carton travel with its bearer. Chapter 2 supplied a finer distinction between a quality and its bearer. We retain it when weight is at issue.

To see the value of the split, photograph the bay just before noon and again just after. The pallet stands exactly where it stood. Has there been a movement? The photographs permit both an idle minute and a minute in which the fork-lift lifted the pallet, the driver heard a warning and put it down. The safety officer may care intensely about which minute occurred. The stock clerk may be satisfied with the endpoints.

### Institutional continuants and acts

Use $S_{2a}$ for what stands in force and $S_{2b}$ for the acts by which an institution makes a difference to that standing. A power to release stock can run for a week. Its exercise can take a second. A supervisor might exercise the same power fifty times. An event register and a register of current powers should give different counts.

Within $S_{2a}$ distinguish the rules of the practice, $S_{2a.1}$, from the particular positions they support, $S_{2a.2}$. A procedural rule explains how a supervisor may release goods. A standing requirement might demand that quarantined goods remain segregated. A grant makes this supervisor competent for this depot. A directed obligation makes a particular supplier answerable to a particular buyer for particular goods. You can lose the grant and retain a duty to account for yesterday’s release.

There is a useful question about beginnings. Who first empowered the person who empowered the supervisor? In modelling this depot we can take the constitution of the operating company and an initial set of appointments as given. An investigation of a disputed takeover might have to open that assumption. Every demonstration of authority should let its reader see where the investigation stopped.

### Information in three uses

“The tea is in bay four” reports a location. “Put the tea in bay four” directs a movement. “Bay four” on a sign identifies a place. Distinguish $S_{3a}$, $S_{3b}$ and $S_{3c}$ by these uses. The same two words occur in all three. A sign may do double duty, identifying an area and directing a driver there. Analyse each use separately if it can go wrong separately.

Now imagine that an electrician has swapped the signs. A second count under the same signs can reproduce the first error with great precision. A plan tied to fixed walls offers another way of locating the bay. This is why Chapter 1’s independence question extends to names. Two observations made by different people may inherit the same defective assignment of a name.

## 3.3 From a sentence to a model

Take the apparently simple sentence *The order was released at noon*. Try completing the following descriptions in your own words.

| What noon dates | Evidence to look for | What can remain unchanged |
| --- | --- | --- |
| Removal from the cage | A witnessed movement | The hold in the depot register |
| Lifting of the hold | A competent release act | The position of the goods |
| Posting of the news | A dated bulletin | Both goods and hold |
| Creation of the instruction | A new signed picking sheet | The picker’s knowledge |

The third line can be true when the bulletin is false. The fourth can be true when the sheet is still in the supervisor’s hand. Under a procedure that confers effect on signing, the fourth and second might share an occasion. Keep a link explaining why. That link tells a future reader what would change under a procedure requiring delivery of the sheet.

A useful modelling habit is to write a verb between every pair of boxes. The sheet *bears* a pattern. The pattern *concretises* an instruction. The instruction *specifies* a movement. The supervisor *exercises* a power. The release *terminates* a hold. A bulletin *reports* the release. Try reversing any arrow. A hold cannot report its own release, and the movement cannot specify the ink.

## 3.4 A reconstruction at 02:14

The warehouse manager retrieves the raw figures. At midnight there were 118 cartons in ordinary storage, 40 in quarantine and 12 waiting at dispatch. The distributor’s ledger showed 158. The export showed 118. The dispatch area contains goods whose collection has already been recognised under this company’s counting convention. The tea in quarantine is still held for the distributor.

Ask three questions and do the arithmetic before naming the discrepancy.

1. How many cartons are within the four walls? The count is $118+40+12=170$.
2. How many are held for the distributor under the stated convention? The answer is $118+40=158$.
3. How many may the sales desk promise now, assuming no further reservations? There are 118.

The overnight program took the best available answer to the third question and used it to overwrite a good answer to the second. It would be a mistake to repair the export by adding quarantine stock. The sales desk would be invited to sell goods held for inspection.

A more informative reconciliation compares like scopes and records the bridge between unlike scopes. Let $H$ be stock held for the distributor, $Q$ stock under quarantine and $A$ available stock. If those are the only two mutually exclusive dispositions of held goods, then

$$
H=A+Q.
$$

What if ten of the 118 are reserved? Introduce a separate disposition or change the definition of $A$. What if a reserved carton can also be quarantined? Subtracting both counts will deduct the overlap twice. Draw two overlapping circles and put a single carton in their intersection. That carton is the reason to retain membership information whenever the categories can overlap.

## 3.5 When is an edit enough?

The analyst finds the bad adjustment seven minutes after it ran. The wrong number still appears only in a private scratch calculation. Correcting the calculation and rerunning it may be sufficient. Now change the story. At 02:18 a replenishment process relied on the new number and sent a purchase order. Restoring the ledger leaves the purchase order outstanding.

Call a record **fixed for a purpose** once another party can reasonably rely on that version, or a consequential operation has actually used it. In this book the depot treats external transmission as sufficient because it often cannot see what the receiver has done. Fixity creates a reason to preserve the history and address the effects of reliance. It does not turn the old statement into a true one.

Imagine two copies of an erroneous invoice. The issuer quietly replaces its copy. The customer books the first one. A month later both parties quote the same number in good faith. They have a dispute that a date, a revision identifier and a clear notice of replacement might have prevented. The precise form of correction depends on the governing practice. In the depot’s internal purchasing procedure a recognised withdrawal can do the job. Once the truck has left there may also be a return to arrange.

> **The first wrong thing**
>
> Trace the earliest divergence at which a different intervention would change the outcome. Then follow the consequences forward. An informational error can generate a perfectly real commitment. Correcting its source leaves the later commitment to be addressed on its own terms.

## 3.6 Two objections

### Why not store every event?

An append-only log would have preserved the adjustment. It could tell us exactly when the distributor changed 158 to 118. To reproduce the decision it would also need the old interpretation of *available*, the scope of the warehouse export, the list of dispositions and the rule in force that night. A perfectly replayable computation can faithfully reproduce the error.

There is a more subtle limitation. Suppose the warehouse never recorded the unplanned dispatch. Replay cannot reconstruct an event absent from every input. The log can help the investigator establish the boundary of the evidence. A phone call to the receiving shop may still be the decisive inquiry.

### Can a single object occupy two strata?

A numbered theatre ticket looks like a counterexample. It is paper, it bears a seat number and it admits its holder. Try printing a second copy. There are two pieces of paper. Under an ordinary single-entry arrangement there is one admission to consume. Now transfer the entitlement while retaining the stub. The stub is a perfectly good souvenir. It is a poor reason for opening the door.

We could use *ticket* for the whole arrangement as long as nobody asked for a count, a transfer or a repair. Those are the very operations that an enterprise system performs. The split earns its keep at the door.

## 3.7 Problems at the depot

**1 · The moving boundary.** At midnight management redraws a painted boundary. One pallet containing six cartons is now in the quarantine area. Nothing moved. The procedure says that only an inspector can place goods on hold. Give one count that changed and two that stayed constant. How would an automatic area rule change your answer?

**2 · The duplicate order.** A screen shows two identical orders. Construct histories involving a duplicate display, two independently accepted orders and one order with two permissible releases. Propose the cheapest question that helps distinguish all three.

**3 · A stock equation.** Of 158 cartons held, 40 are quarantined, 10 reserved and 6 both. Calculate the number freely available. A colleague proposes that the system store only the two category totals. Show what the colleague would lose.

### Worked answers

**1.** The area count gains six. Total cartons in the depot and cartons under an institutional hold remain unchanged. With an automatic rule attaching a hold to every carton situated within the current boundary, the hold count could increase by six. Check for pre-existing holds before adding them. A movement sensor would miss the entire change.

**2.** Ask for the accepted undertakings and the release identifiers attached to each. One acceptance with one release displayed twice suggests projection or duplication. Two distinct acceptances support two orders if each has independent effect. One acceptance with two authorised releases supports an instalment plan. Repeated identifiers are a lead. Consult the underlying acts if the registry itself is suspect.

**3.** Unavailable stock is $40+10-6=44$. Freely available stock is 114. With disjoint categories the very same two totals yield 108. Knowing both totals puts availability somewhere between 108 and 118. The history of the six cartons in the overlap accounts for the difference.

The lesson of the quarantine area is easy to miss. Paint can matter to an institution. So can a spoken sentence. The next chapter asks how a sound made on one side of a counter can leave someone on the other side with a claim.
