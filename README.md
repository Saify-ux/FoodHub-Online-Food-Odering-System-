# FoodHub - Online Food Ordering System

Academic project based on the **Corrected SRS v1.2 (October 2026)**, The Islamia University of Bahawalpur.

**Submitted to:** Prof. Rizwan Afzal  
**Project team:** Rehan Azeem, Umair Hassan, Muhammad Usaif Ali

## 1. Run this project in XAMPP (Windows)

1. Install XAMPP with Apache, PHP 7.4+ and MySQL/MariaDB. PHP must have the `pdo_mysql` extension enabled (included with typical XAMPP installations).
2. Extract the ZIP. Copy the complete `foodhub` folder into `C:\xampp\htdocs\`.
3. Open the XAMPP Control Panel. Start **Apache** and **MySQL**.
4. Open `http://localhost/phpmyadmin/` in a browser. Click the top-level **Import** tab, select `foodhub/database.sql`, then click **Import/Go**. The script creates the `foodhub` database, tables, sample menu, and two demo accounts.
5. Open `http://localhost/foodhub/` in the browser.

If XAMPP is installed on a different drive, use its `htdocs` folder. If Apache uses port 8080, use `http://localhost:8080/foodhub/`. If MySQL uses another port or password, edit `config/database.php` in VS Code. The supplied settings are host `127.0.0.1`, port `3306`, database `foodhub`, username `root` and empty password (local XAMPP defaults only). Ensure the `uploads/` folder is writable by PHP. Never expose the default setup to the internet.

**Do not open `index.php` directly from File Explorer.** PHP must run through Apache; MySQL must be running. No Node.js, npm, internet connection, external APIs or Composer packages are required.

## 2. Demo accounts

| Role | Login page | Email | Password |
|------|------------|-------|----------|
| Customer | Home → Sign in | demo@foodhub.local | Demo@123 |
| Administrator | Home → Admin | admin@foodhub.local | Admin@123 |

These credentials are for a local academic demonstration only. They are stored as bcrypt hashes, not plain-text passwords, in the database. You can change the passwords from **Account** after signing in. Customers may also register their own account. Admin registration is deliberately not public.

## 3. Recommended teacher demonstration (3–5 minutes)

1. Browse the menu, select a category, and search for `biryani`.
2. Create a customer account or sign in as Demo Customer.
3. Add a Crispy Zinger Burger (Rs. 450.00) and Golden Fries (Rs. 220.00). Go to Cart. Change burger quantity to 2 and click Update. Total should be Rs. 1,120.00. Remove fries; total becomes Rs. 900.00.
4. Click Place order. Show the generated order number and Pending status under My orders.
5. Sign out; click Admin, sign in using the admin credentials. Open Orders and Manage the order; change status to Preparing, then Completed. Demonstrate Add/Edit/Delete in Food items and Categories using test records.
6. Sign out and sign back in as the same customer. Open My orders to see Completed. Explain that order details and status are saved in MySQL, not in browser-only storage.
7. Open phpMyAdmin and show the `foodhub` database and the `orders` / `order_items` relationship.

## 4. Source code map

```
foodhub/
  index.php                 Request router (GET views / POST actions)
  database.sql              Database schema and seed data
  config/database.php       MySQL connection settings
  app/bootstrap.php         Session and PDO connection
  app/helpers.php           Reusable queries, security, validation, cart helpers
  app/actions.php           Registration/login, cart, checkout, admin operations
  views/                    PHP/HTML templates for customer and admin pages
  assets/style.css          Responsive UI appearance
  assets/app.js             Mobile navigation, confirm delete, dismiss alerts
  assets/*.jpg              Six local, generated food images
  uploads/                  Stores validated administrator-uploaded images
  docs/                     SRS, implementation guide and testing notes
```

## 5. How the application works

- Client layer: HTML, CSS, JavaScript and PHP-rendered pages shown in a browser.
- Application layer: PHP receives requests, checks the session role and CSRF token, validates input, runs PDO prepared statements, then redirects to the correct page.
- Data layer: MySQL/MariaDB stores users, menu categories, food items, orders, and order item details. One transaction inserts an order and all its line items, and records unit price/name at order time. The cart is stored temporarily in the server-side PHP session. Totals are recalculated using database prices and integer cents, not client-provided totals.

## 6. Requirements and decisions

Project matches the SRS customer/admin scope. Menu examples and prices use PKR. Delivery vs pickup was left unresolved in the SRS, so the order is submitted without selecting either. Online payment, GPS delivery tracking, ratings/reviews, multiple restaurants, and a dedicated mobile app are not implemented, consistent with SRS exclusions. Category deletion is restricted while items still belong to it. Deleting a food item preserves order history through stored item names/prices; an old uploaded image may remain on disk until a maintainer removes it.

Security features: password hashing and verification, PDO prepared statements, output escaping, session regeneration on login, role-based authorization, CSRF checks, validated image uploads and database foreign keys. This is an academic local project, not production hosting: use HTTPS, stronger credentials, rate limiting, secret configuration and a security review before public deployment.

## 7. Troubleshooting

- **Database setup screen:** start MySQL and import `database.sql`; verify connection settings.
- **404 Not Found:** the extracted `foodhub` folder must be directly in `htdocs`, not nested inside an extra ZIP folder.
- **Apache/MySQL will not start:** check the XAMPP log for port conflicts. Configure a free port and update the URL or `config/database.php`.
- **Image upload fails:** ensure `uploads/` is writable, use JPG/PNG/WebP smaller than 2 MB, and check PHP's file-upload settings.
- **Demo accounts stop working:** if you changed their passwords, use your new credentials. Importing again will not reset an existing account password.
- **Need a fresh data set?** Export/backup the old database first. Only if you deliberately want to erase prior test orders and accounts, drop the local `foodhub` database in phpMyAdmin and re-import `database.sql`.

For preparation, read `docs/Project_Guide.pdf` and `docs/TESTING.md`.
