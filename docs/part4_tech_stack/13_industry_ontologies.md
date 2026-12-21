# Identity across institutions

A fund-data service keeps, for every share class it follows, a folder named after a securities identifier. Into each folder go the records fetched from public sources. To fetch, the service asks a source for the identifier and stores whatever page comes back. The service assumes that the folder name identifies the subject of everything inside it. Everything downstream, from performance tables to rankings sent to clients, is built on that equation.

One of the sources does not always print the identifier on its pages. When asked for an identifier it does not know, it does what search engines do and returns its best guess. The service’s safeguard compared the identifier on the page with the identifier requested and rejected mismatches. Where the page printed no identifier, there was nothing to compare, and the safeguard reported *consistent*.

Consider a deliberately awkward exercise based on this failure. In a set of 49 folders with no positively verified source, independent review establishes that 48 contain a page about the wrong instrument. Eleven of the 48 contain the very same page. One case remains undecided. The folder name was present in every request. It was never established for the returned page.

What is the error rate? Among the 49 selected cases the confirmed mismatch fraction is $48/49$. Among the 48 decided cases it is $48/48$. For the whole service we lack both a denominator and a representative sample. Quoting either fraction as the failure rate of the service would introduce a new error into the investigation of the first.

## 13.1 Same what?

Guarino and Welty turned the question into an engineering method. In their [OntoClean analysis](https://iris.cnr.it/handle/20.500.14243/155475) (2002), each class in an ontology is examined for whether it supplies an identity criterion for its instances, and many modelling errors turn out to be a class inheriting from another with an incompatible criterion. One person may hold three customer accounts.

Consider the expression *the same fund*. A family name can occur across several funds. A fund may have several share classes. Classes can differ in fees, distribution policy, denomination or hedging. A series of prices for one class cannot simply be used for another because the two share a manager. A pricing observation also has its own date and basis. Identifying the security correctly is one step in identifying the observation.

The grocer faces the same pattern on a smaller scale. Two jars can be instances of one product. They may be from different lots. A product photograph can be shared between the lots. A finding about contamination in one lot requires a different reach. Write down the intended substitutions. They will show which criterion of identity the operation needs.

## 13.2 Four sources of vocabulary

The [Financial Industry Business Ontology](https://spec.edmcouncil.org/fibo/), or FIBO, provides terms and relationships for describing financial business. Begin with a question such as “which entity issued this instrument?” and examine the relevant definitions and restrictions. A name match to a local column headed *issuer* is a lead. The column might contain an abbreviated manager name used for display.

The [Common Core Ontologies](https://github.com/CommonCoreOntology/CommonCoreOntologies), or CCO, offer a suite of mid-level ontologies aligned with BFO. They can help a project discuss agents, artefacts, information and events across domains. Ask what kind of thing the local entity is before reaching for the most specialised class. An enduring organisation and its participation in an issuance have different temporal profiles.

[PROV-O](https://www.w3.org/TR/prov-o/) gives us a way to express provenance using entities, activities and agents. It is valuable when we want to know how a row got into a table. It can coexist with domain claims about a security. The organisation that published a factsheet need not be the issuer of the instrument described.

[SKOS](https://www.w3.org/TR/skos-reference/) is useful for controlled concept schemes. A distributor’s retail category can be close to, broader than or narrower than another catalogue’s concept. Mapping concepts across schemes is different work from asserting that two names designate the same particular bottle or instrument.

### A small alignment sheet

| Local expression | Candidate referent | Question before mapping |
| --- | --- | --- |
| Fund | Vehicle, portfolio or share class | Which changes preserve its identity? |
| Provider | Publisher, manager or data vendor | Provider of which service? |
| Currency | Denomination or quote currency | Currency of which amount? |
| Updated | Source revision or retrieval time | Whose clock and which event? |
| Code | Identifier assignment | By which registry and during which period? |

The third column is often the most expensive part of integration. Losing it reduces a careful decision to an unexplained pair of labels. Record the version of the imported vocabulary and the evidence for each nontrivial mapping. An external term can change its definition while retaining a familiar local name.

## 13.3 Provenance without circular confirmation

Represent the returned page and the extracted row separately. The following fragment describes the activity that generated the row. The example namespace is deliberately local. No invented class is attributed to FIBO.

```turtle
@prefix d: <https://example.org/data/> .
@prefix prov: <http://www.w3.org/ns/prov#> .

d:page19 a prov:Entity .
d:parser a prov:SoftwareAgent .
d:read19 a prov:Activity ;
    prov:used d:page19 ;
    prov:wasAssociatedWith d:parser .
d:row19 a prov:Entity ;
    prov:wasGeneratedBy d:read19 ;
    prov:wasDerivedFrom d:page19 .
```

What can we conclude about the subject of the page? Very little. We know what the parser used. Add a separate assertion documenting the requested identifier and another for the identifier, if any, actually observed in the page. Let a matching decision cite the two and record the result.

Suppose service B licenses its price table from service A. Two independent downloads can establish that the services display the same figure. They give us only one origin for the price if both derive it from the same table. Count independent observations at the grain of the claim. A service might share prices but maintain its own classification of instruments.

## 13.4 From similarity to substitution

Run two records past a reviewer. They share a manager, the first six words of their names, a launch date and a factsheet. One distributes income and one accumulates it. Each has a distinct identifier under the appointed scheme.

A model might give them an extremely high match score. The same evidence is persuasive for membership in one family and damaging to a proposal to merge the share classes. Matching needs an explicit target relation. *Likely related* is a poor substitute for *same instrument*.

To see the danger of a single strict identity assertion, suppose we assert `owl:sameAs` between A and B. We then record a fee observation for A and identify it as belonging to A. Under the [OWL 2 identity semantics](https://www.w3.org/TR/owl2-direct-semantics/) a property assertion about that individual is also about B. There is no instruction to limit substitution to the fields that inspired the match. A separate relation such as *shares manager with* states the relation for which there is evidence.

An organisation may also decide to treat two accounts as a single customer for a volume discount from a certain date. That decision can be entirely authoritative within its purpose. The original accounts still have distinct transaction histories. Record who decided, the effective interval and the operation for which aggregation is permitted.

## 13.5 Repairing the forty-eight

Begin at the point of acquisition. Preserve the response, where appropriate, together with what was requested and what was returned. A missing identifier yields *unresolved*. A positive conflict yields *mismatch*. An independently justified resolution may subsequently link a page even when the page omits the identifier. Describe the alternative evidence.

For the eleven folders containing the same page, one new determination of that page’s subject can inform all eleven reviews. It has yet to supply eleven replacement pages. Track the work in two dimensions. We have excluded an erroneous source for each instrument. We may still lack any reliable observation for the instrument.

Follow derivations forwards into the ranking. The displayed rank of a correct entry can change when an incorrect neighbour is removed. Recompute the affected comparison population, including the instruments with correctly identified observations. If recipients relied on an earlier edition, retain the edition and decide how a correction reaches them. This is Chapter 5’s holder problem with a calculated document.

## 13.6 A practical examination

**1 · The copied code.** A scraper fills the response identifier with the request identifier whenever a page omits it. Identify the first invalid inference and devise a test case that reveals it.

**2 · One parent.** Two shops are owned by one company. Their sales may be aggregated for a purchasing rebate. Their return addresses differ. Model the relation without a global identity assertion.

**3 · The undated mapping.** A vendor reassigns its internal code after a merger. Transactions before the merger now resolve to the successor. Describe the minimum history needed to repair a ten-year chart.

### Worked answers

**1.** The system promotes the subject sought into an observation about the subject found. Supply a page without a code but with independently identifiable content about a different instrument. The observed identifier must remain absent. Preserve the requested one in its proper role.

**2.** Keep the two shop identities, their dated ownership links and the applicable aggregation agreement. A return is routed by the shop that accepted the sale. A rebate calculation can use the common group and the eligibility period. Check how a mid-year acquisition affects earlier purchases.

**3.** Recover the naming authority, each assignment interval, the predecessor and successor identities, the event dates of the transactions and any explicit continuation rule for the chart. If some historical assignments are irrecoverable, expose the interval of uncertainty. A smooth line drawn across the merger can silently splice unlike observations.

The coming chapters give software a larger role in interpreting such material. The first safeguard is already familiar. Keep a proposed link distinguishable from an adopted one.
