#import "/.shared/typst/utp.typ": *
#unit("labs", "08-hr-process-odoo")

#labsection(8, label: <sec:lab08>)[Human Resources and Recruitment Process Modelling]

#labproject[Use Odoo organisation data, then model the ABC recruitment process][
  #strong[Read.] Tutorial 8 · #link(<ch:hr>)[Human resources] · #link(<ch:process-modeling>)[Process modelling] \
  #strong[Tools.] Odoo Employees + process modelling

  Use Odoo organisation records to assign ownership and identify delays in recruitment.

  #include "visuals/08-flow.typ"

  Inspect roles in Odoo Employees and model recruitment in a process diagram. The class deployment’s recruitment features are optional extensions.

  #labstep[Part A · Verify the organisation structure]

  Open the four departments created in Lab 1. Check managers, employee headcount, and one organisation chart. Open the Sales Manager, Purchasing Officer, Production Planner, and Accountant records and confirm the linked user where applicable.

  #include "visuals/08-trace.typ"

  Put the output document or status on each handoff. A rejected application must not vanish from the diagram. Trace both outcomes with one candidate each and confirm who records the decision and who receives it.

  #include "visuals/08-worked-case.typ"

  #labnext[the department, manager and employee records match your Lab~1 organisation.]

  #labstep[Part B · Complete the “dream job” activity]

  Choose a role such as ERP Consultant, System Analyst, Database Administrator, or Business Development Manager. List:

  - information needed to judge suitability;
  - required technical skills;
  - required behavioural/communication skills;
  - evidence used to verify each requirement.

  #labstep[Part C · Diagnose the ABC recruitment process]

  Identify candidate-experience risks in the scenario. Consider delays in scheduling, repeated requests for information, inconsistent job criteria, lost feedback, weak status communication, and errors in offer details. For each risk, state what an effective information system would change.

  #labstep[Part D · Draw a basic flowchart]

  Start with “Department identifies need” and end with “Candidate accepts offer.” Include at least one decision such as “Candidate passes screening?” or “Candidate accepts offer?”

  #labnext[the draft runs from an identified need to an accepted offer and includes a decision.]

  #labstep[Part E · Draw a swimlane diagram]

  Use lanes for at least:

  - Hiring Manager / Marketing Department;
  - Human Resources;
  - Candidate;
  - Interview/assessment stakeholders.

  Mark hand-offs and identify at least three places where a shared workflow could reduce waiting.

  #warning[
    A swimlane is not just the same flowchart with decorative horizontal lines. Every activity must sit in the lane of the role responsible for performing it, and arrows crossing lanes should represent real hand-offs.
  ]

  Put each activity in its owner’s lane and mark at least three hand-offs where waiting could be reduced.

  #labstep[Part F · Connect people to ERP transactions]

  Using prior labs, identify where each operational role appears:

  - Sales Manager $arrow.r$ opportunity / quotation / Sales Order;
  - Purchasing Officer $arrow.r$ RFQ / Purchase Order;
  - Production Planner $arrow.r$ Manufacturing Order;
  - Accountant $arrow.r$ invoice/payment process.

  Explain why this is more useful than creating employee names that never appear in business transactions.
]

#include "walkthroughs/08-records.typ"

#labstep[Explain and extend]

Walk one accepted and one rejected candidate through the process. Identify the owner and evidence at each handoff and revise any ambiguous decision label.
