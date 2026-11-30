# Amu Bagel — Online Pre-order Site

A pre-order website for Amu Bagel, a bagel shop in Nakama, Fukuoka, Japan. Customers choose a pickup day, add bagels to a cart and reserve them online; the shop manages products and pickup days from an admin panel. The site is planned to go live for the shop's customers.

**Tech:** PHP 8.2, MySQL, HTML5, vanilla CSS (no frameworks)

## Features

### For customers

- Browse the menu by pickup day, with allergen information for each product
- Cart and checkout with a confirmation page
- Japanese / English interface

### For the shop (admin panel, login required)

- Manage products, categories, allergens and shops
- Set pickup days, order deadlines and how many of each product can be sold that day
- View and manage orders

### Under the hood

- Overselling is prevented: when an order is placed, the pickup day is locked with `SELECT … FOR UPDATE` inside a transaction, so two customers cannot buy the last item at the same time
- All SQL uses prepared statements (protects against SQL injection)
- Forms are protected with CSRF tokens; the admin panel uses session-based login
- 10-table MySQL schema (`database/schema.sql`) with sample data (`database/seed.sql`)

## Project structure

```text
amu-bagel/
├─ public/              Pages opened in the browser (customer pages; admin/ for the admin panel)
│  └─ uploads/products/ Product photos used by the site (not committed to Git)
├─ includes/            Shared PHP: DB connection, helpers, CSRF, authentication, reservation rules
├─ lang/                UI text (ja.php / en.php)
├─ config/              Settings such as the DB connection (config.php is not committed)
├─ database/            schema.sql (tables), seed.sql (sample data), amu_bagel.sql (full export)
│  └─ product-images/   Sample product photos used by seed.sql
└─ docs/                Documentation and screenshots
```

## Run locally (XAMPP / MAMP)

Works on Windows and Mac. Use XAMPP (Windows or Mac) or MAMP (Mac).

1. Start Apache and MySQL in XAMPP or MAMP (PHP 8.2 or later).
2. Clone this repository (or unzip the project) into the `htdocs` folder as `amu-bagel`:

   | | Folder |
   |---|---|
   | XAMPP (Windows) | `C:\xampp\htdocs\amu-bagel` |
   | XAMPP (Mac) | `/Applications/XAMPP/htdocs/amu-bagel` |
   | MAMP (Mac) | `/Applications/MAMP/htdocs/amu-bagel` |

3. In phpMyAdmin, create a database `amu_bagel` (utf8mb4_unicode_ci), then import `database/schema.sql` and `database/seed.sql`.
   - Or import only `database/amu_bagel.sql` (includes the current orders and settings). In that case, use the photos already in `public/uploads/products/` in the submitted ZIP.
4. Copy the product photos: copy all `.png` files from `database/product-images/` to `public/uploads/products/`.
   (`public/uploads/products/` is not committed to Git, so the sample photos are kept in `database/product-images/`.)

   ```bash
   cp database/product-images/*.png public/uploads/products/
   ```

   On Windows, you can also copy and paste them in File Explorer (on Mac, in Finder).

5. Copy `config/config.sample.php` to `config/config.php` and fill in your DB settings:

   | | DB_USER | DB_PASS |
   |---|---|---|
   | XAMPP | `root` | `''` (empty) |
   | MAMP | `root` | `root` |

6. Open the site in your browser:
   - XAMPP: `http://localhost/amu-bagel/public/`
   - MAMP: `http://localhost:8888/amu-bagel/public/`

## Admin panel

- URL: `http://localhost/amu-bagel/public/admin/` (MAMP: `http://localhost:8888/amu-bagel/public/admin/`)
- User: `admin` / Password: `amubagel2026` (default from seed.sql)

## Illustrations

The illustrations are by the illustrator @riin_and.
