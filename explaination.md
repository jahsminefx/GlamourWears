# Glamour Wears Platform Explanation

This file explains what I built in this pass, why I built it that way, and what still needs to happen before production launch.

## Current Build Status

I started the Glamour Wears platform as a real Ruby on Rails application in this workspace. The app now has a working Rails foundation, authentication, core commerce models, inventory protection services, storefront pages, admin pages, seed data, and focused tests.

This is not the final production platform yet, but it is no longer just a plan. It is now a functional first Rails build that can be extended phase by phase.

## 1. Rails Application Setup

I initialized a Rails 8.1 application in the project folder.

The generated app includes:

- Rails application structure.
- `Gemfile` and `Gemfile.lock`.
- App controllers, models, views, jobs, policies, and routes.
- Database migrations.
- Seed data.
- Tests.
- A custom README.
- A generated hero image asset for the storefront.

The app was generated with PostgreSQL in mind, but the local Windows environment could not load the PostgreSQL native extension. To keep the build moving, I configured:

- SQLite for development and test.
- PostgreSQL for production.

This means the app can run locally now, while still documenting PostgreSQL for deployment.

## 2. Dependencies Added

I added:

- `devise` for user authentication.
- `pundit` for authorization.
- `sqlite3` for local development/test.
- `pg` for production PostgreSQL.

The original plan requested Tailwind CSS. The Rails Tailwind gem installed, but its Windows native executable failed locally. I removed Tailwind from the active bundle and created custom CSS instead so the app can boot, render, and pass tests in this workspace.

## 3. Authentication And Roles

I generated a Devise `User` model.

User fields include:

- `name`
- `email`
- `phone`
- `encrypted_password`
- `role`

User roles are:

- `customer`
- `staff`
- `admin`
- `super_admin`

Role helper methods were added so the app can check whether someone has staff, admin, or super-admin access.

## 4. Authorization

I installed Pundit and added policies.

Current policies include:

- `ApplicationPolicy`
- `ProductPolicy`
- `OrderPolicy`
- `CategoryPolicy`
- `DropPolicy`
- `VipSignupPolicy`
- `StoreSettingPolicy`

The authorization design is:

- Customers can use the storefront.
- Staff can manage products and orders.
- Admins can manage categories, drops, VIP leads, and settings.
- Super admins have full access.

## 5. Core Commerce Models

I created the main database models for the platform.

Models added:

- `Category`
- `Product`
- `Drop`
- `DropProduct`
- `Order`
- `OrderItem`
- `Payment`
- `VipSignup`
- `StoreSetting`

These models match the platform plan and support product browsing, digital drops, cart checkout, payments, pickup/delivery, and admin management.

## 6. Product System

The product model includes:

- Name and slug.
- Description.
- Price.
- Category.
- Size, color, material, condition, and measurements.
- SKU.
- Quantity.
- Status.
- Pickup and delivery availability.
- Featured and published flags.
- Reservation expiry time.

Product statuses are:

- `draft`
- `available`
- `reserved`
- `sold_out`

Products also support:

- Multiple images through Active Storage.
- One video through Active Storage.

Important product logic added:

- Products default to quantity `1`.
- Only published, available products with quantity above zero can be sold.
- Reserved products cannot be purchased by another customer.
- Sold-out products cannot be added to cart.
- Sold products have quantity set to `0`.

## 7. Inventory Protection

Inventory protection is the most important business rule in this app because thrift items are usually one-of-one.

I added these services:

- `Inventory::ReserveProduct`
- `Inventory::ReleaseProduct`
- `Inventory::MarkProductSold`

The reservation flow is:

1. Product starts as `available`.
2. Checkout reserves it for 15 minutes.
3. Successful payment marks it `sold_out`.
4. Failed or expired checkout releases it back to `available`.

I also added:

- `ReleaseExpiredReservationsJob`

That job finds expired reserved products and returns them to available.

## 8. Digital Drops

I added a `Drop` model and a `DropProduct` join model.

Drop statuses are:

- `draft`
- `scheduled`
- `live`
- `ended`

Drops can:

- Hold many products.
- Be featured on the homepage.
- Show upcoming, live, or ended states.
- Power the latest drop page.

## 9. Cart And Checkout

The MVP cart is session-based.

Cart behavior:

- Add product to cart.
- Remove product from cart.
- Show cart total.
- Prevent unavailable products from being added.
- Keep one-of-one products at quantity `1`.

Checkout behavior:

- Reads products from the session cart.
- Re-checks product availability.
- Reserves products.
- Creates a pending order.
- Creates order items using backend product prices.
- Clears the cart after order creation.
- Sends the customer into the Paystack placeholder flow.

## 10. Orders

Orders include:

- Order number.
- Customer name, email, and phone.
- Total amount.
- Pickup or delivery method.
- Delivery address.
- Pickup code.
- Payment status.
- Order status.

Order items store:

- Product name.
- Product price.
- Quantity.

This is important because old orders should remain accurate even if the original product is later edited.

## 11. Payment Flow

I added Paystack service objects:

- `Payments::PaystackInitialize`
- `Payments::PaystackVerify`

Right now these are placeholders, not live Paystack API calls.

The placeholder still performs the important internal state changes:

- Creates a payment record.
- Simulates a callback.
- Verifies success based on `PAYSTACK_SIMULATE_SUCCESS`.
- Marks orders paid on success.
- Marks products sold out on success.
- Releases products on failure.

Before production, these services must be connected to the real Paystack API.

## 12. Public Storefront

I built public controllers and pages for:

- Homepage.
- Shop page.
- Product detail page.
- Category page.
- Drops index.
- Latest drop page.
- Cart.
- Checkout.
- Order confirmation.
- Glamour Wears Club signup.
- Visit Store.
- Shipping & Pickup.
- Return/Exchange Policy.
- Styling Resources.
- Contact.
- Social Bio Links page.

The homepage includes:

- A real generated boutique hero image.
- Latest drop preview.
- Women's gowns focus.
- Glamour Wears Club signup.
- Store visit section.
- Trust and policy summary.

## 13. Admin Dashboard

I built an admin namespace with a separate admin layout.

Admin sections include:

- Dashboard overview.
- Product management.
- Category management.
- Drop management.
- Order management.
- VIP signup management.
- Store settings.

The dashboard shows:

- Total sales.
- Total orders.
- Pending orders.
- Available products.
- Reserved products.
- Sold-out products.
- Pending pickups.
- Pending deliveries.
- VIP signups.
- Recent orders.

Product admin supports:

- Add product.
- Edit product.
- Upload images.
- Upload video.
- Set status.
- Publish/unpublish.
- Feature product.
- Mark product sold out for in-store sales.

## 14. Glamour Wears Club

I added public lead capture for Glamour Wears Club.

Signup fields:

- Name.
- Email.
- Phone.
- Preferred category.
- Discount code.

The app generates a discount code like:

`GLAD15-ABCD`

Admin can view and filter VIP signups.

## 15. Store Settings

I added store settings so admins can update:

- Store name.
- Address.
- Phone number.
- WhatsApp number.
- Opening hours.
- Google Maps link.
- Instagram link.
- TikTok link.
- Pickup instructions.
- Delivery instructions.
- Marketing tracking IDs.

The public layout uses store settings for WhatsApp and store information.

## 16. Styling And Frontend

I replaced the default Rails layout with a Glamour Wears storefront layout.

I also added:

- Admin layout.
- Responsive custom CSS.
- Product cards.
- Mobile-friendly grids.
- Buttons, forms, tables, badges, and status labels.
- A generated bitmap hero asset at `app/assets/images/hero-boutique.png`.

The design direction is warm, boutique-focused, and mobile-first.

## 17. Seed Data

I added seed data for:

- Super admin user.
- Store settings.
- Product categories.
- Sample products.
- Featured live drop.

Seeded admin login:

- Email: `admin@glamourwears.com`
- Password: `password123`

This password must be changed before production.

## 18. Tests

I added focused tests for:

- Product availability.
- Reservation and release logic.
- Sold-out logic.
- Order creation.
- Product price snapshotting.
- Order completion.
- Expired reservation release job.

The current test suite passes:

- 8 tests.
- 22 assertions.
- 0 failures.
- 0 errors.

## 19. UI/UX Research Pass

After reviewing the first build, I updated the UI/UX because the default Devise login screen did not feel like a finished Glamour Wears experience.

The redesign was guided by current ecommerce UX research:

- Nielsen Norman Group warns that login walls create high interaction cost and should be avoided until users understand the value of signing in: https://www.nngroup.com/articles/login-walls/
- Nielsen Norman Group also recommends persistent labels instead of placeholder-only form hints: https://www.nngroup.com/articles/form-design-placeholders/
- Baymard research on checkout UX emphasizes reducing the number of form fields and delaying account creation so checkout does not feel heavier than the purchase itself: https://baymard.com/blog/checkout-flow-average-form-fields
- Nielsen Norman Group's mobile/desktop navigation research warns against copying mobile-hidden navigation to desktop. The updated header keeps key navigation visible and scannable: https://www.nngroup.com/articles/mobile-first-not-mobile-only/

Changes made in this UI/UX pass:

- Added custom Devise screens for sign in, sign up, password reset, password edit, and account edit.
- Repositioned account creation as optional instead of making it feel like a shopping gate.
- Added a clear "Shop without signing in" path from the login page.
- Added persistent labels to auth, shop filter, and checkout forms.
- Removed placeholder-only form guidance from storefront views.
- Rebuilt the shared header with visible storefront navigation, cart count, account entry, and staff admin access.
- Added a skip link and improved flash message rendering.
- Rebuilt the visual system in `app/assets/stylesheets/application.css` with stronger typography, warmer surfaces, better product cards, clearer buttons, and responsive auth layouts.
- Added a homepage trust strip that explains one-of-one inventory, guest checkout, and pickup/delivery before users are asked to commit.

Verification for this pass:

- `bundle exec rails test` passes with 8 tests and 22 assertions.
- HTTP smoke checks returned 200 for `/`, `/shop`, `/users/sign_in`, and `/users/sign_up`.
- Rendered HTML checks confirmed the new login messaging, homepage guest-checkout messaging, visible form labels, and no placeholder attribute in the shop filter.

## 20. Admin UI/UX Pass

After reviewing the admin section on laptop-sized screens, I rebuilt the admin layout and form system because the first version was too rigid and the new product/settings pages were not organized enough for daily use.

Changes made in this admin pass:

- Reworked the admin shell so the sidebar becomes a compact horizontal admin rail on laptop/tablet widths.
- Added a stronger admin brand area, active navigation states, storefront access, sign out, and a top workspace bar.
- Rebuilt the new/edit product form into grouped sections for basics, fit/condition, availability, and media.
- Rebuilt store settings into grouped sections for identity/contact, operations, social links, and analytics IDs.
- Updated category and drop form pages to use the same admin form pattern so the admin area does not feel half-finished.
- Added responsive form grids that collapse before fields become cramped.
- Added sticky save/cancel actions so long admin forms remain easier to complete.
- Replaced old label/input grids with field groups, visible labels, clearer section headers, and consistent error blocks.

Verification for this pass:

- `bundle exec rails test` passes with 8 tests and 22 assertions.
- Signed-in HTTP smoke checks returned 200 for `/admin`, `/admin/products/new`, `/admin/settings/edit`, `/admin/categories/new`, `/admin/drops/new`, and `/admin/products`.

## 21. Small-Screen Navigation Drawer

I updated small-screen navigation so page links no longer squeeze into crowded horizontal rows.

Changes made:

- Added a left-side drawer menu for the public storefront on small screens.
- Added a left-side drawer menu for the admin workspace on small screens.
- Kept desktop and laptop navigation visible while switching only smaller screens into the drawer pattern.
- Built the drawers with CSS and semantic labels, so they do not depend on new JavaScript setup.
- Added backdrops and close controls so the drawer can be opened from the left and dismissed clearly.

Verification for this pass:

- `bundle exec rails test` passes with 8 tests and 22 assertions.
- Public homepage render check confirmed the storefront drawer markup.
- Signed-in admin render checks confirmed the admin drawer markup on `/admin`, `/admin/products/new`, and `/admin/settings/edit`.

## 22. Admin Login Redirect Fix

I checked the admin login flow after the UI/navigation changes.

What I found:

- The seeded admin account still existed.
- The admin role was still `super_admin`.
- The `password123` password was still valid.
- Devise was successfully authenticating the admin, but it redirected the admin to `/` instead of `/admin`.

Fix made:

- Added an `after_sign_in_path_for` override so staff/admin users land on the admin dashboard after login.
- Customer users still land on the storefront.
- Added an integration test that covers both admin and customer sign-in redirects.

Verification:

- `bundle exec rails test` passes with 10 tests and 28 assertions.
- Live local sign-in check now returns a `303` redirect to `/admin`.
- `/admin` loads successfully and shows the dashboard after login.

## 23. Local Environment Notes

Two environment issues came up:

1. PostgreSQL native extension failed to load on this Windows machine.

   I solved this for local development by using SQLite in development/test and keeping PostgreSQL for production.

2. The Rails migration task did not detect migrations normally because the project path contains a space.

   I worked around this by using Rails' migration context directly:

   ```sh
   bin/rails runner "ctx = ActiveRecord::Base.connection_pool.migration_context; ctx.migrate"
   ```

3. `zeitwerk:check` fails inside Rails/Action Cable internals in this local gem setup.

   The app itself boots, routes load, and tests pass. This should be revisited later, especially before production hardening.

## 24. What Is Still Placeholder

These parts are present structurally but not production-final:

- Real Paystack API requests.
- Paystack webhook signature verification.
- CSV export for VIP leads.
- Live analytics script injection.
- Production Active Storage setup.
- Background job recurring schedule.
- Final legal wording for return/exchange policy.
- Full admin user management.
- Advanced product filtering.
- Tailwind setup, if the environment is later fixed.

## 25. Next Best Steps

The next development steps should be:

1. Replace Paystack placeholders with real Paystack API calls.
2. Add webhook signature verification.
3. Add CSV export for VIP signups.
4. Add real analytics snippets from store settings.
5. Add admin user management for super admins.
6. Add more controller/integration tests.
7. Configure production storage.
8. Deploy to a production host with PostgreSQL.

