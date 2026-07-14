# Glamour Wears

Glamour Wears is a custom Ruby on Rails commerce platform for a curated thrift fashion business. It supports product browsing, digital drops, cart and checkout, pickup or delivery, inventory reservation, Paystack payment placeholders, admin inventory management, and Glamour Wears Club lead capture.

## Tech Stack

- Ruby on Rails 8.1
- SQLite for local development/test in this Windows workspace
- PostgreSQL for production
- Rails views, Turbo, Stimulus, and Propshaft
- Devise for authentication
- Pundit for authorization
- Active Storage for product images and videos
- Solid Queue/Cache/Cable gems from Rails defaults
- Custom CSS in `app/assets/stylesheets/application.css`

Tailwind was requested in the original plan, but the local Windows Tailwind executable installed by `tailwindcss-ruby` was not usable in this environment. The first build uses custom CSS so the app can run and be tested locally.

## Setup

Install dependencies:

```sh
bundle install
```

For this workspace, Bundler may need its cache pointed locally:

```sh
BUNDLE_USER_HOME=.bundle bundle install --local
```

Prepare the development database:

```sh
bin/rails db:migrate
bin/rails db:seed
```

On this Windows path, the normal migration task may not detect migrations because the project path contains a space. If that happens, use:

```sh
bin/rails runner "ctx = ActiveRecord::Base.connection_pool.migration_context; ctx.migrate"
bin/rails db:schema:dump
bin/rails db:seed
```

Run the app:

```sh
bin/rails server
```

Then open:

```text
http://localhost:3000
```

## Admin Login

Seeded admin:

- Email: `admin@glamourwears.com`
- Password: `password123`

Change this password before production.

## Main Features

- Public storefront homepage.
- Shop page with search and category filter.
- Product detail pages.
- Category pages.
- Latest drop and drops index.
- Session cart.
- Checkout with 15-minute product reservation.
- Pickup and delivery order fields.
- Paystack initialization and verification placeholders.
- Sold-out automation after successful payment.
- Expired reservation release job.
- Glamour Wears Club signup with discount code generation.
- Social bio links page at `/links`.
- Visit store, styling resources, contact, shipping/pickup, and returns pages.
- Admin dashboard.
- Admin product/category/drop/order/VIP/settings management.

## Environment Variables

Production payment and tracking keys should be provided through environment variables or store settings:

- `GLAD_THRIFT_DATABASE_PASSWORD`
- `GLAD_THRIFT_DATABASE_HOST`
- `GLAD_THRIFT_DATABASE_PORT`
- `PAYSTACK_SECRET_KEY`
- `PAYSTACK_PUBLIC_KEY`
- `PAYSTACK_CHECKOUT_URL`
- `PAYSTACK_SIMULATE_SUCCESS`
- `META_PIXEL_ID`
- `TIKTOK_PIXEL_ID`
- `GOOGLE_ANALYTICS_ID`

## Payments

The current Paystack service is structured as a placeholder:

- `Payments::PaystackInitialize` creates a local payment record and returns a callback URL.
- `Payments::PaystackVerify` simulates verification with `PAYSTACK_SIMULATE_SUCCESS`.
- Successful verification marks the order paid and products sold out.
- Failed verification releases reserved products.

Before production, replace the placeholder with real Paystack transaction initialization, server-side verification, and webhook signature verification.

## Background Jobs

`ReleaseExpiredReservationsJob` releases reserved products whose `reserved_until` has passed. In production, schedule it with Solid Queue recurring jobs, cron, or another scheduler.

## Tests

Run:

```sh
bin/rails test
```

Current tests cover:

- Product availability.
- Reservation and release logic.
- Sold-out logic.
- Order creation and price snapshotting.
- Order completion.
- Expired reservation release job.

## Deployment Notes

Production should use PostgreSQL. The production database settings are in `config/database.yml` and expect environment variables for credentials.

Before deploying:

- Configure PostgreSQL.
- Configure Active Storage production storage, such as S3 or Cloudinary.
- Replace Paystack placeholder calls with real API calls.
- Configure background job scheduling.
- Add real Meta/TikTok/Google Analytics IDs.
- Change the seeded admin password.
- Review the return/exchange policy with the business owner.

## Future Improvements

- Real Paystack API integration.
- CSV export for VIP leads.
- Abandoned cart reminders.
- Wishlist.
- Customer reviews.
- Loyalty points.
- Advanced POS integration.
- AI styling suggestions.

