# The jar, the tray and the order

A customer orders one jar of almond butter from an online shop. The shop’s order system records article 4410 at quantity 1. The order is passed to a contract warehouse. The warehouse’s system also knows article 4410. It knows it in the form delivered by the supplier, a shrink-wrapped tray of eight jars. In the warehouse’s records the stock-keeping unit of article 4410 is the tray. The pick task reads *article 4410, quantity 1*. The picker picks one. The customer receives eight jars of almond butter and an invoice for one.

No number was wrong. The shop sent 1 and the warehouse received 1. What was lost in transit was something neither system thought to send, because each knew it so well. One what?

In this case study the catalogue is managed in Odoo, the shop runs on Vendure and an independent warehouse operates its own picking service. We shall construct the interface between them. The error belongs to the agreement we have invented for these three parties. We have no reason to attribute it to the standard behaviour of either product.

## 17.1 Following a transaction backwards

Start with what the customer saw. The order confirmation says “Almond butter, 250 g jar, quantity 1, 6 francs”. The shipping label identifies a parcel with a weight consistent with several jars. The worker at the bench remembers a sealed tray. The desk retrieves a pick for one unit of 4410. The outbound message also says one. The shop administrator opens the catalogue. There is a picture of a jar. The administrator asks where the eight came from.

An investigator who starts with the code may spend the afternoon looking for a multiplication by eight. In this history there is none. The warehouse did the multiplication by selecting a complete tray. A physical practice supplied the conversion omitted from the interface.

Draw a line each time the system changes the subject of a number.

| Boundary | Thing being identified | Meaning of one |
| --- | --- | --- |
| Commercial offer | Purchasable variant | A 250 g jar |
| Sales line | Unit promised under that offer | One jar |
| Supplier packaging | Article in a specified pack | A tray of eight |
| Pick instruction | Handling unit permitted at that bench | One sealed tray |
| Transport label | Parcel | Whatever was packed inside |

The one parcel on the label counts packages tendered for carriage. That number can remain true throughout the dispute. Changing it to eight would introduce a new error.

## 17.2 A map of parts and wholes

**Mereology** is the study of parts and wholes. Its practical lesson here is that several relationships are casually expressed by *part of*. The [overview of mereology](https://plato.stanford.edu/entries/mereology/) discusses the conditions under which a part of a part is a part of the whole. Before using such an inference, identify the relation on each step.

Almonds are an ingredient of the butter. The butter is contained in the jar. The jar is a unit in a tray. The jar may belong to production lot 17 and be a component of a gift set. A sales line is an item in an order. Nobody should infer from this sequence that a sales line contains almonds.

Now imagine a recall of production lot 17. A gift set containing one affected jar may have to be withheld under the recall procedure. The other components do not thereby acquire lot number 17. If the unaffected items are removed and sold separately under an allowed procedure, their own identities matter. A model that propagates every property up and down a generic *part of* relation makes that decision almost impossible to express.

Try the reverse inference with weight. A tray holds eight 250 g portions of butter. Net contents total 2,000 g. Gross freight weight includes the jars, lids, wrapping and tray. If the carrier charges per parcel there is another aggregation rule. Write **what is measured**, **over which parts** and **how the values combine** beside each quantity.

## 17.3 The typed conversion

The [Odoo packaging guide](https://www.odoo.com/documentation/19.0/applications/inventory_and_mrp/inventory/product_management/configure/packaging.html) describes product-specific packaging and its contained quantity. [Vendure’s product documentation](https://docs.vendure.io/current/framework/core-concepts/products) distinguishes products from their purchasable variants. The integration must decide how the chosen variant corresponds to the item and packaging at the receiving warehouse.

For article $a$ and packing edition $v$, define $k(a,v)$ as the number of jars in a full tray. For a count $n$ of full trays, the number of jars is

$$
J(n,a,v)=n\,k(a,v).
$$

The inverse is subtle. Divide a request for $j$ jars by $k$ to obtain the unique integer pair $q,r$ with

$$
j=qk+r,\qquad 0\leq r<k.
$$

There are $q$ whole trays and $r$ loose jars. A bench that cannot split a tray needs another route if $r>0$. The arithmetic cannot license rounding. The floor gives a shortage. The ceiling gives a surplus.

| Customer asks for | Full trays at eight | Loose jars | Sealed-only outcome |
| --- | --- | --- | --- |
| 1 | 0 | 1 | Cannot fill exactly |
| 8 | 1 | 0 | One tray |
| 10 | 1 | 2 | Cannot fill exactly |
| 16 | 2 | 0 | Two trays |

At a split-capable bench, picking ten jars as a sealed tray and two loose ones may require opening another tray. If inventory starts at three sealed trays and no loose jars, the final inventory is one sealed tray and six loose jars. Check conservation. Twenty-four jars at the beginning equal ten sent plus fourteen remaining. Keeping the count of sealed trays at two would overstate what can be sold next as unopened packs.

### The conversion that changes on Monday

Suppose the supplier reduces packaging to six. The warehouse has four old trays and five new ones. How many jars are there? The answer is $4\times8+5\times6=62$. Applying the new conversion to all nine trays gives 54. Applying the old conversion gives 72. An effective date on the catalogue helps identify what was ordered, but old stock may still be physically present. Associate the actual composition with the stock being counted.

There is a deeper identity question if the shop offers “one tray” without specifying its contents. Which composition did the buyer accept? Recover the offer as displayed at purchase. A contemporary product lookup may truthfully describe today’s tray and misdescribe Friday’s promise.

## 17.4 A contract at the interface

One possible outgoing instruction looks like this. The identifiers name the historical sale and the intended article. Resolution of available stock is still a job for the warehouse.

```yaml
order: S73
line: L2
offer_edition: retail_5
article: "4410"
sale_variant: jar_250g
quantity: 10
unit: jar
substitution: none
split_allowed: true
```

The response should identify the instruction, actual handling units, the composition of any tray used, the allocation and the remaining quantity. Agreement on the unit *jar* must include the intended jar size. A generic identifier shared by the 250 g and 500 g variants could pass the count test and double the weight.

Run the conversion both ways. Start with ten jars. Produce one tray of eight and two loose. Expand the response back into jars using its actual packaging. Check that the ten returned units correspond to the right article, that the warehouse is permitted to split and that the same units have not been assigned elsewhere. The round trip is necessary but can still miss two components that share the very same wrong conversion factor. Inspect an actual pack specification independently.

## 17.5 One order, several answers

The same customer ordered a mug and a box of tea. The mug was delivered. The tea is awaiting stock. Eight jars arrived where one was due. What should the order page say?

For a line $i$ distinguish the ordered quantity $q_i$, accepted conforming quantity $a_i$, and disposition of any excess. An informational progress indicator can count $a_i$ up to $q_i$. A full-performance conclusion needs all required lines covered and whatever other terms the agreement specifies. A firm may separately require the resolution of excess goods before closing the service case.

In this example the customer can have the entire promised amount of almond butter while still facing a burden of seven unwanted jars. Capping a contribution at one permits sensible progress reporting. It also hides the surplus unless a separate discrepancy remains visible. A safe design preserves both.

### When an average conceals a veto

Suppose the catalogue receives 100 points for photography, 100 for spelling, 100 for completeness and 0 for accurate unit conversion. Its equal-weight score is 75. Another entry receives 70 on every dimension. Which may be sold? Under a rule requiring verified unit conversion only the second is even eligible if 70 satisfies that requirement. The firm can then rank eligible offers by presentation quality.

A compensatory score has a legitimate use when the trade is intended. A better photograph may justify a shorter description. No amount of photographic excellence tells a picker how many jars to send. Separate requirements that determine eligibility from preferences that order the eligible alternatives.

## 17.6 Friday’s release revisited

The correction now exists in the integration component. The release engineer selects that revision, records the catalogue edition and builds the release together with the storefront. A staging request for one jar yields one loose-jar pick. The sealed-only warehouse returns *cannot fulfil exactly*. Both are correct for their respective capabilities.

The operations manager asks for one more observation. Open the customer-facing channel with the same region, variant and packaging that produced the incident. Obtain a non-binding quotation. Follow its unit through the actual release and inspect the proposed pick before dispatch. A successful test in a different warehouse can leave the affected customer’s path unchanged.

On the marketplace a cached offer still describes a full tray. If that offer is sold by the tray it needs a separate mapping. If it was supposed to sell a jar, the correction must reach the listing and be observed there. Withdrawal at the origin alone leaves Chapter 5’s live copy problem.

### A remedy for the first customer

The firm still owes a response to the original complaint. Identify the goods received, the customer’s understanding and the remedy available under the trading terms. Suppose the company authorises the buyer to retain the extra jars at no charge. Record that decision against the surplus and account for the stock actually dispatched. The corrected mapping governs future orders. It cannot convert last week’s parcel into a parcel of one.

### Who pays for the correction?

The manager wants a measure of the incident. The customer paid 6 francs for one jar and received eight. At the shop’s advertised single-jar price the seven additional jars would list for 42 francs. Is that the firm’s loss?

Suppose the firm’s cost is 3 francs per jar and the carrier charged an extra 4 francs for the heavier parcel. If the customer keeps all eight, the incremental product cost over the intended dispatch is $7\times3=21$ francs. With the incremental carriage the additional outlay in this simplified comparison is 25 francs. The difference between 42 and 25 is a difference in what the figures measure. We have no evidence that seven additional jars would otherwise have been sold at retail.

If the goods are recovered and can be put back into stock, the calculation changes. Record the actual units recovered, their condition and any additional handling or transport. Keep the commercial decision to waive a charge separate from a valuation of stock. A single field headed *impact* invites the manager to add foregone hypothetical revenue, outlay and a transfer between stock locations.

The same incident thus supplies a physical discrepancy of seven jars, a customer dispute about one parcel and several possible financial measures. Preserve the question with the number. Otherwise a careful repair of quantity semantics simply moves the original mistake into the management report.

## 17.7 Case conference

**1 · No loose stock.** The buyer orders 14 jars. The warehouse has one sealed tray of eight and one sealed tray of six. It cannot split. Can it fulfil the order? What additional fact would reverse your answer?

**2 · The gift set.** Each gift set requires two jars and a spoon. The warehouse has twenty sound jars and seven spoons. Calculate the maximum complete sets. Can a forecast based on a mean component coverage answer the same question?

**3 · The historical rerun.** An analyst values last month’s tray sales using this month’s factor. Give a case in which using the edition on the sale is still inadequate for reconstructing physical outflow.

**4 · The convincing test.** The shop and warehouse both say that a tray contains eight. A third-party packer has changed to six without warning. Which observations in the acceptance procedure will and will not detect the change?

### Worked responses

**1.** The two trays total fourteen. The order can be met exactly if the terms permit both editions, the jars are interchangeable and the packs can be assigned to this line. A requirement for a single batch or a particular pack edition may prohibit this otherwise perfect combination.

**2.** The maximum is $\min(\lfloor20/2\rfloor,7)=7$. The remaining six jars cannot replace the missing spoons. An average would permit a surplus in one dimension to compensate for a shortage in another. The recipe allows no such substitution.

**3.** A warehouse may have substituted an older tray from remaining stock, perhaps under an expressly permitted equivalent-quantity rule with loose pieces added. The sale fixes the commercial expectation. The pick and packing evidence determine the physical outflow. Keep both histories.

**4.** A round trip based on the two agreed tables will reproduce eight. A check against a new pack from the affected lot or a verified current packing declaration can reveal six. A photograph of the old packaging may be excellent evidence about an earlier shipment and a poor witness for the present one.

The customer’s complaint has generated at least three pieces of work. Someone must settle the individual case, someone must repair the integration and someone must check the other channels. The original message is a particularly bad place to store a single tick for all three.
