#import "/.shared/typst/utp.typ": *
#unit("labs", "04-crm-odoo")

#labsection(4, label: <sec:lab04>)[Customer Relationship Management in Odoo]

#labproject[Build a customer opportunity and convert relationship data into a quotation][
  #strong[Read.] Tutorial 4 · #link(<ch:crm>)[Customer relationship management] \
  #strong[Tools.] Odoo CRM + Sales

  Trace a customer opportunity into a linked quotation.

  #include "visuals/04-flow.typ"

  #labstep[Part A · Create the customer]

  Create #strong[Seri Iskandar Cycling Club] as a company contact with the location and contact details from the supplied guide.

  #include "visuals/04-trace.typ"

  Opportunity expected value, quotation amount and accounting revenue are different states. Use the document references to follow the conversion. If quantities change, explain which amount is recalculated and which opportunity field still needs review.

  #include "visuals/04-worked-case.typ"

  #labnext[Seri Iskandar Cycling Club exists as a company contact.]

  #labstep[Part B · Create the opportunity]

  Open #utpapp[CRM] and create:

  - Opportunity: Road Bike Order -- Seri Iskandar Cycling Club;
  - Customer: Seri Iskandar Cycling Club;
  - Expected Revenue: RM 5,000;
  - Salesperson: Sales Manager.

  Explain why RM 5,000 is an expected amount rather than confirmed sales revenue at this stage.

  #labnext[the opportunity links the club, the Sales Manager and RM 5,000 in expected revenue.]

  #labstep[Part C · Move the deal through the pipeline]

  Move the opportunity from New to Qualified and then to Proposition as appropriate. Add an internal note such as “Customer requested 5 Road Bikes.” After the sales order is later confirmed, mark the opportunity Won.

  Keep the internal note in the opportunity as you move it through the pipeline.

  #labstep[Part D · Create the quotation from the opportunity]

  Use the opportunity’s quotation action. Confirm the customer and salesperson, add 5 Road Bikes, and check RM 1,000 unit price. Save the quotation but do not rush past the CRM meaning: the customer, owner, expected revenue, and sales document are now linked.

  #labnext[the opportunity links to the quotation for five Road Bikes at RM 1,000 each.]

  #labstep[Part E · Use the experience in the Luna Electronics proposal]

  For each proposal section, connect the claim to a CRM mechanism you saw:

  - customer acquisition: leads/opportunities and pipeline;
  - retention: shared interaction history and follow-up;
  - service: a common customer record and visible prior interactions;
  - sales productivity: ownership, stages, expected revenue, and conversion to quotation;
  - management visibility: pipeline and reporting views.

  #warning[
    Do not present expected revenue as money already earned. Pipeline value is a forecast of potential business and depends on stage quality, probability assumptions, and user discipline.
  ]
]

#include "visuals/04-crm-odoo-chapter.typ"

#include "walkthroughs/04-records.typ"

#labstep[Explain and extend]

Follow one opportunity into its quotation. Change quantity and reconcile the quote’s untaxed amount, then explain whether and how the opportunity’s expected value was updated.
