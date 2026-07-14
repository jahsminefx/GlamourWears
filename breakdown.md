# Glamour Wears Build Breakdown

This document translates `plan.md` and `prompt.md` into a practical build blueprint for the Glamour Wears platform.

The project is not a brochure site. It is a custom Ruby on Rails e-commerce and digital drop platform for a curated thrift fashion business. The first version should be production-minded, mobile-first, admin-managed, and built around one major operational risk: preventing one-of-one thrift items from being sold twice.

## 1. What I Am Building

I am building a full Rails application for Glamour Wears with:

- A public storefront for browsing and buying thrift items.
- Product category pages for women's gowns, men's clothing, headties, and unsewn materials.
- A digital drop system for scheduled product releases.
- Product detail pages with photos, video support, measurements, condition, scarcity labels, pickup and delivery availability, and sold-out states.
- A session-based MVP cart.
- Checkout with delivery or in-store pickup.
- Paystack payment integration.
- Inventory reservation logic that temporarily locks items during checkout.
- Automatic sold-out handling after successful payment.
- Expired reservation release logic.
- Admin controls for products, categories, drops, orders, VIP leads, and store settings.
- Glamour Wears Club lead capture.
- Social bio links page for Instagram and TikTok traffic.
- Visit-store, styling-resource, contact, shipping/pickup, and return/exchange policy pages.
- Marketing tracking placeholders for Meta Pixel, TikTok Pixel, and Google Analytics.
- Seed data, tests, and deployment documentation.

## 2. Core Product Direction

Glamour Wears should feel like a premium thrift boutique rather than a generic second-hand store.

The build will prioritize:

- Mobile-first shopping because traffic will likely come from Instagram, TikTok, WhatsApp, and paid ads.
- A warm boutique visual direction using cream, brown, taupe, and clean product photography.
- Scarcity-driven merchandising through "Only 1 Available", "Reserved", and "Sold Out" states.
- Women's gowns as the strongest homepage and category focus.
- Simple but complete shopping flows.
- Admin usability, because staff must be able to keep online and in-store inventory aligned.

## 3. Recommended Stack

The application should use:

- Ruby on Rails for the backend and application framework.
- PostgreSQL for the database.
- Rails views with Hotwire and Turbo for interactivity.
- Tailwind CSS for styling.
- Devise for authentication.
- Pundit for authorization.
- Active Storage for product images and videos.
- Paystack for payments, with a structure that can later support Flutterwave.
- Sidekiq and Redis for background jobs, or Solid Queue if the Rails version supports it well.
- A custom admin dashboard instead of a third-party e-commerce CMS.

External e-commerce systems such as Shopify, WooCommerce, and WordPress should not be used.

## 4. Build Priorities

The highest-priority areas are:

1. Inventory safety.
2. Payment correctness.
3. Admin product and order management.
4. Mobile storefront usability.
5. Digital drops.
6. Lead capture and marketing tracking.

The platform must make it difficult for a product to be purchased after it has already been reserved, sold online, or sold in-store.

## 5. Main Public Pages

The public storefront will include:

- Home page.
- Shop page.
- Latest Drop page.
- Product details page.
- Category pages.
- Drops index page.
- Individual drop page.
- Coming Soon Drops page.
- Sold Archive page.
- Visit Our Store page.
- Glamour Wears Club signup page.
- Styling Resources page.
- Shipping & Pickup Policy page.
- Return/Exchange Policy page.
- Contact page.
- Social Bio Links page at `/links`.

## 6. Homepage Breakdown

The homepage will be the main campaign landing page.

Hero content:

- Headline: `Discover Rare Thrift Finds at Glamour Wears`
- Subtext: `Shop curated gowns, men's fashion, headties, and unsewn materials - available online and in-store.`
- Primary CTA: `Shop Latest Drop`
- Secondary CTA: `Visit Our Store`

Homepage sections:

- Latest Drop preview.
- Women's Gowns feature section.
- Men's Clothing feature section.
- Headties feature section.
- Unsewn Materials feature section.
- Glamour Wears Club signup section.
- Store visit section with Google Maps CTA.
- Instagram/TikTok preview placeholder.
- Trust and policy summary section.

Women's gowns should have the strongest visual weight because they are the main stock category.

## 7. Product System

The product system will support one-of-one thrift inventory.

Product fields:

- `name`
- `slug`
- `description`
- `price`
- `category_id`
- `size`
- `color`
- `material`
- `condition`
- `measurements`
- `sku`
- `quantity`
- `status`
- `pickup_available`
- `delivery_available`
- `featured`
- `published`
- `reserved_until`
- timestamps

Product statuses:

- `draft`
- `available`
- `reserved`
- `sold_out`

Product media:

- `has_many_attached :images`
- `has_one_attached :video`

Product rules:

- Quantity defaults to `1`.
- Sold-out products cannot be added to cart.
- Reserved products cannot be purchased by another customer.
- Draft or unpublished products cannot be purchased.
- Successful online payment marks products as `sold_out` and quantity `0`.
- Admin can manually mark a product as `sold_out` for in-store sales.
- Product prices used for orders must come from backend records, not frontend form input.

## 8. Category System

Seed categories:

- Women's Gowns.
- Men's Clothing.
- Headties.
- Unsewn Materials.
- New Arrivals.
- Latest Drop.
- Sold Out.
- Coming Soon.

Category fields:

- `name`
- `slug`
- `description`

Each category page should show published products, clear sold-out states, and a mobile-friendly grid.

## 9. Product Detail Page

Each product detail page will show:

- Product images.
- Product video if uploaded.
- Product name.
- Price.
- Category.
- Size.
- Color.
- Material.
- Condition.
- Measurements.
- Availability status.
- Pickup availability.
- Delivery availability.
- "Only 1 Available" label when quantity is `1`.
- Add to cart button.
- WhatsApp support button.
- Related products from the same category.
- Sold-out state when unavailable.

The add-to-cart action must be disabled for products that are sold out, reserved, draft, or unpublished.

## 10. Digital Drop System

The drop system will allow Glamour Wears to run scheduled product releases instead of uploading inventory without structure.

Drop fields:

- `name`
- `slug`
- `description`
- `starts_at`
- `ends_at`
- `status`
- `featured`
- timestamps

Drop statuses:

- `draft`
- `scheduled`
- `live`
- `ended`

Join model:

- `DropProduct`
- `drop_id`
- `product_id`

Associations:

- `Drop has_many :drop_products`
- `Drop has_many :products, through: :drop_products`
- `Product has_many :drop_products`
- `Product has_many :drops, through: :drop_products`

Drop page behavior:

- Before start time: show countdown.
- During live window: show products in the drop.
- After end time: show ended state.
- Admin can create, schedule, start, end, and feature drops.
- Admin can assign and remove products from drops.

Example drops:

- Friday Night Gown Gala Drop.
- Glamour Wears Vintage Gown Drop.
- Weekend Rare Finds Drop.
- The Curated Gent Drop.
- Cultural Textile Drop.
- Sunday Best Gown Drop.

## 11. Cart System

The MVP cart will be session-based, with code structured so database carts can be added later.

Cart requirements:

- Add product to cart.
- Remove product from cart.
- Show cart total.
- Prevent adding sold-out products.
- Prevent adding reserved products.
- Prevent adding unpublished products.
- Keep quantity at `1` for one-of-one thrift items.
- Do not allow increments beyond available quantity.

Cart validation should happen both when adding an item and again when starting checkout.

## 12. Checkout System

Checkout will enforce inventory protection before payment starts.

Checkout flow:

1. Customer adds product to cart.
2. Customer opens checkout.
3. System checks that all cart products are available and published.
4. System reserves products for 15 minutes.
5. Customer enters name, email, phone, and delivery or pickup choice.
6. System creates an order with pending payment status.
7. System initializes Paystack payment.
8. Customer pays through Paystack.
9. Server verifies payment.
10. If successful, order becomes paid and products become sold out.
11. If failed or expired, products return to available.
12. Customer sees confirmation page.
13. Admin sees order in the dashboard.

Reservation rules:

- Checkout start sets product status to `reserved`.
- `reserved_until` is set to 15 minutes from checkout start.
- Successful payment sets product status to `sold_out`, quantity to `0`, and clears `reserved_until`.
- Failed payment returns product to `available`.
- Expired reservations are released by a background job.

## 13. Order System

Order fields:

- `user_id`
- `order_number`
- `customer_name`
- `customer_email`
- `customer_phone`
- `total_amount`
- `delivery_method`
- `delivery_address`
- `pickup_code`
- `payment_status`
- `order_status`
- timestamps

Delivery methods:

- `pickup`
- `delivery`

Payment statuses:

- `pending`
- `paid`
- `failed`
- `refunded`

Order statuses:

- `pending_payment`
- `processing`
- `ready_for_pickup`
- `out_for_delivery`
- `completed`
- `cancelled`

Order item fields:

- `order_id`
- `product_id`
- `product_name`
- `product_price`
- `quantity`

Important order rule:

Order items must store product name and price at purchase time so old orders remain accurate if product records change later.

Pickup behavior:

- Pickup orders receive a code like `GLAD-4729`.
- Confirmation page shows pickup instructions.
- Admin can mark pickup orders as ready for pickup and completed.

## 14. Payment System

The first payment gateway will be Paystack.

Payment fields:

- `order_id`
- `gateway`
- `reference`
- `amount`
- `status`
- `paid_at`
- `raw_response`
- timestamps

Payment flow:

1. Create order as `pending_payment`.
2. Create Paystack transaction reference.
3. Redirect customer to Paystack payment page.
4. Handle Paystack callback.
5. Verify payment server-side.
6. On success, set payment as successful, order as paid, order status as processing, and products as sold out.
7. On failure, set payment as failed, order as failed, and reserved products back to available.

Payment security:

- Do not hardcode API keys.
- Use Rails credentials or environment variables.
- Verify payments server-side.
- Include a Paystack webhook endpoint.
- Verify webhook signatures where supported.
- Never trust frontend-submitted totals or product prices.

## 15. Inventory Protection

Inventory safety is the most important business rule in this project.

Product lifecycle:

`Available -> Reserved -> Sold Out`

Checkout reservation:

- Product becomes `reserved` for 15 minutes.
- Other customers cannot add or buy it while reserved.
- If payment succeeds, product becomes `sold_out`.
- If payment fails or expires, product returns to `available`.

In-store sales:

- Admin can immediately mark a product as `sold_out`.
- Marking sold in-store sets quantity to `0` and clears reservation data.

Expired reservations:

- A background job finds products where `status = reserved` and `reserved_until < current time`.
- It changes those products back to `available`.
- It clears `reserved_until`.

## 16. Admin Dashboard

The admin dashboard will be custom-built.

Admin roles:

- `staff`
- `admin`
- `super_admin`

Dashboard sections:

- Dashboard overview.
- Product management.
- Category management.
- Drop management.
- Order management.
- VIP signup management.
- Store settings.
- Basic reports.

Dashboard overview metrics:

- Total sales.
- Total orders.
- Pending orders.
- Available products.
- Reserved products.
- Sold-out products.
- Pending pickup orders.
- Pending delivery orders.
- Glamour Wears Club signups.
- Latest drop performance.
- Recent orders.

Product management:

- Add, edit, and delete products.
- Upload multiple images.
- Upload product video.
- Set price, category, size, color, material, condition, and measurements.
- Set pickup and delivery availability.
- Publish or unpublish products.
- Feature products.
- Mark products available, reserved, or sold out.
- Assign products to drops.

Drop management:

- Create and edit drops.
- Schedule drops.
- Start or end drops.
- Add or remove products.
- Feature a drop on the homepage.

Order management:

- View all orders.
- Search orders.
- Filter by payment and order status.
- View order details.
- Update order status.
- Mark pickup as ready.
- Mark order as completed.
- Cancel order.
- View customer details.

VIP signup management:

- View Glamour Wears Club signups.
- Search signups.
- Filter by preferred category.
- Export CSV leads.

Store settings:

- Store name.
- Store address.
- Phone number.
- WhatsApp number.
- Opening hours.
- Google Maps link.
- Instagram link.
- TikTok link.
- Pickup instructions.
- Delivery instructions.
- Marketing pixel IDs or placeholders.

## 17. Authentication And Authorization

Authentication will use Devise.

User fields:

- `name`
- `email`
- `phone`
- `encrypted_password`
- `role`

Roles:

- `customer`
- `staff`
- `admin`
- `super_admin`

Authorization will use Pundit.

Access rules:

- Customers can browse, shop, checkout, and view their own orders.
- Staff can manage products and orders.
- Admin can manage products, categories, drops, orders, VIP signups, and settings.
- Super admin can manage everything, including admin users.
- Normal customers must not access admin pages.

## 18. Glamour Wears Club

Glamour Wears Club is the public lead capture system.

Signup fields:

- `name`
- `email`
- `phone`
- `preferred_category`
- `discount_code`
- timestamps

Public offer:

`Join the Glamour Wears Club and get 15% off your first gown.`

Preferred category options:

- Women's Gowns.
- Men's Clothing.
- Headties.
- Unsewn Materials.
- All Drops.

After signup:

- Generate a simple discount code.
- Store the lead.
- Show success message.
- Make the lead visible in the admin dashboard.

## 19. Marketing And Social Features

The platform should directly support the launch campaign.

Marketing features:

- WhatsApp floating button.
- Glamour Wears Club signup.
- Drop countdown timers.
- Product drop landing pages.
- Instagram/TikTok bio links page.
- Google Maps store link.
- QR-code-friendly styling resources page.
- Meta Pixel placeholder.
- TikTok Pixel placeholder.
- Google Analytics placeholder.

Tracking events to support:

- `PageView`
- `ViewContent`
- `AddToCart`
- `InitiateCheckout`
- `Purchase`
- `Lead`

Pixel IDs must not be hardcoded. They should come from environment variables or store settings.

## 20. Static And Support Pages

Visit Store page:

- Store address.
- Google Maps button.
- Opening hours.
- Phone number.
- WhatsApp number.
- Local pickup explanation.
- "Glamour Wears Sent Me" launch phrase section.
- Store photo placeholder.

Social Bio Links page:

- Shop the Latest Glamour Wears Drop.
- Visit Our Store.
- Join the Glamour Wears Club.
- Shipping & Pickup Policy.
- Styling Resources.
- Contact on WhatsApp.

Styling Resources page:

- Headtie styling guide.
- Unsewn material styling guide.
- Fabric care tips.
- Product category links.
- WhatsApp styling support CTA.

Shipping & Pickup Policy:

- Delivery explanation.
- Local pickup explanation.
- Pickup code explanation.
- Pickup time expectations.
- Customer support process.

Return/Exchange Policy:

- Explain that thrift items are unique.
- Explain condition notes.
- Explain exchange terms.
- Explain no-return or limited-return terms in a customer-friendly way.

Contact page:

- Phone.
- WhatsApp.
- Instagram.
- TikTok.
- Store address.
- Basic support copy.

## 21. SEO Requirements

The app should include:

- Dynamic page titles.
- Meta descriptions.
- Product slugs.
- Category slugs.
- Drop slugs.
- Open Graph image support.
- Clean URLs.
- Sitemap structure if time allows.

## 22. Suggested Routes

The application should use a clean route structure like:

```ruby
Rails.application.routes.draw do
  root "storefront/home#index"

  devise_for :users

  namespace :storefront, path: "" do
    get "shop", to: "products#index"
    get "products/:slug", to: "products#show", as: :product
    get "categories/:slug", to: "categories#show", as: :category
    get "drops", to: "drops#index"
    get "drops/:slug", to: "drops#show", as: :drop
    get "latest-drop", to: "drops#latest"

    get "cart", to: "carts#show"
    post "cart/add/:product_id", to: "carts#add", as: :add_to_cart
    delete "cart/remove/:product_id", to: "carts#remove", as: :remove_from_cart

    get "checkout", to: "checkouts#new"
    post "checkout", to: "checkouts#create"

    get "orders/:order_number", to: "orders#show", as: :order

    get "glamour-wears-club", to: "vip_signups#new"
    post "glamour-wears-club", to: "vip_signups#create"

    get "visit-store", to: "pages#visit_store"
    get "shipping-and-pickup", to: "pages#shipping_pickup"
    get "returns-policy", to: "pages#returns_policy"
    get "styling-resources", to: "pages#styling_resources"
    get "links", to: "pages#links"
    get "contact", to: "pages#contact"
  end

  namespace :admin do
    root "dashboard#index"
    resources :products
    resources :categories
    resources :drops
    resources :orders
    resources :vip_signups, only: [:index, :show, :destroy]
    resource :settings, only: [:edit, :update]
  end

  namespace :payments do
    post "paystack/initialize", to: "paystack#initialize_payment"
    get "paystack/callback", to: "paystack#callback"
    post "paystack/webhook", to: "paystack#webhook"
  end
end
```

## 23. Service Objects

Complex business logic should be isolated in service objects.

Recommended services:

- `app/services/inventory/reserve_product.rb`
- `app/services/inventory/release_product.rb`
- `app/services/inventory/mark_product_sold.rb`
- `app/services/orders/create_order.rb`
- `app/services/orders/complete_order.rb`
- `app/services/payments/paystack_initialize.rb`
- `app/services/payments/paystack_verify.rb`

Inventory service responsibilities:

- `Inventory::ReserveProduct` checks availability, marks a product reserved, and sets `reserved_until`.
- `Inventory::ReleaseProduct` releases expired reserved products.
- `Inventory::MarkProductSold` marks products sold out, sets quantity to `0`, and clears reservation data.

Order service responsibilities:

- Create orders from backend product records.
- Copy product names and prices into order items.
- Generate pickup codes when needed.
- Keep cart totals and order totals server-controlled.

Payment service responsibilities:

- Initialize Paystack transactions.
- Verify Paystack transactions.
- Normalize gateway responses.
- Update orders, payments, and products safely.

## 24. Background Jobs

Create:

- `ReleaseExpiredReservationsJob`

Job behavior:

- Find reserved products where `reserved_until` is in the past.
- Change them back to `available`.
- Clear `reserved_until`.

The job should run regularly through Sidekiq scheduler, cron, Rails recurring tasks, or Solid Queue recurring jobs depending on the final Rails setup.

## 25. Seed Data

Seed data should include:

- Admin user.
- Store settings.
- Categories.
- Sample products.
- Sample drops.

Default admin:

- Email: `admin@glamourwears.com`
- Password: `password123`

The README must clearly say this password must be changed before production use.

## 26. Testing Breakdown

Tests should cover:

- Product availability logic.
- Product reservation logic.
- Expired reservation release.
- Product sold-out logic.
- Cart add and remove behavior.
- Checkout order creation.
- Payment verification behavior.
- Admin authorization.
- Customer order visibility.
- Basic route coverage for public storefront pages.
- Admin protection for non-admin users.

The project can use Rails default testing or RSpec, depending on what is configured when the Rails app is created.

## 27. Security Breakdown

Security requirements:

- Protect all admin routes.
- Use strong parameters.
- Validate user input.
- Do not expose payment secrets.
- Verify payments server-side.
- Verify Paystack webhook signatures where possible.
- Prevent customers from changing prices from the frontend.
- Use backend product prices when creating orders.
- Block checkout for sold-out, reserved, draft, or unpublished products.
- Prevent normal customers from accessing admin pages.
- Store secrets in Rails credentials or environment variables.

## 28. Deployment Preparation

Deployment documentation should include:

- PostgreSQL production setup.
- Required environment variables.
- Active Storage production storage notes.
- Paystack key setup.
- Meta Pixel, TikTok Pixel, and Google Analytics setup.
- Background job setup.
- Database migration and seed commands.
- Admin login instructions.
- Production password warning.

Possible hosting targets:

- Render.
- Railway.
- Fly.io.
- DigitalOcean.
- VPS.

## 29. README Requirements

The README should include:

- Project overview.
- Tech stack.
- Setup instructions.
- Environment variables.
- Database setup.
- Seed command.
- How to run locally.
- Admin login.
- Payment setup.
- Background job setup.
- Deployment notes.
- Main features.
- Future improvements.

## 30. Development Phases

### Phase 1: Rails Foundation

Build:

- Rails app setup.
- PostgreSQL configuration.
- Tailwind CSS.
- Devise.
- User roles.
- Pundit setup.
- Storefront layout.
- Admin layout.

Deliverable:

- A working Rails foundation with authentication and separate public/admin layouts.

### Phase 2: Product And Category System

Build:

- Product model.
- Category model.
- Active Storage attachments.
- Product enums.
- Admin product CRUD.
- Admin category CRUD.
- Product listing page.
- Product detail page.
- Search and filters if time allows.
- Product status handling.

Deliverable:

- Admin can upload products, and customers can browse product listings and details.

### Phase 3: Digital Drops

Build:

- Drop model.
- DropProduct join model.
- Admin drop management.
- Product assignment to drops.
- Latest Drop page.
- Drop countdown timer.
- Scheduled, live, and ended states.

Deliverable:

- Glamour Wears can run scheduled product drops.

### Phase 4: Cart, Checkout, And Orders

Build:

- Session-based cart.
- Cart add/remove.
- Cart total.
- Checkout form.
- Pickup/delivery choice.
- Order model.
- OrderItem model.
- Pickup code generation.
- Confirmation page.

Deliverable:

- Customers can place orders and choose pickup or delivery.

### Phase 5: Paystack Payments

Build:

- Payment model.
- Paystack initialization service.
- Paystack verification service.
- Payment callback endpoint.
- Payment webhook endpoint.
- Order status updates.
- Sold-out automation after payment success.
- Reservation release after failed payment.

Deliverable:

- Customers can pay online, and products are safely marked sold out after successful payment.

### Phase 6: Inventory Protection

Build:

- Reservation service.
- Release service.
- Mark-sold service.
- `reserved_until` logic.
- Checkout timeout behavior.
- Expired reservation background job.
- Admin mark-sold-in-store action.
- Checkout blocking for unavailable products.

Deliverable:

- Glamour Wears can reduce double-selling risk across online checkout and in-store sales.

### Phase 7: Admin Dashboard

Build:

- Dashboard overview metrics.
- Order management.
- Inventory overview.
- Drop performance summary.
- VIP signup list.
- Store settings page.
- CSV export for VIP leads.

Deliverable:

- Staff can manage the business from the backend.

### Phase 8: Marketing And Launch Tools

Build:

- Meta Pixel placeholder.
- TikTok Pixel placeholder.
- Google Analytics placeholder.
- WhatsApp floating button.
- Glamour Wears Club signup.
- Social bio links page.
- Google Maps link.
- QR-code-friendly styling resources page.

Deliverable:

- The site is ready for social traffic, ads, launch QR codes, and lead capture.

### Phase 9: Testing, Polish, And Deployment

Build:

- Product logic tests.
- Cart and checkout tests.
- Payment behavior tests.
- Authorization tests.
- Responsive UI polish.
- README.
- Deployment guide.

Deliverable:

- A deployable Rails application with documented setup and key business logic covered by tests.

## 31. MVP Features To Build First

The first complete version should include:

- Authentication.
- Admin dashboard.
- Product upload.
- Product categories.
- Product detail page.
- Latest drop page.
- Cart.
- Checkout.
- Paystack payment.
- Pickup/delivery option.
- Inventory reservation.
- Sold-out automation.
- Glamour Wears Club signup.
- WhatsApp button.
- Meta Pixel placeholder.
- Google Analytics placeholder.
- Deployment documentation.

## 32. Later Features

These should be left for a later version:

- Wishlist.
- Product reviews.
- Loyalty points.
- Referral system.
- AI styling suggestions.
- Mobile app.
- Multi-branch inventory.
- Advanced POS system.
- Abandoned cart email or WhatsApp automation.

## 33. Current Workspace State

At the time this breakdown was written, the workspace contains:

- `plan.md`
- `prompt.md`
- `breakdown.md`

There is not yet a Rails application or git repository in this workspace. The next real implementation step is to initialize the Rails app and begin Phase 1.

## 34. Definition Of Done

The build is complete when Glamour Wears has:

- A working public storefront.
- Product browsing and product details.
- Category pages.
- Digital drops.
- Cart and checkout.
- Paystack payment integration.
- Pickup and delivery options.
- Inventory reservation.
- Sold-out automation.
- Admin dashboard.
- Product management.
- Order management.
- Drop management.
- Glamour Wears Club lead capture.
- Store settings.
- Social bio links page.
- Policy pages.
- Marketing tracking placeholders.
- Responsive mobile-first UI.
- Seed data.
- README.
- Tests for the most important business logic.

The key outcome is a simple, clean, reliable Rails-powered operating system for Glamour Wears' online sales, physical-store traffic, product drops, and marketing campaigns.


