IT DEVICE MANAGER - XAMPP (PHP + MySQL) PACKAGE
================================================

WHAT IS IN THIS FOLDER
  index.html      the application (open it through Apache, not by double-clicking)
  api/db.php      database settings  <-- edit if your MySQL login is different
  api/auth.php    create account / log in / log out
  api/users.php   user management (Super Admin only)
  api/load.php    reads everything from MySQL when the page opens
  api/save.php    writes every change to MySQL
  schema.sql      the database tables
  upgrade_users.sql  run once ONLY if you installed an earlier version (adds user roles)
  upgrade_receive.sql  run once ONLY if you installed an earlier version (adds Receive IDs)
  upgrade_receive_name.sql  run once ONLY if you installed an earlier version (adds the Receive Name field)
  upgrade_remarks.sql  run once ONLY if you installed an earlier version (adds allocation Remarks)
  upgrade_received_by.sql  run once ONLY if you installed an earlier version (adds Received By)

STEP BY STEP
 1. Install XAMPP. Open the XAMPP Control Panel and click Start for Apache and MySQL.
 2. Copy this whole folder to:   C:\xampp\htdocs\it-device-manager\
 3. Open http://localhost/phpmyadmin
      - Click the "Import" tab > "Choose file" > select schema.sql > click "Go".
      - This creates the database "it_device_manager" and all tables.
 4. Open  http://localhost/it-device-manager/
      - The first time, you will see "Create your account". Choose a username and password.
      - After that, the page asks for that username and password.

RECOMMENDED: A SEPARATE MYSQL USER (instead of root with no password)
  In phpMyAdmin > SQL tab, run (change the password):
     CREATE USER 'itdm'@'localhost' IDENTIFIED BY 'ChangeThisPassword';
     GRANT ALL PRIVILEGES ON it_device_manager.* TO 'itdm'@'localhost';
     FLUSH PRIVILEGES;
  Then edit api/db.php:   $DB_USER = 'itdm';   $DB_PASS = 'ChangeThisPassword';

USING IT FROM OTHER COMPUTERS ON YOUR NETWORK
  - Find the server PC's IP address (cmd > ipconfig), e.g. 192.168.1.10
  - Open  http://192.168.1.10/it-device-manager/  on the other computer.
  - If it does not open, allow Apache (port 80) in Windows Firewall.
  - Do not put this server on the internet. It is meant for a local network.

BACKUP
  phpMyAdmin > select it_device_manager > Export > Go.   (Restore with Import.)

TABLES
  users, sources, categories, category_items, catalog_items (Device Type > Brand > Model),
  assets, allocations, asset_history (Log Activity), app_counters

USER MANAGEMENT
  - The first account you create is the Super Admin and can do everything.
  - Open the "User Management" menu (right of Report) to see the current user and role.
  - Super Admin > Add User > enter UserName and Password > Add.
  - Click a user to tick the menus that user may open (Dashboard, Receive, ...).
  - Only the Super Admin can delete items in Category or delete users.
  - Menu access is controlled in the page. It is a convenience control, not strong security:
    anyone who can log in could still change the data by technical means.
  - UPGRADING from the earlier package? Import upgrade_users.sql once in phpMyAdmin.

GOOD TO KNOW
  - The page saves every change automatically. If saving fails, an alert is shown.
  - If two people edit at the same moment, the last save wins. Refresh the page to see
    other people's changes.
  - The PDF tool loads from the internet (cdnjs.cloudflare.com). To work without internet,
    download jspdf.umd.min.js (v2.5.1) and jspdf.plugin.autotable.min.js (v3.8.2) into the
    folder and change the two <script src="..."> lines at the top of index.html.
  - "Delete all data" in the Sources menu removes devices and history from MySQL.
    It keeps your login.
  - Forgot the password? In phpMyAdmin, open the "users" table and delete the row,
    then open the page again to create a new account.
