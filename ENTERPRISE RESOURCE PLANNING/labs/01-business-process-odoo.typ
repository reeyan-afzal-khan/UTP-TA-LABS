#import "/.shared/typst/utp.typ": *
#unit("labs", "01-business-process-odoo")

#labsection(1, label: <sec:lab01>)[Business Process and Odoo Environment Setup]

#labproject[West End Bicycles: map the organisation, then build the ERP foundation][
  #strong[Read.] Tutorial 1 · #link(<ch:business-processes>)[Business processes] · #link(<ch:erp-development>)[ERP development] \
  #strong[Tools.] Odoo 19 Community Edition

  Build the West End Bicycles company, departments, employees, apps, and user accounts.

  #include "visuals/01-flow.typ"

  #labstep[Part A · Odoo 19 orientation]

  Use the navigation conventions from the supplied guide:

  - main app grid at the top-left;
  - app-specific menu bar across the top;
  - breadcrumb trail for moving back through linked records;
  - smart buttons for jumping to related documents;
  - new records through #strong[New]; existing records are directly editable;
  - cloud/save indicator for unsaved changes, with auto-save when navigating away.

  #warning[
    Older Odoo tutorials may refer to a separate Edit button or the old “Storable Product” type. The supplied Odoo 19 guide states that physical stock items use #strong[Product Type = Goods] plus #strong[Track Inventory].
  ]

  #include "visuals/01-trace.typ"

  Employee identity, reporting structure and login permission are distinct records or settings. Reuse the provided account instead of creating a duplicate person. Capture the fields that prove the relationship, not only a menu screenshot.

  #include "visuals/01-worked-case.typ"

  #labstep[Part B · Create or access the database]

  #labsetup[
    - *Course launcher:* Sign in to `west_end_bicycles_labs`, prepared with Malaysia as the country.
    - *Classroom deployment:* Use the assigned database.
    - *Manual installation:* Create the database with the name and country your instructor specifies.
  ]

  #labnext[you are signed in to your assigned Odoo 19 Community database.]

  #labstep[Part C · Install the course apps]

  Install or confirm these eight apps:

  #utptable[
    #tabularx(
      columns: (22%, 1fr),
      styles: (navy-bold,),
      header: ([App], [Role in the course]),
      [Contacts], [Shared customer and vendor records.],
      [CRM], [Opportunities and pipeline.],
      [Employees], [Departments, people, managers, and organisation structure.],
      [Inventory], [Receipts, deliveries, and on-hand stock.],
      [Invoicing], [Customer invoices and payments in the Community workflow.],
      [Manufacturing], [BOMs and Manufacturing Orders.],
      [Purchase], [RFQs, Purchase Orders, and vendor receipts.],
      [Sales], [Quotations and Sales Orders.],
    )
  ]

  Capture the eight installed apps before you configure the company.

  #labstep[Part D · Create the company and organisation]

  Set the company to #strong[West End Bicycles], Ipoh, Perak, Malaysia. Then create four departments:

  - Sales and Marketing;
  - Accounting and Finance;
  - Supply Chain;
  - Human Resources.

  Add the sample employees from the supplied guide and set department heads. At minimum, ensure Sales Manager, Purchasing Officer, Production Planner, Accountant/Finance role, and HR Officer are present.

  Capture the completed company profile, the departments with their managers and one organisation-chart view.

  #labstep[Part E · Create operational users]

  The guide distinguishes HR employee records from login users. Create and link user accounts for the operational roles needed later so they can appear in fields such as Salesperson, Buyer, and Responsible.

  Capture the user list.

  #labnext[the required operational logins are linked to employees and appear in the role fields.]

  #labstep[Part F · Answer the Tutorial 1 concept questions]

  Using West End Bicycles, prepare:

  + at least three business functions for each of the four functional areas;
  + a reasoned choice about whether the customer-order Sales team should include only Sales/Marketing staff or cross-functional members;
  + a description of information flowing between Marketing/Sales and Accounting/Finance;
  + a business-process diagram for ordering 1,000 bicycles from a supplier.

  #exercises[
    For Question 3, do not write only “Sales sends order data to Finance.” Include the reverse flow too: customer credit/payment status and invoice/payment information must return to Sales so the customer can receive an accurate answer.
  ]

]

#include "walkthroughs/01-records.typ"

#labstep[Explain and extend]

Trace one employee to department and user account. Demonstrate the intended user’s access using the permitted classroom account and record which business task the assigned role supports.
