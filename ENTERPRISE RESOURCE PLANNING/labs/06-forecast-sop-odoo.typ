#import "/.shared/typst/utp.typ": *
#unit("labs", "06-forecast-sop-odoo")

#labsection(6, label: <sec:lab06>)[Sales Forecasting and S&OP with ERP Data]

#labproject[Use the supplied planning spreadsheet and connect its inputs back to Odoo transactions][
  #strong[Read.] Tutorial 6 · #link(<ch:forecasting-sop>)[Sales forecasting and S&OP] \
  #strong[Tools.] Excel · Odoo Sales, Inventory, and Manufacturing reports

  Build a formula-driven forecast and production plan, then identify their Odoo data sources.

  #include "visuals/06-flow.typ"

  #labsetup[
    Use the spreadsheet from Tutorial 6. The repository includes a formula checker for use when preparing and verifying your spreadsheet.

    ```terminal
    python all_experiments/sop_planner.py
    python all_experiments/sop_planner.py --safety-stock 500 --unit pairs
    ```
  ]

  #labstep[Part A · Complete the simple sales forecast]

  Use the provided previous-year values. For each month:

  + Previous Year Base = Previous Year Sales $-$ Previous Promotion;
  + Growth = Previous Year Base $times 3 %$;
  + Base Projection = Previous Year Base + Growth;
  + Forecast = Base Projection + Current Promotion.

  Current promotion assumptions: +500 pairs in November and +400 pairs in December.

  Use formulas. Do not type the calculated rows manually.

  #labstep[Part B · Resolve units before capacity calculation]

  The tutorial states demand in pairs but capacity as 40 shoes/hour. Record which interpretation your tutor intends. Your formulas must use one consistent unit throughout.

  #labnext[the forecast uses formulas and the demand and capacity calculations share a recorded unit.]

  #labstep[Part C · Build the S&OP plan]

  Calculate capacity from production rate, 8 hours/day, and monthly working days. Keep utilisation at or below 99% as required in Tutorial 6. Use the inventory balance:

  $ I_t=I_(t-1)+P_t-F_t. $

  Plan around the expected festive-demand pressure in June and December rather than merely copying forecast into production.

  #include "visuals/06-trace.typ"

  Trace base, forecast, capacity, opening stock, closing stock, then utilisation. January’s closing stock becomes February’s opening stock.

  #include "visuals/06-worked-case.typ"

  With `--unit shoes`, capacity drops to 3,520 pairs. January stock stays at 580 pairs while utilisation reaches 130.68%, so the plan is infeasible. Check both values before comparing the unit interpretations.

  #labstep[Part D · Check the source discrepancy]

  Tutorial 6 states safety stock = 100, while the supplied spreadsheet contains 500 in the initial December inventory cell. Do not hide the conflict. Confirm which value should be used for assessment and state it in your sheet or submission notes.

  #labstep[Run the formula checker]

  The checker reproduces the worked plan for both unit interpretations and reports infeasible months. If your sheet differs, trace the first different formula.

  #lstinput("/ENTERPRISE RESOURCE PLANNING/all_experiments/sop_planner.py", first: 1, last: 27, lang: "python")

  #lstinput("/ENTERPRISE RESOURCE PLANNING/all_experiments/sop_planner.py", first: 28, last: 42, lang: "python")

  The reference run uses pairs per hour.

  #expectedoutput

  #lstinput("/ENTERPRISE RESOURCE PLANNING/labs/walkthroughs/sop-pairs.txt", lang: "terminal")

  Save the formula-driven spreadsheet required by Tutorial 6 once you have checked the calculations with the script. Record which value you used to resolve the 100 versus 500 safety-stock discrepancy.

  #labstep[Part E · Inspect related Odoo reports]

  After completing earlier labs, open:

  - #pathmenu[Sales →Reporting];
  - #pathmenu[Inventory →Reporting];
  - #pathmenu[Manufacturing →Operations →Manufacturing Orders], switching to its Graph or Pivot view. Manufacturing has no Reporting menu in the default setup.

  For each report, identify which S&OP input or validation measure it could provide in a larger implementation: sales history, starting inventory, production output, or actual-versus-plan comparison.

]

#include "visuals/06-forecast-sop-odoo-chapter.typ"

#include "walkthroughs/06-records.typ"

#labstep[Explain and extend]

Run the two documented capacity-unit interpretations. Show the first month where feasibility differs and report both stock and utilisation, rather than only a final annual total.
