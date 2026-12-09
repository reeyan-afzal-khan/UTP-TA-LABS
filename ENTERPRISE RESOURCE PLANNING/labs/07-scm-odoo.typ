#import "/.shared/typst/utp.typ": *
#unit("labs", "07-scm-odoo")

#labsection(7, label: <sec:lab07>)[Supply Chain Management: Procure, Receive, and Measure]

#labproject[Build the upstream supply chain for Road Bikes and connect it to SCM performance][
  #strong[Read.] Tutorial 7 · #link(<ch:scm>)[Supply chain and MRP] \
  #strong[Tools.] Odoo Purchase + Inventory + Manufacturing

  Trace suppliers, purchase orders, receipts, and stock to explain production readiness.

  #include "visuals/07-flow.typ"

  Use lead time, fill rate, and on-time performance to connect your Odoo evidence to the Tutorial 7 SCM case and CRM comparison.

  #labstep[Part A · Create vendors and vendor-product links]

  Create the supplied vendors and link them to raw materials on the product Purchase tab:

  - Ipoh Metal Supply $arrow.r$ Aluminium Frame;
  - RubberWheel Co. $arrow.r$ Rubber Tires;
  - BikeParts Supplier $arrow.r$ Brake Set, Gear Set, Bicycle Chain;
  - CarbonTech Components $arrow.r$ Carbon Fiber Frame if used in your extended catalogue.

  Set vendor prices from the guide and record a delivery lead time if the field is present.

  #include "visuals/07-trace.typ"

  Use the supplier mapping in the walkthrough rather than replacing all vendors with one contact. A receipt updates stock; a supplier bill records the financial obligation. Explain each mismatch before closing the procurement task.

  #include "visuals/07-worked-case.typ"

  #labnext[each vendor is linked to the products it supplies.]

  #labstep[Part B · Raise RFQs and confirm Purchase Orders]

  Use one RFQ per vendor. Assign the Purchasing Officer as Buyer. Use the guide’s example quantities or quantities approved by the tutor. Confirm each RFQ so the document becomes a Purchase Order and a Receipt smart button appears.

  #labnext[the Purchasing Officer is the Buyer and one RFQ per vendor has become a Purchase Order.]

  #labstep[Part C · Receive materials]

  Open the linked Receipt, check quantities, and Validate. Repeat for each supplier. Verify on-hand stock for one component before and after validation.

  Validate each receipt and record the before-and-after on-hand stock for one component.

  #labstep[Part D · Explain why receipt is not the same as order]

  Record one sentence for each:

  - what the Purchase Order proves;
  - what the Receipt proves;
  - which event makes components usable by Manufacturing;
  - which event should supplier on-time/fill-rate analysis compare against.

  #labstep[Part E · Build a supplier scorecard concept]

  For each supplier, define:

  - initial fill rate;
  - order lead time;
  - on-time performance;
  - one quality-related measure of your own.

  You do not need a large history in the demo database. The purpose is to define how repeated Odoo Purchase/Receipt transactions could generate the metric over time.

  #labstep[Part F · Complete Tutorial 7 research]

  Group 1: research a manufacturing company that successfully implemented SCM, whether ERP existed before SCM, the challenges, and how success was measured. \

  Group 2: compare CRM and SCM, including similarities, differences, interaction points, and technologies.

  Use the SCM metrics from Chapter 7 to strengthen the Group 1 analysis and the demand-to-fulfilment hand-off to strengthen the Group 2 comparison.
]

#include "visuals/07-scm-odoo-chapter.typ"

#include "walkthroughs/07-records.typ"

#labstep[Explain and extend]

Trace a partial receipt and its remaining quantity. Compare ordered, received and billed quantities and explain any difference without silently forcing them to agree.
