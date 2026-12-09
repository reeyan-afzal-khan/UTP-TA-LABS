#import "/.shared/typst/utp.typ": *
#unit("chapters", "09-human-resources")

= Human Resources Processes and Recruitment <ch:hr>

#chapterguide[Review master data and process ownership.][Trace recruitment and distinguish employee records from system users.]

#note[
  This chapter follows Tutorial 8 and Chapter 6 of the textbook. The tutorial uses the ABC Company recruitment scenario and asks students to identify information-system problems and draw both a flowchart and a swimlane diagram. The Odoo guide adds department, employee, manager, and user-role setup for West End Bicycles.
]

== Human Resources is a business process partner

HR is often introduced through administrative tasks, but its information flows support every functional area. Departments need people with the right skills; HR needs accurate vacancy, job, salary, and reporting information from those departments.

Typical HR processes include recruiting, hiring, onboarding, training, compensation administration, benefits, performance management, compliance, and workforce planning.

== Recruitment as an end-to-end process

The ABC Company scenario in Tutorial 8 can be expressed as a sequence of business events:

+ a department identifies a staffing need;
+ the manager submits a hiring request and position requirements;
+ HR performs job analysis and prepares the posting;
+ the vacancy is advertised;
+ applications are received and screened;
+ shortlisted candidates are interviewed;
+ top candidates complete a skills assessment;
+ references and background checks are completed;
+ stakeholders review the evidence and select a candidate;
+ HR issues the offer with salary, benefits, and start date.

#utpfig([The eleven events of the ABC Company scenario, each drawn in the lane of whoever performs it. The value of the lane form is in the crossings: every arrow that changes column is a handover, and every handover is a place where a paper process loses a form, stalls a decision, or leaves the candidate without news.], label: <fig:hr-swimlane>)[
  #canvas({
    let pitch = 3.6
    let lane = (..utpstep, draw: mix(blue, 42%), fill: pale-blue, text-width: 3.0,
      min-height: 0.83, font: font("footnote", weight: "bold", fill: navy))
    let act = (..utpstep, draw: blue, fill: pale-blue, text-width: 2.95, min-height: 0.74,
      font: font("footnote", fill: navy), inner-xsep: 1.5mm, inner-ysep: 1.3mm)
    let decision = (..act, draw: orange, fill: pale-orange)
    let offer = (..act, draw: teal, fill: pale-teal)

    for (i, label) in ([Department / manager], [Human Resources], [Candidate], [Selection panel]).enumerate() {
      node((i * pitch, 0.74), label, ..lane)
      if i > 0 {
        let x = (i - 0.5) * pitch
        connect((x, 0.16), (x, -10.91), ..proclink)
      }
    }

    let events = (
      (0, [Identify a staffing need], act),
      (0, [Raise a hiring request with requirements], act),
      (1, [Perform job analysis, prepare the posting], act),
      (1, [Advertise the vacancy], act),
      (2, [Submit an application], act),
      (1, [Receive and screen applications], act),
      (3, [Interview the shortlist], act),
      (2, [Complete the skills assessment], act),
      (1, [Complete references and background checks], act),
      (3, [Review the evidence, select a candidate], decision),
      (1, [Issue the offer: salary, benefits, start date], offer),
    )
    for (i, (column, label, style)) in events.enumerate() {
      let y = -0.38 - 1.01 * i
      let name = "event-" + str(i)
      node((column * pitch, y), label, name: name, ..style)
      node((-2.05, y), [#(i + 1)], font: font("footnote", weight: "bold", fill: muted))
      if i > 0 {
        connect("event-" + str(i - 1), name, ..arr)
      }
    }
  })
]

The textbook’s Fitter Snacker example shows how a paper-based version of this process can fail: forms may be inconsistent or lost, applications can be misfiled, reviews happen sequentially because paper copies must circulate, interview scheduling is slow, and promising candidates can accept another offer while the company is still coordinating internally.

== Candidate experience is an information-flow problem

Tutorial 8 asks which problems could create a negative candidate impression. Useful categories include:

#utptable[
  #tabularx(
    columns: (24%, 31%, 1fr),
    styles: (navy-bold,),
    header: ([Problem], [What the candidate experiences], [Information-system response]),
    [Slow scheduling], [Long silence between stages], [Shared calendars, workflow tasks, status tracking, reminders],
    [Lost or duplicated documents], [Candidate asked to resend information], [Central applicant record and document control],
    [Inconsistent requirements], [Different interviewers describe the job differently], [Controlled job description and competency profile],
    [Missing feedback], [Repeated delays while decision-makers chase comments], [Structured evaluation forms and completion status],
    [Poor communication], [Candidate does not know whether the application is active], [Standardised stage/status communication],
    [Incorrect offer details], [Salary, role, or start date conflicts], [Approved master data and controlled offer workflow],
  )
]

#note[
  A candidate experiences the organisation as one process. They do not care that scheduling belongs to HR, technical evaluation belongs to the hiring manager, and approval belongs to senior management. ERP/process integration should hide that internal fragmentation from the candidate.
]

== Job information should be treated as controlled data

A job vacancy should not be a hurried free-text note. The organisation benefits from maintaining structured information such as:

- job title and department;
- reporting line;
- responsibilities;
- required and preferred skills;
- qualifications and experience;
- employment type;
- location;
- compensation range or grade where appropriate;
- required approvals;
- planned start date.

This makes candidate screening more consistent and later supports onboarding, training, performance evaluation, and workforce planning.

== The “dream job” activity as a data-design exercise

Tutorial 8 asks students to choose a desired role and identify the information needed to judge candidates. The point is not merely to list attractive skills. A good answer distinguishes:

/ Evidence: Degree, certifications, portfolio, previous roles, project outcomes, technical tests, references.
/ Competencies: Technical knowledge, communication, problem solving, teamwork, leadership, domain knowledge.
/ Constraints: Work authorisation, location, availability, salary expectations, required schedule.
/ Selection criteria: Which attributes are essential, which are preferred, and how each is evaluated.

That structure turns recruitment into a repeatable business process rather than an informal impression.

== Employee master data and organisational structure

Once someone is hired, HR records become master data reused throughout the organisation: employee identity, department, manager, role, work contact information, and possibly compensation or training information subject to authorisation.

#note[
  #strong[In Odoo 19 Community.] The West End Bicycles Odoo guide creates four departments:

  - Sales and Marketing;
  - Accounting and Finance;
  - Supply Chain;
  - Human Resources.

  It then creates employees such as Sales Manager, Purchasing Officer, Production Planner, Accountant, and HR Officer, assigns managers, and builds a simple organisation chart.
]

== Employee record versus system user

The Odoo guide makes an important systems distinction: an #term[Employee] record and a #term[User] login are different objects.

An employee record describes a person in the organisation. A user account gives the person authenticated access and permissions in Odoo. Operational document fields such as Salesperson, Buyer, and Responsible may reference users because the system needs to know who can own or act on a transaction.

The guide therefore creates user accounts for selected operational roles and links them back to the corresponding employee records.

#utptable[
  #tabularx(
    columns: (24%, 26%, 1fr),
    styles: (navy-bold,),
    header: ([Role], [Operational ownership], [Example in the Odoo guide]),
    [Sales Manager], [Salesperson / team leadership], [CRM opportunity, quotation, Sales Order],
    [Purchasing Officer], [Buyer], [RFQ and Purchase Order],
    [Production Planner], [Responsible], [Manufacturing Order],
    [Accountant], [Finance activity], [Customer payment and invoice follow-up],
  )
]

== HR data and access control

HR information can be sensitive. ERP integration must therefore combine availability with authorisation. A production manager may need an employee’s skills or availability without needing access to private compensation or personal information.

This is a good example of why “one shared database” does not mean “one unrestricted database.”

#warning[
  Do not solve HR integration by giving everyone broad access. A well-designed ERP system shares the right data with the right role while preserving confidentiality and accountability.
]

== From recruitment to the rest of ERP

After hiring, HR information supports other processes:

- training records determine whether staff are qualified for specialised work;
- department and manager relationships support approvals and responsibility;
- workforce forecasts support production and sales plans;
- payroll and benefit expenses feed financial reporting;
- access rights connect employee responsibilities to system permissions.

#exercises[
  Choose one role from the Tutorial 8 “dream job” activity. Create a compact selection matrix with five criteria, the evidence used to judge each criterion, and an importance rating. Then identify which fields belong in long-term employee master data and which belong only in the recruitment transaction.
]
