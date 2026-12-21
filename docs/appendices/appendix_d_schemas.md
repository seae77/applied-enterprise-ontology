# A laboratory dataset and two schemas

Use the following three artefacts separately. The first is the data graph for Chapters 10 and 12. The second is the shapes graph for a channel that admits only carton handovers. The third defines the exchange format of a single message. The prefixes are local to each listing. All IRIs under the example domain and the date of the delivery are illustrative.

## D.1 Data graph in Turtle

Save this listing as `dock.ttl`. The graph asserts one order, two distinct event names and three reports. It assumes the quantities have been assessed. The counts alone cannot establish that the accepted units were disjoint.

```turtle
@prefix d: <https://example.org/dock/> .
@prefix xsd: <http://www.w3.org/2001/XMLSchema#> .

d:order73 a d:Order ;
    d:required 40 ; d:unit d:Carton .

d:first a d:Handover ;
    d:forOrder d:order73 ;
    d:count 38 ; d:unit d:Carton ;
    d:at "2026-05-12T14:05:00+02:00"^^xsd:dateTime .

d:second a d:Handover ;
    d:forOrder d:order73 ;
    d:count 2 ; d:unit d:Carton ;
    d:at "2026-05-12T14:42:00+02:00"^^xsd:dateTime .

d:dockSlip d:reports d:first .
d:officeCopy d:reports d:first .
d:returnSlip d:reports d:second .
```

The query in Section 10.4 returns order 73 with a total of 40. The superficially similar join through all three reports returns rows carrying 38, 38 and 2. Reproduce the difference before modifying the data.

## D.2 Shapes graph in Turtle

Save this as `shape.ttl`. A subject using the dedicated order link is in scope even if a sender omits its handover type. Use this policy only where the predicate is reserved for handovers.

```turtle
@prefix d: <https://example.org/dock/> .
@prefix sh: <http://www.w3.org/ns/shacl#> .
@prefix xsd: <http://www.w3.org/2001/XMLSchema#> .

d:HandoverShape a sh:NodeShape ;
    sh:targetClass d:Handover ;
    sh:targetSubjectsOf d:forOrder ;
    sh:class d:Handover ;
    sh:nodeKind sh:IRI ;
    sh:property [
        sh:path d:count ;
        sh:minCount 1 ; sh:maxCount 1 ;
        sh:datatype xsd:integer ; sh:minInclusive 1
    ] ;
    sh:property [
        sh:path d:unit ;
        sh:minCount 1 ; sh:maxCount 1 ;
        sh:hasValue d:Carton
    ] ;
    sh:property [
        sh:path d:forOrder ;
        sh:minCount 1 ; sh:maxCount 1 ;
        sh:nodeKind sh:IRI ; sh:class d:Order
    ] ;
    sh:property [
        sh:path d:at ;
        sh:minCount 1 ; sh:maxCount 1 ;
        sh:datatype xsd:dateTime
    ] .
```

With the two listings in a working directory and [pySHACL](https://github.com/RDFLib/pySHACL) installed, a compact invocation is

```sh
pyshacl -s shape.ttl -i none dock.ttl
```

The supplied graph conforms. Repeat from the original graph each time. Replace the first count with 0. Replace the second unit with `d:Tray`. Remove the order type while retaining its properties. In each case expect nonconformance. Next remove both handovers and their reports. An order alone passes this particular shape because there are no focus nodes. The shape has never promised that an order will be filled.

## D.3 A LinkML message

The message is intentionally smaller than the receiving graph. One sender can name the order without republishing the order register. Save this schema as `dock.yaml`.

```yaml
id: https://example.org/dock/schema
name: dock
prefixes:
  d: https://example.org/dock/
  linkml: https://w3id.org/linkml/
default_prefix: d
imports:
  - linkml:types

classes:
  Handover:
    class_uri: d:Handover
    tree_root: true
    attributes:
      id:
        identifier: true
        range: uriorcurie
      for_order:
        slot_uri: d:forOrder
        required: true
        range: uriorcurie
      count:
        slot_uri: d:count
        required: true
        range: integer
        minimum_value: 1
      unit:
        slot_uri: d:unit
        required: true
        range: uriorcurie
      at:
        slot_uri: d:at
        required: true
        range: datetime
```

The following instance, `first.yaml`, is for the first handover. Quoting the time keeps a YAML reader from reinterpreting it before validation.

```yaml
id: https://example.org/dock/first
for_order: https://example.org/dock/order73
count: 38
unit: https://example.org/dock/Carton
at: "2026-05-12T14:05:00+02:00"
```

Map `id` to the subject, map the other keys using their slot IRIs and emit a handover type. In this exchange the order reference and unit become IRI objects. Preserve integer and date-time datatypes. A literal whose characters look like an IRI is still a literal. Join the order registry at the agreed edition before running the shape.

## D.4 What to compare after a round trip

For the first message there should be one event named *first*, one link to order 73, one link to the carton unit and the quantity 38. The timestamp denotes 12:05 UTC on the date shown. A converter may serialise it in UTC. If the original offset is itself evidence, retain the original message too.

A conversion may preserve every field yet change the subject’s identity. In particular, generating a fresh blank node on every import could double a count on retry. Import the same message twice and ask how many handovers are named. Then send the same quantity under a genuinely new event identity and ask the question again.

The [LinkML generator guide](https://linkml.io/linkml/generators/shacl.html) describes generation of SHACL from a schema. The shape above is hand-written for the receiving practice. Its order-class check and fixed carton unit are additional commitments. A generated shape deserves an independent comparison on the examples in Chapter 12.
