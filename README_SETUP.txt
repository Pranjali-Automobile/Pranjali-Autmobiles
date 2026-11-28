PRANJALI AUTOMOBILES — WEBSITE PACKAGE
=======================================

Files
-----
index.html        Homepage
appointment.html  Appointment booking page

The website is static HTML and can be hosted on GitHub Pages.

APPOINTMENT EMAIL DELIVERY
--------------------------
The appointment page is wired to Web3Forms. When a customer submits the form,
the browser sends the form details to Web3Forms, which forwards the request to:

    contact@pranjaliautomobiles.com

IMPORTANT: The form will NOT send real emails until the Web3Forms access key
is added.

Setup:
1. Open https://web3forms.com/
2. Create an access key using contact@pranjaliautomobiles.com.
3. Complete the email verification requested by Web3Forms.
4. Open appointment.html in a text editor.
5. Find:
       const WEB3FORMS_ACCESS_KEY = "PASTE_WEB3FORMS_ACCESS_KEY_HERE";
6. Replace the placeholder with the access key. Do not share the key publicly.
7. Save appointment.html and upload both HTML files to the GitHub Pages
   repository (replace the old versions).
8. Submit a test booking and confirm the notification arrives at
   contact@pranjaliautomobiles.com. Check spam/junk if it does not appear.

CUSTOMER EXPERIENCE
-------------------
- Customer submits the form on appointment.html.
- A success message appears only after Web3Forms reports successful delivery.
- The workshop receives the appointment details by email.
- The form request is NOT an automatically confirmed appointment; the
  workshop must contact the customer to confirm the date/time.

FORM FIELDS
-----------
Customer name, contact number, email address, vehicle number, vehicle make,
vehicle model, preferred date, preferred time, comments/vehicle concern.

The preferred date input blocks dates earlier than the visitor's current date
in the browser. This is client-side validation, not a live workshop availability
or appointment-slot reservation system.

CONTACT DETAILS
---------------
Pranjali Automobiles
contact@pranjaliautomobiles.com
+91 78880 88554
+91 91454 77736
Shade No. 2, Gat No. 33, Opposite Shell Petrol Pump, Back of Jatra Hotel,
Bhugaon, Bhukum, Pune, Maharashtra 412115
Monday–Sunday, 9:00 AM–7:30 PM
