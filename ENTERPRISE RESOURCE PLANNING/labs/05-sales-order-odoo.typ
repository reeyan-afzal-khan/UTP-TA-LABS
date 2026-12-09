#import "/.shared/typst/utp.typ": *
#unit("labs", "05-sales-order-odoo")

#labsection(5, label: <sec:lab05>)[Sales Order Process: Order-to-Cash in Odoo]

#labproject[Complete the Road Bike order from quotation to payment][
  #strong[Read.] Tutorial 5 · #link(<ch:sales-order>)[Sales orders] · #link(<ch:accounting>)[Accounting] \
  #strong[Tools.] Odoo CRM, Sales, Inventory, and Invoicing

  Trace one order to payment and compare it with Fitter Snacker’s original process.

  #include "visuals/05-flow.typ"

  #labstep[Part A · Confirm the quotation]

  Open the quotation for Seri Iskandar Cycling Club with 5 Road Bikes at RM 1,000 each. Confirm it. The status becomes Sales Order and linked fulfilment/billing actions become available.

  #include "visuals/05-trace.typ"

  A posted invoice can exist before payment is settled. Use the state shown by the classroom database and explain In Payment versus Paid where applicable. Compare the quantities delivered and invoiced instead of assuming they must always match automatically.

  #include "visuals/05-worked-case.typ"

  #labnext[the confirmed quotation shows `Sales Order`.]

  #labstep[Part B · Deliver the bikes]

  Open the Delivery smart button from the Sales Order. Check availability, confirm that 5 Road Bikes are reserved, and Validate the delivery. The delivery status becomes Done and Road Bike on-hand stock should fall by 5.

  If Odoo cannot reserve the bikes, diagnose the upstream process: the Manufacturing Order may not be Done or finished stock may be insufficient.

  #labnext[the delivery shows `Done` and stock has fallen by five Road Bikes.]

  #labstep[Part C · Create and post the invoice]

  Return to the Sales Order and choose Create Invoice. Create the regular invoice, review the Road Bike line, and post/confirm the invoice so it moves from Draft to Posted.

  Observe that customer, product, quantity, and price were carried forward from Sales.

  #labnext[the invoice is `Posted` and its customer, product, quantity and price match the Sales Order.]

  #labstep[Part D · Register payment]

  From the posted invoice, choose Register Payment. Use Bank or Cash, Manual method, full amount, and the current date. Create the payment. The invoice should become Paid or In Payment depending on configuration.

  With Malaysia as the country, Odoo applies its default 10% sales tax to the Road Bike line, so the full amount is RM 5,500: the RM 5,000 order plus RM 500 tax. Revenue is still RM 5,000, because the tax is collected for the government.

  Record the invoice’s `Paid` or `In Payment` status. If tax differs from RM 500, explain the tax setting with the corresponding untaxed amount and total.

  #labstep[Part E · Compare old process versus ERP process]

  Use Tutorial 5 Question 1 to compare the salesperson experience:

  #utptable[
    #tabularx(
      columns: (27%, 1fr, 1fr),
      styles: (navy-bold,),
      header: ([Issue], [Old Fitter Snacker process], [Integrated Odoo process]),
      [Price and terms], [Handwritten/faxed quotation, possible arithmetic or discount errors], [Product/order lines preserve the commercial terms in the linked document flow],
      [Availability], [Warehouse estimate based on incomplete visibility], [Delivery reservation uses current stock state],
      [Fulfilment status], [Sales may need to call warehouse], [Sales Order links directly to Delivery status],
      [Invoice data], [Periodic transfer / re-entry to accounting], [Invoice created from the Sales Order],
      [Payment status], [Delayed visibility], [Payment status shown on linked invoice],
    )
  ]

  #labstep[Part F · Answer Tutorial 5 Questions 3 and 5]

  For the company-wide Delicious Foods analysis, describe the data consolidation and governance problems created by divisional systems. For the CIO memo activity, focus on the information-flow problem and explain how integrated order, fulfilment, invoice, and payment records change management visibility.
]

#include "walkthroughs/05-records.typ"

#labstep[Explain and extend]

Trace order, delivery, invoice and payment references for one sale. Reconcile quantities and amounts, and explain any difference between delivery status and invoice payment status.
