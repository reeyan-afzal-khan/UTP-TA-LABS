#import "/.shared/typst/utp.typ": *

#roadmap(
  [Enterprise Resource Planning],
  [Trace a business event across departments, then run it in Odoo 19 Community.],
  (
    [ERP foundations],
    [Functional areas · Shared master data · ERP modules and integration],
    [Explain how one shared order record connects departments.],
    [#link(<ch:business-processes>)[Business processes] \
     #link(<ch:erp-development>)[ERP architecture]],
  ),
  (
    [Customer, sales, and revenue],
    [CRM pipeline · Quotations · Fulfilment and invoicing],
    [Trace an opportunity from its first contact to customer payment.],
    [#link(<ch:sales-order>)[Sales orders] \
     #link(<ch:crm>)[CRM]],
  ),
  (
    [Planning, production, and supply],
    [Forecasting and S&OP · Capacity · Bills of materials · MRP],
    [Turn a demand forecast into a feasible plan for production and materials.],
    [#link(<ch:production-planning>)[Production planning] \
     #link(<ch:forecasting-sop>)[Forecasting and S&OP] \
     #link(<ch:scm>)[Supply chain and MRP]],
  ),
  (
    [Finance, people, and process design],
    [Accounting integration · Recruitment · Process modelling],
    [Trace a transaction into accounting and map the owners of a recruitment workflow.],
    [#link(<ch:accounting>)[Accounting] \
     #link(<ch:hr>)[Human resources] \
     #link(<ch:process-modeling>)[Process modelling]],
  ),
  (
    [Integrated Odoo practicals],
    [Company setup · Manufacturing and sales · Procurement and HR],
    [Build the West End Bicycles company and trace its records across Odoo apps.],
    [#link(<sec:lab01>)[Labs 1–2 · ERP setup] \
     #link(<sec:lab03>)[Labs 3–5 · Operations] \
     #link(<sec:lab06>)[Labs 6–8 · Planning & HR]],
  ),
  (
    [West End Bicycles],
    [Procure-to-pay · Manufacturing · Order-to-cash · Reporting],
    [Connect purchases and production to delivery, payment, and reporting.],
    [#link(<fig:capstone-two-cycles>)[End-to-end Odoo case]],
  ),
  final-label: [Capstone],
  resources: [#link(<ch:toolkit>)[Odoo setup] · #link(<fig:cross-functional-order>)[Shared order diagram] · #link(<fig:two-cycles>)[Buying and selling cycles]],
)
