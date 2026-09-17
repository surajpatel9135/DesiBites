# DesiBites — Food Delivery Application

A Flask + MySQL food delivery web app: browse restaurants, order food, track
delivery live, subscribe to recurring meal plans, and pay via UPI, Card, or
Cash on Delivery (Razorpay Test Mode). Includes separate dashboards for
customers, delivery partners, and admins.

---

## Features

- **Customer**: signup/login, browse restaurants & menus, cart, checkout,
  address book, order tracking (with live delivery-partner location), order
  history, AI food recommendations, chatbot support.
- **Payments**: choose **UPI**, **Card**, or **Cash on Delivery** at checkout.
  - UPI/Card go through Razorpay Checkout (Test Mode) and are verified
    server-side.
  - Cash on Delivery lets the customer further choose **Cash** or
    **Pay Online on Delivery**.
  - Subscriptions are always prepaid via UPI/Card — no Cash on Delivery.
- **Subscriptions**: recurring meal plans (Weekly/Monthly) with a chosen
  restaurant, dish, delivery time slot, and prepaid checkout.
- **Delivery partner**: login, dashboard of assigned orders, live location
  updates, OTP-based delivery confirmation.
- **Admin**: login, dashboard of all orders/subscriptions, assign delivery
  partners, update order status.

---

## Tech Stack

- **Backend**: Python, Flask
- **Database**: MySQL (`mysql-connector-python`)
- **Payments**: Razorpay (Test Mode)
- **Frontend**: Jinja2 templates, HTML/CSS/JS (no frontend framework)

---

## 1. Prerequisites

- Python 3.9+
- MySQL Server (running locally or reachable over the network)
- A free [Razorpay](https://dashboard.razorpay.com/signup) account (Test Mode)

---

## 2. Clone & install dependencies

```bash
cd "Food delivery Application"
pip install -r requirements.txt
```

---

## 3. Set up the database

Open a MySQL shell and run the schema:

```bash
mysql -u root -p < schema.sql
```

This creates the `food_app` database and all required tables (`orders`,
`order_items`, `cart`, `address`, `subscriptions`, `Userdetails`, `admin`,
`delivery_partners`, `restaurants`, `users`, `delivery_location`), plus a
couple of seed rows (delivery partners and a default admin login).

**Already have an older copy of this database?** Don't recreate it — just run
the `ALTER TABLE` statements found as comments directly under the `orders` and
`subscriptions` table definitions in `schema.sql`. They add the payment
columns (`payment_status`, `payment_method`, `razorpay_order_id`,
`razorpay_payment_id`) used by the current payment flow.

Default seeded admin login (change this after first login):

```
username: admin
password: admin123
```

---

## 4. Configure your secrets (`.env`)

All API keys and credentials are read from environment variables — nothing
sensitive is hardcoded in `abcd.py`. Copy the template and fill it in:

```bash
cp .env.example .env
```

Edit `.env`:

```env
FLASK_SECRET_KEY=replace_with_a_long_random_string

RAZORPAY_KEY_ID=rzp_test_your_key_id_here
RAZORPAY_KEY_SECRET=your_test_key_secret_here

DB_HOST=localhost
DB_USER=root
DB_PASSWORD=your_db_password_here
DB_NAME=food_app
```

- **FLASK_SECRET_KEY** — any long random string (signs session cookies). If
  left blank, a random one is generated on every restart, which will log
  everyone out each time you restart the app — set a fixed value for normal
  development.
- **RAZORPAY_KEY_ID / RAZORPAY_KEY_SECRET** — from your Razorpay dashboard:
  toggle **Test Mode** (top-left) → **Settings → API Keys → Generate Test
  Key**. See `RAZORPAY_SETUP.md` for the full walkthrough. The app will
  refuse to start if these are missing.
- **DB_HOST / DB_USER / DB_PASSWORD / DB_NAME** — your MySQL connection
  details.

`.env` is listed in `.gitignore` and must never be committed. `.env.example`
is the shareable template with placeholder values only.

---

## 5. Run the app

```bash
python abcd.py
```

By default Flask serves on `http://127.0.0.1:5000`. Open that in your
browser.

---

## 6. Try the payment flow

1. Add items to your cart and go through checkout to reach the **Payment**
   page.
2. Pick a method:
   - **UPI** or **Card** → a "Pay ₹X" button opens Razorpay's secure
     checkout. Use test card `4111 1111 1111 1111` (any future expiry, any
     CVV) or test UPI id `success@razorpay`. Use card `4000 0000 0000 0002`
     to simulate a failed payment.
   - **Cash on Delivery** → choose **Cash on Delivery** or **Pay Online on
     Delivery**, then **Place Order** — no Razorpay popup needed.
3. For a **subscription**, fill in the subscription form — you'll only see
   the UPI/Card options on the payment page, since subscriptions can't be
   paid Cash on Delivery.

More detail on the Razorpay integration itself is in `RAZORPAY_SETUP.md`.

---

## Project structure

```
Food delivery Application/
├── abcd.py                 # Main Flask app (routes, DB queries, payment logic)
├── schema.sql               # MySQL schema + seed data + migration notes
├── requirements.txt          # Python dependencies
├── .env.example              # Template for required environment variables
├── .env                       # Your local secrets (git-ignored, not committed)
├── .gitignore
├── templates/                 # Jinja2 HTML templates (one per page)
└── static/
    ├── css/
    ├── js/
    └── images/
```

---

## Troubleshooting

- **`RuntimeError: RAZORPAY_KEY_ID / RAZORPAY_KEY_SECRET are missing`** — you
  haven't created `.env` yet, or left the Razorpay fields blank. Run
  `cp .env.example .env` and fill them in.
- **MySQL connection errors on startup** — check `DB_HOST` / `DB_USER` /
  `DB_PASSWORD` / `DB_NAME` in `.env` match your MySQL setup, and that MySQL
  is running.
- **Logged out after every restart** — set a fixed `FLASK_SECRET_KEY` in
  `.env` instead of leaving it blank.
- **"Unknown column" errors on orders/subscriptions** — your database predates
  the payment columns; run the `ALTER TABLE` statements from `schema.sql`
  (see step 3 above).
