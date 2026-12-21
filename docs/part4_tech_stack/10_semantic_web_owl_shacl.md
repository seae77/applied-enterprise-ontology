# A graph of the handovers

The grocer has three pieces of paper. The first is her original receipt for thirty-eight cartons. The second is the office copy of the same receipt. The third records the arrival of two more. The office has scanned all three.

A developer offers to add up the quantities in the archive. The result is seventy-eight. Another offers to remove duplicate numbers before adding. That gives forty. Before accepting the second answer, replace the delivery with two separate handovers of twenty each. The proposed cure now gives twenty.

What deserves a name in the data? The mistake has very little to do with addition. We need to be able to count handovers while retaining all the papers.

![Two reports point to a first handover and one to a second. Both handovers point to one order.](../images/graph.svg)

*Figure 10.1* Move across the graph before choosing what to aggregate. The first two paths meet at the same event.

## 10.1 The smallest useful claim

The Resource Description Framework expresses a claim as a triple with subject, predicate and object. An IRI is a globally scoped identifier that can serve as a name. A literal carries a value such as an integer or a dated time. A blank node lets a graph describe something without assigning it a global name. See [RDF 1.1 Concepts](https://www.w3.org/TR/rdf11-concepts/).

In the following Turtle fragment the prefix `d:` abbreviates a common namespace. The letter `a` says that an individual belongs to a class. A semicolon continues with the same subject. The final full stop ends the statement.

```turtle
@prefix d: <https://example.org/dock/> .

d:first a d:Handover ;
    d:forOrder d:order73 ;
    d:count 38 ;
    d:unit d:Carton .

d:dockSlip d:reports d:first .
d:officeCopy d:reports d:first .
```

The IRI ending in *first* names a handover. The name ending in *dockSlip* names a report. The integer 38 gives the count asserted here for that event. The graph alone offers no assurance that the report was honest or that an independent person actually counted anything.

Suppose two witnesses disagree. Asserting both 38 and 40 directly as counts of the handover gives an ambiguous description. Give each observation a name, attach its count to it and link it to the event. An accepted assessment can then cite the observations on which it relies. The simplified graph in Appendix D starts after that assessment.

## 10.2 Inference with a surprising consequence

Add the following vocabulary declarations.

```turtle
@prefix d: <https://example.org/dock/> .
@prefix rdfs: <http://www.w3.org/2000/01/rdf-schema#> .

d:Handover rdfs:subClassOf d:Event .
d:reports rdfs:domain d:Report ;
          rdfs:range d:Event .
```

Under [RDF Schema](https://www.w3.org/TR/rdf-schema/) reasoning the first handover is an event. The dock slip is a report. We can derive that last fact without finding a line explicitly typing the slip.

A novice adds the triple `d:driver d:reports d:first` to say that the driver reported the event. The reasoner infers that the driver is a report. The novice expected a warning about a misuse of the predicate. The declaration supplies an inference rule. Give reporting by a person its own predicate, or represent a reporting activity with a person as participant and a report as output.

The direction of repair matters. Adding a second domain of Person to the same property would infer both classes for each subject. If a property is deliberately shared, choose a sufficiently general domain or model the intended combination explicitly. For data admission, use a shape such as the ones in Chapter 12.

## 10.3 OWL and possible worlds

The Web Ontology Language lets us make stronger commitments. Suppose every completed handover is a handover and has some recipient of type Buyer. In description logic one might write

$$
\mathsf{Completed}\sqsubseteq\mathsf{Handover}
\sqcap \exists\,\mathsf{recipient}.\mathsf{Buyer}.
$$

Read the left side as a class and the right side as an intersection. Every member on the left must be in both classes described on the right. The dot restricts the type of the recipient. The statement leaves open whether the buyer has been given a name in our file.

Now assert that the first handover is completed. A model can satisfy the axiom by including a buyer whose identity the graph has yet to disclose. An application that must send the buyer a letter still needs an addressable recipient. The [OWL 2 Primer](https://www.w3.org/TR/owl2-primer/) develops this open-world reading.

Another surprise follows when we require exactly one recipient and assert two recipient names. OWL does not generally insist that different names denote different individuals. A model may interpret the names as aliases. Add evidence that they are distinct and the same assertions can become inconsistent. This distinction returns in Chapter 19.

### Open to what?

An open world is a claim about what follows from the given statements. A closed operational register is an undertaking about what its maintainers captured. The two can coexist. The office may know that all registered handovers for Tuesday have been imported while remaining unable to enumerate every person who witnessed one.

Describe the precise property that is closed. A complete list of handovers does not give a complete list of damage claims. Even a complete set of claims filed by Wednesday says little about claims first raised on Thursday.

## 10.4 A query with two answers

Load the first listing of Appendix D into an empty default graph. It gives two handovers and three reports. Run this query under ordinary graph matching.

```sparql
PREFIX d: <https://example.org/dock/>
SELECT ?event ?report ?q
WHERE {
  ?report d:reports ?event .
  ?event d:count ?q .
}
ORDER BY ?event ?report
```

The matches are the first handover with the dock slip, that same event with the office copy and the second handover with the return slip. The graph is a set of triples. A query result can nevertheless contain a row for every matching combination. Project away the report name and the two matches for 38 remain.

Use a test of existence if all you need from a report is that at least one is present.

```sparql
PREFIX d: <https://example.org/dock/>
SELECT ?order (SUM(?q) AS ?total)
WHERE {
  ?event a d:Handover ;
         d:forOrder ?order ;
         d:unit d:Carton ;
         d:count ?q .
  FILTER EXISTS { ?report d:reports ?event }
}
GROUP BY ?order
```

This gives 40 on the supplied graph. The count is still conditional on one accepted value per handover, a correct unit and a distinct event for each contribution. A duplicate event under a new name will still inflate the result. A pair of handovers containing the same physical carton may also pass. Chapter 8 demands disjoint credited units where that matters.

Try substituting `SUM(DISTINCT ?q)` in a joined query. It suppresses equal *values*. Two deliveries of twenty demonstrate why distinct events and distinct amounts are different criteria. The [SPARQL 1.1 Query specification](https://www.w3.org/TR/sparql11-query/) gives the evaluation rules for matching, filtering and aggregation.

## 10.5 A missing row

The director wants orders with no known handover. Begin with the population of orders. Starting with handovers guarantees that the most important cases for this question are absent.

```sparql
PREFIX d: <https://example.org/dock/>
SELECT ?order WHERE {
  ?order a d:Order .
  FILTER NOT EXISTS { ?h d:forOrder ?order }
}
```

On the supplied graph there is no match. Add `d:order74 a d:Order .` with the prefix in scope. The query returns order 74. That is a reproducible claim about this graph under this matching regime. To accuse a supplier of missing a delivery, establish that the deadline has passed and that all qualifying handovers would be present. Chapter 7 supplies the missing bridge.

There is a subtle bug if invoices also use `d:forOrder`. An invoice for order 74 can silence the warning. Add `?h a d:Handover .` inside the negative pattern and decide whether subclasses will be materialised or inferred. A name that seemed specific in a small vocabulary has acquired a second user.

### An order with no matches in a summary report

A second developer wants one row for every order, including those still waiting for a first handover. The following query counts named handover events linked to each known order.

```sparql
PREFIX d: <https://example.org/dock/>
SELECT ?order (COUNT(DISTINCT ?event) AS ?events)
WHERE {
  ?order a d:Order .
  OPTIONAL {
    ?event a d:Handover ;
           d:forOrder ?order .
  }
}
GROUP BY ?order
ORDER BY ?order
```

With order 74 added, order 73 has two and order 74 has zero. The optional pattern preserves an order when there is no matching event. Counting the bound event variable then yields zero on the unmatched group. Change the expression to `COUNT(*)`. It counts the retained solution, so the order with no handover is suddenly credited with one row. Inspect the unaggregated solutions whenever such a result looks surprising.

What does the zero tell the office? There are zero distinct event terms found by this pattern for order 74 in the chosen graph. It cannot tell the office that the driver stayed home. Nor is two the number of cartons on order 73. Using a column label such as *number of recorded handovers* keeps the aggregate tied to the entity that was counted.

### An inconvenient alias

In a fresh graph assign a second name to the first handover. Copy its order link, count and class assertion to that name. Under ordinary matching the query now counts three event terms. Even a carefully written `DISTINCT` cannot discover for itself that two terms denote one event.

One possible repair is to resolve aliases into a canonical event identity before computing this report. Keep the source names and the basis for the resolution. A later challenge to the resolution may require recomputing the total. Another practice might treat the two names as unresolved and report a range. The database language can express either choice once the office makes it.

## 10.6 Laboratory questions

**1 · Evidence lost.** Delete the return slip triple while retaining the second handover. What does the aggregation return? What would a query without the existence test return?

**2 · Anonymous buyers.** An ontology demands a buyer for every completed handover. A report processor demands a customer identifier. Explain why an OWL reasoner and the processor can give apparently opposed results on the same data.

**3 · Two spellings.** A service asserts that the two slip names denote the same information content. Under what interpretation would identifying the two report nodes destroy useful information?

### Laboratory findings

**1.** The aggregation returns 38 because only the first event still has a report. The unrestricted event total is 40. This experiment changes the evidence available to the query while preserving both event assertions. Name the output *quantity on reported events* until stronger conditions have been established.

**2.** An unnamed buyer can satisfy an existential requirement. The processor needs an identifier in the submitted data, perhaps resolvable in an appointed registry. Test the existence of a conforming field at admission. The semantic requirement continues to govern possible interpretations of the handover.

**3.** If the nodes represent individual sheets, their different locations, issue histories or signatures matter. Link both to the same content if that sameness is justified. A statement of strict identity between the sheets would allow a location asserted of one to be inferred of the other.

### A final experiment with two twenties

Start again from Appendix D. Change the two event counts to 20 and 20. Leave both reports of the first handover in place. Before running a query, write down three totals. What do you expect from adding all joined rows, adding distinct numeric values, and adding the counts of distinct reported events?

| Operation | Inputs to addition | Result |
| --- | --- | --- |
| Join reports to events | 20, 20, 20 | 60 |
| Keep distinct numeric values | 20 | 20 |
| Use the event as the unit of account | 20, 20 | 40 |

This is a better test of the office’s report than the first example alone. On the original data the second and third methods both gave forty. An examiner who stopped there could have approved an algorithm that silently loses a handover every time two quantities coincide.

Try a last change. Keep the events and remove every report of the first one. Under the stated existence filter only the second twenty contributes. The unfiltered register of event assertions still totals forty. Two responsible readers can now quote different totals and both be right, provided they explain which population they counted.

The exercise also tells a database administrator which connections the office will traverse repeatedly. The clerk needs access by order when calculating a balance and by report when investigating a challenge. A design that preserves both paths can answer a dispute without rebuilding yesterday’s calculation from loose pieces of paper.

The graph has made the common event visible. Where to keep the graph is a further decision. For that decision we need to know what people will ask of it on a busy day.
