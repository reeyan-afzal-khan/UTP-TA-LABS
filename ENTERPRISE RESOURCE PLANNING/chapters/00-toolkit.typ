#import "/.shared/typst/utp.typ": *
#unit("chapters", "00-toolkit")

= Installing Odoo for the Practical Labs <ch:toolkit>

#chapterguide[Odoo 19 Community and its database service.][Create the course database, install the apps, and verify access.]

A local installation runs the Odoo application and its PostgreSQL database on
your computer; you access Odoo through a browser. Install and configure it
once, then use the same instance and database throughout the practicals. If
your instructor provides a hosted environment, use that instead of installing
a local copy.

== Install and configure Odoo

#utpsteps[
  + #strong[Prepare the environment.] Open `setup_lab/README.md` in the course folder for the platform requirements and the command reference. Use the database assigned by your instructor if the class has a hosted deployment.
  + #strong[Set up Odoo 19 Community.] From the course folder, run `.\setup_lab\setup.bat` on Windows or `sh setup_lab/setup.sh` on macOS or Linux. The launcher prepares Python, Odoo and PostgreSQL and creates `west_end_bicycles_labs` with Malaysia as the country.
  + #strong[Start and sign in.] Add `start` to your launcher command, keep the server terminal open, and open `http://localhost:8070` in a browser. Add `login` to the launcher command in a second terminal to see the password for `admin`.
  + #strong[Confirm the course apps.] Verify Contacts, CRM, Employees, Inventory, Invoicing, Manufacturing, Purchase, and Sales in the app grid. If your class uses a manual deployment, use the database name and app setup specified by your instructor.
  + #strong[Verify the setup.] Confirm that Odoo 19 Community opens in
    your browser, you can sign in, the required apps are available, and your
    records remain after you sign out and back in.
]

For manual installation, see the #link("https://www.youtube.com/watch?v=e9ffZ97NoD8&t=2048s")[Windows walkthrough], the #link("https://www.youtube.com/watch?v=YEh4CEFCSrM&t=1443s")[macOS walkthrough], or the #link("https://www.odoo.com/documentation/19.0/administration/on_premise/source.html")[Odoo source installation guide].
