# What a schema can promise

The depot accepts only positive counts of cartons in a handover message. The office receives a document with every required field filled, an identifiable order and a count of forty. The checker accepts it. The grocer rings to say there were thirty-eight.

At the meeting an engineer proposes to tighten the schema. Before changing anything, write down a sentence that distinguishes a true statement of forty from a false statement of forty using only the characters in the message. There is no such sentence. A schema can do valuable work here once we identify the kind of error it can detect.

## 12.1 The boundary of a promise

Separate three jobs. A sending application must be able to construct a message in a shared vocabulary. A receiving application must be able to test the submitted graph against the requirements of a particular operation. A decision maker must determine whether the handover deserves credit against the order.

[LinkML](https://linkml.io/linkml/) provides a language for describing classes and their slots, the named properties available on those classes. A schema can be used to generate representations for several environments. [SHACL](https://www.w3.org/TR/shacl/) supplies a way to express constraints on nodes of an RDF data graph and produce validation results. Chapter 8 supplied the additional evidential work.

There can be overlap. Both an exchange schema and a receiving shape might require an integer. The overlap becomes dangerous when someone assumes that because the two agree on one case they express the same obligations. Try an otherwise sound message whose order is known to the sender but absent from the recipient’s current registry.

## 12.2 Reading a shape from the outside in

Open Appendix D beside this page. The data graph holds two deliveries and three reports. The shapes graph identifies nodes for validation and states what is required of them. A selected node is called a **focus node**. Failure to select the intended nodes is often more consequential than writing the wrong range.

```turtle
d:HandoverShape a sh:NodeShape ;
    sh:targetClass d:Handover ;
    sh:targetSubjectsOf d:forOrder ;
    sh:class d:Handover .
```

With the prefixes of Appendix D, this selects members of the handover class and subjects that use the dedicated order link. The target declarations contribute candidates by union. The class constraint then checks each selected subject. Remove a handover’s type while leaving the link. It will still be selected and can fail the class test.

Remove the link and the type together. The rest of the node may become invisible to this shape. If the business promises to examine every message received, another record has to establish the population. A queue manifest, an expected sequence or a wrapper identifying every submitted item can supply the starting point.

### One quantity on each event

```turtle
sh:property [
    sh:path d:count ;
    sh:minCount 1 ; sh:maxCount 1 ;
    sh:datatype xsd:integer ; sh:minInclusive 1
] .
```

Read this fragment as the property part of a larger shape. At least one value must be reachable along the count property. At most one distinct value node is allowed. The value must be an integer and at least one. The checks answer different mistakes. A form can omit the number, supply two conflicting numbers, give the characters “38” as a string or report a negative count.

An RDF graph is a set of triples. Repeating the identical triple twice on the wire can leave a single triple in the parsed graph. A maximum count of one cannot establish that the sender transmitted the message only once. To find retries inspect the envelope or transaction history.

## 12.3 What exactly is closed?

A property constraint checks the specified path. Other properties are normally allowed. A closed shape can restrict additional predicates, with explicit exceptions such as an ignored type predicate. This is useful for a narrow exchange in which a misspelt field must be detected. It can be inconvenient for a graph enriched with provenance and harmless additional descriptions.

There is a second meaning of closure in ordinary speech. The admissions clerk may say the graph is complete. Closing a shape against extra predicates cannot establish that all deliveries arrived, that the roster of orders is complete or that nobody withheld a report. Those are statements about the relation between the graph and its sources.

A sensible practice separates a tightly specified input envelope from the richer graph into which accepted records are integrated. Validate each at the appropriate stage. If you apply an input-only closed shape to an enriched graph, newly added evidence may itself trigger a rejection.

## 12.4 Reading a validation report

Imagine a report with a focus node of *second*, a result path of *count*, a minimum-inclusive constraint violation and the value 0. What is the next useful question? Find out whether someone tried to record a failed delivery in the handover channel.

A driver who took nothing off the truck may have sent an accurate report. Requiring him to enter 1 to get past the form would convert good information into false data. Give attempts a route of their own, with the evidence needed to describe an attempted handover. The rule for a positive credited handover can then remain intact.

| Mutation of the example | Shape result | Further interpretation |
| --- | --- | --- |
| Count 0 | Fails | Could describe an attempt |
| Add 40 beside 38 | Fails | Two values on one event |
| Replace 38 by 40 | Passes | A false quantity is possible |
| Replace Carton by Tray | Fails | Route to the proper unit channel |
| Omit all events | Passes | No focus nodes remain |

The office can admit a report to an evidence archive while declining to post a stock increase. A single rejected flag attached to both operations may destroy the very record needed to find out why a delivery failed.

## 12.5 A schema and its compiled forms

In Appendix D the LinkML definition of the count slot is small enough to read out loud.

```yaml
count:
  slot_uri: d:count
  required: true
  range: integer
  minimum_value: 1
```

The slot URI ties a local field name to a graph property. The surrounding class supplies the subject. An identifier for the order must travel as a reference. The receiving graph adds a further test. Does the thing referenced qualify as an order in the registry in use?

To investigate a generator, take a single accepted message and make one change at a time. Record the generated representation and the behaviour of its actual consumer. A JSON tool might coerce a string to an integer. Another might reject it. An RDF converter might produce a plain string where the graph expects an IRI. The correct test is to read the destination artefact and compare the meaning of the result.

Keep a small table of decisions with the exchange. For this example the sender checks the presence and shape of an order reference. The recipient resolves it and enforces the local restriction to cartons. A hand-written SHACL rule can express these extra conditions alongside generated constraints. A later change of the sending vocabulary should preserve or explicitly revise that division of labour. See the [LinkML data validation guide](https://linkml.io/linkml/data/validating-data.html).

### Comparing two validators on one delivery

A sender claims that its message validator guarantees everything the recipient checks. Pick the first message in Appendix D. Keep the number and the order reference. Substitute the valid IRI for a tray in the unit field. What should happen?

At the sending boundary the field has a value in the expected form. The LinkML message schema in this exercise allows a unit reference. It has no closed list of carton units. At the receiving boundary the local channel requires exactly the carton IRI. A tray therefore fails the receiving shape. Both decisions are correct. Their difference identifies the piece of business meaning that the receiving channel owns.

Try a second variation. Restore the carton unit and give the message an order identifier that is absent from the available registry. The reference remains well formed. The receiving graph lacks a basis for the order-class test. If the registry already has the order under a different identifier, a repair to the mapping may be needed. If the registry is simply behind, a later read may suffice.

For a third variation, remove the count while preserving the rest. Both validators ought to complain under the stated schema and shape. The three experiments can be summarised without requiring identical error messages.

| Changed input | Sender checks form | Receiving graph checks use |
| --- | --- | --- |
| Tray IRI | Can pass | Fails fixed unit |
| Unresolved order IRI | Can pass | Fails order membership |
| Missing count | Fails required slot | Fails minimum count |

One can now make a precise commissioning decision. If the company wants to reject trays before transmission, it can supply a specialised outbound profile for this route. Narrowing the shared message type to cartons everywhere would remove its usefulness to a second warehouse that legitimately works in trays.

### A vocabulary change on Tuesday

A later edition renames the message key `for_order` to `order_reference` while preserving the RDF property. A graph comparison may show no differences at all. A sender that still serialises the old key can nevertheless fail to communicate with a new parser. Maintain separate examples of the actual message and the graph after conversion. Run the old message through the new reader and state explicitly whether accepting the old form is still part of the exchange agreement.

## 12.6 A laboratory in three failures

**1 · Misspelling.** Replace `d:count` with `d:coutn` on the first event. A colleague says that open shapes tolerate unknown properties. Does this event pass? Repeat while keeping the correctly spelt property as well.

**2 · Empty success.** An entire batch contains valid order descriptions and no handovers. The validation report says the data conforms. Draw the additional record needed to show that a handover message was expected.

**3 · The ten-minute lag.** A sound message names a new order. The order registry is ten minutes behind. What can the recipient responsibly report? Which test should it repeat?

### Laboratory notes

**1.** The required count path is empty in the first run. The misspelling itself can be tolerated while the missing value fails. In the second run the real count is present and the extra predicate may pass. For a controlled submission vocabulary, a separate unexpected-field check can be useful.

**2.** Link a batch identifier to its expected message identifiers and record the source and cut-off of that expectation. Compare the expected set with the observed set before reporting coverage. If no handover was due, an empty batch could be exactly right.

**3.** The receiving graph lacks evidence that the named node is an order. That explains the current class failure. Preserve the message, identify the registry position and repeat reference resolution when the relevant edition is available. Declaring a fictitious order would go beyond the evidence.

The schema can now preserve the spelling and form of our references. The next problem is harder. Two institutions can both use an impeccable identifier and mean different things by it.
