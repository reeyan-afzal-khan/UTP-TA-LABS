#import "/.shared/typst/utp.typ": *
#unit("labs", "03-production-planning-odoo")

#labsection(3, label: <sec:lab03>)[Production Planning and Manufacturing in Odoo]

#labproject[Turn a production plan into products, a BOM, and a completed Manufacturing Order][
  #strong[Read.] Tutorial 3 · #link(<ch:production-planning>)[Production planning] \
  #strong[Tools.] Odoo Products, Purchase, Inventory, and Manufacturing

  Create production records and verify the stock changes from manufacturing Road Bikes.

  #include "visuals/03-flow.typ"

  Complete the production approach, forecast, and S&OP plan in Tutorial 3. Use Odoo to put the plan into operation.

  #labstep[Part A · Choose the production approach]

  For your Tutorial 3 business venture, justify make-to-stock, make-to-order, or a more customised approach. For West End Bicycles, use the supplied guide’s make-to-stock story: build finished bikes before the customer delivery.

  #include "visuals/03-trace.typ"

  Check the product and units before confirming the manufacturing order. Reservations describe planned availability; they are not the same as consumption. Record any shortage and receipt before marking the production task complete.

  #include "visuals/03-worked-case.typ"

  #labstep[Part B · Create finished products]

  Create Road Bike and, if required by the class, the additional sample finished products. For Road Bike:

  - Product Type = Goods;
  - Track Inventory = enabled;
  - Can be Sold = enabled;
  - Sales Price = RM 1,000.

  #labstep[Part C · Create raw materials]

  Create Aluminium Frame, Rubber Tires, Brake Set, Gear Set, and Bicycle Chain as Goods with Track Inventory enabled and Can be Purchased enabled. Use the guide costs as reference values.

  #labnext[the finished bike and its tracked raw materials are all recorded as Goods.]

  #labstep[Part D · Build the Road Bike BOM]

  Use #pathmenu[Manufacturing →Products →Bills of Materials]. Create a BOM for 1 Road Bike with:

  - 1 Aluminium Frame;
  - 2 Rubber Tires;
  - 1 Brake Set;
  - 1 Gear Set;
  - 1 Bicycle Chain.

  Before manufacturing, verify that components have actually been received into stock. The SCM lab explains purchasing in depth; for this lab, use stock created through the supplied purchase/receipt steps or the instructor’s prepared database.

  #labnext[the Road Bike BOM lists every component and quantity, and the components are in stock.]

  #labstep[Part E · Manufacture 5 Road Bikes]

  Create a Manufacturing Order for quantity 5, assign the Production Planner as Responsible, confirm the order, check component availability, and complete production using the Odoo 19 flow described in the supplied guide. Mark the MO Done.

  #labnext[the Manufacturing Order for five Road Bikes is `Done`.]

  #labstep[Part F · Verify the inventory transformation]

  Before completion, record component on-hand quantities. After completion, verify:

  - frame stock decreased by 5;
  - tyre stock decreased by 10;
  - each other component decreased by 5;
  - Road Bike stock increased by 5.

  This is the ERP evidence that the manufacturing event changed the shared inventory data.

  Reconcile the actual stock moves: five frames, ten tyres and five of each other component consumed, with five finished bikes added.

  #labstep[Part G · Complete the Tutorial 3 planning work]

  Prepare the sales forecast and S&OP table required by the tutorial, including the selected product mix and the 90--95% utilisation requirement specified in that tutorial. Keep the planning units consistent.
]

#include "visuals/03-production-planning-odoo-chapter.typ"

#include "walkthroughs/03-records.typ"

#labstep[Explain and extend]

Reconcile one order from BOM demand to stock moves. Introduce a component shortage in a separate exercise record and explain the resulting availability state and corrective receipt.
