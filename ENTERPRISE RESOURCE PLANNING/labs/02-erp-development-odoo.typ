#import "/.shared/typst/utp.typ": *
#unit("labs", "02-erp-development-odoo")

#labsection(2, label: <sec:lab02>)[ERP Benefits, Challenges, and Modular Integration]

#labproject[Teach one ERP benefit and one ERP challenge using the system you just built][
  #strong[Read.] Tutorial 2 · #link(<ch:erp-development>)[ERP development] \
  #strong[Tools.] Odoo 19 Community app structure

  Use linked Odoo records to explain one integration benefit and one implementation challenge.

  #include "visuals/02-flow.typ"

  Each team uses at least one linked pair of records or setup choice to support its explanation.

  #labstep[Part A · Team Benefit]

  Choose one ERP benefit such as shared data, faster process flow, management visibility, reduced duplicate entry, better inventory accuracy, or integrated reporting. Explain:

  + the old fragmented problem;
  + the ERP mechanism that changes it;
  + the Odoo record or connection that demonstrates the mechanism;
  + one metric that could show the benefit.

  Example structure: “A Sales Order creates a linked Delivery and can create an Invoice. This reduces repeated entry of product, quantity, customer, and price. Measure the percentage of invoices requiring manual correction.”

  #include "visuals/02-trace.typ"

  Use those concrete records to explain integration. If a benefit is proposed rather than measured, name the metric and baseline needed to test it. Sharing a customer name alone does not prove the records are actually linked.

  #include "visuals/02-worked-case.typ"

  Support the benefit with the earlier problem, an ERP mechanism, an Odoo record and one metric.

  #labstep[Part B · Team Challenge]

  Choose one challenge such as data migration, training, change resistance, scope creep, poor process design, weak sponsorship, role/permission design, or excessive customisation. Explain:

  + why it is difficult;
  + which users/processes are affected;
  + what could happen if it is ignored;
  + how the implementation team should reduce the risk.

  Identify who is affected by the challenge, what happens if it is ignored and how to reduce that risk.

  #labstep[Part C · Inspect modularity in Odoo]

  Open the app grid and identify which app owns each of these records: customer, opportunity, quotation, purchase order, receipt, BOM, manufacturing order, delivery, invoice, employee. Then draw arrows showing which records create or feed the next record.

  #note[
    The point is to see modularity without silos. The records live in different apps because the workflows differ, but they remain connected through shared master data and document relationships.
  ]

  #labnext[your map assigns all ten records to their owning apps and shows the links between them.]

  #labstep[Part D · Teach the other subgroup]

  Follow Tutorial 2: explain your selected topic, listen to the other subgroup, take notes, and write the required paragraph demonstrating what you learned.
]

#include "visuals/02-erp-development-odoo-chapter.typ"

#include "walkthroughs/02-records.typ"

Write the paragraph about the other subgroup’s topic in your own words.

#labstep[Explain and extend]

Choose one process delay and define a baseline measure, data source and proposed improvement. State what observation would support or contradict the claimed ERP benefit.
