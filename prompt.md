You are a senior full-stack Ruby on Rails engineer.

Build a complete custom e-commerce platform for a thrift store brand called:

GLAMOUR WEARS

PROJECT GOAL

Create a production-ready Ruby on Rails web application that serves as the digital backbone of Glamour Wears' marketing and sales operation.

Glamour Wears is a curated thrift fashion business that sells women's gowns, men's clothing, headties, and unsewn materials. The website must support online shopping, product drops, physical store traffic, local pickup, VIP lead capture, payment processing, and inventory control.

This is not just a brochure website. It is a thrift commerce platform.

CORE BUSINESS OBJECTIVES

The platform must:

1. Allow customers to browse and buy thrift products online.
2. Support scheduled digital product drops.
3. Prevent double-selling of one-of-one thrift items.
4. Allow customers to choose delivery or in-store pickup.
5. Allow the admin to mark products as sold in-store.
6. Capture leads through the Glamour Wears Club.
7. Support social media traffic from Instagram and TikTok.
8. Include a structured social bio links page.
9. Support marketing tracking through Meta Pixel, TikTok Pixel, and Google Analytics placeholders.
10. Provide a clean admin dashboard for managing products, orders, drops, customers, VIP signups, and store settings.

TECH STACK

Use the following stack:

* Ruby on Rails
* PostgreSQL
* Rails views with Hotwire/Turbo
* Tailwind CSS
* Devise for authentication
* Pundit for authorization
* Active Storage for product images and videos
* Paystack payment integration, with a structure that can later support Flutterwave
* Sidekiq and Redis for background jobs, or Rails Solid Queue if the Rails version supports it
* Custom admin dashboard
* Responsive mobile-first UI

Do not use Shopify, WooCommerce, WordPress, or any external e-commerce CMS. Build the platform from scratch in Rails.

BRAND DIRECTION

Brand name: Glamour Wears

Suggested tagline:

Curated Thrift. Rare Finds. Fresh Drops.

Design direction:

* Premium thrift boutique feel
* Warm cream background
* Brown/taupe accent colors
* Clean product photography layout
* Elegant but simple typography
* Mobile-first product grid
* Strong call-to-action buttons
* Drop countdown sections
* Product scarcity labels such as "Only 1 Available"
* Clear sold-out states

MAIN PRODUCT CATEGORIES

Seed the following categories:

1. Women's Gowns
2. Men's Clothing
3. Headties
4. Unsewn Materials
5. New Arrivals
6. Latest Drop
7. Sold Out
8. Coming Soon

Women's gowns should be treated as the main product focus in the UI because they make up the largest stock category.

PUBLIC WEBSITE PAGES

Build these public-facing pages:

1. Home page
2. Shop page
3. Latest Drop page
4. Product details page
5. Category pages
6. Drops index page
7. Individual drop page
8. Coming Soon Drops page
9. Sold Archive page
10. Visit Our Store page
11. Glamour Wears Club signup page
12. Styling Resources page
13. Shipping & Pickup Policy page
14. Return/Exchange Policy page
15. Contact page
16. Social Bio Links page

HOMEPAGE REQUIREMENTS

The homepage should include:

Hero section:

* Headline: Discover Rare Thrift Finds at Glamour Wears
* Subtext: Shop curated gowns, men's fashion, headties, and unsewn materials - available online and in-store.
* Buttons:

  * Shop Latest Drop
  * Visit Our Store

Sections:

* Latest Drop preview
* Women's Gowns feature section
* Men's Clothing feature section
* Headties feature section
* Unsewn Materials feature section
* Glamour Wears Club signup section
* Store visit section with Google Maps CTA
* Instagram/TikTok preview placeholder
* Trust and policy summary section

PRODUCT SYSTEM

Create a complete product management system.

Each product must have:

* name
* slug
* description
* price
* category_id
* size
* color
* material
* condition
* measurements
* sku
* quantity
* status
* pickup_available
* delivery_available
* featured
* published
* reserved_until
* created_at
* updated_at

Product statuses:

* draft
* available
* reserved
* sold_out

Use Rails enums for product status.

Use Active Storage:

* has_many_attached :images
* has_one_attached :video

Important product rules:

* Most thrift products are one-of-one, so quantity should default to 1.
* A sold-out product must not be added to cart.
* A reserved product must not be purchased by another customer.
* If a product is sold online, it must automatically become sold_out.
* If a product is sold in-store, admin must be able to manually mark it as sold_out.

PRODUCT DETAIL PAGE REQUIREMENTS

Each product page must show:

* Product images
* Product video if available
* Product name
* Price
* Category
* Size
* Color
* Material
* Condition
* Measurements
* Availability status
* Pickup availability
* Delivery availability
* "Only 1 Available" label when quantity is 1
* Add to cart button
* WhatsApp support button
* Related products from the same category
* Sold-out state if unavailable

DIGITAL DROP SYSTEM

Build a drop management system for scheduled product releases.

Drop fields:

* name
* slug
* description
* starts_at
* ends_at
* status
* featured
* created_at
* updated_at

Drop statuses:

* draft
* scheduled
* live
* ended

Create a join table:

DropProduct

* drop_id
* product_id

Associations:

* Drop has_many :drop_products
* Drop has_many :products, through: :drop_products
* Product has_many :drop_products
* Product has_many :drops, through: :drop_products

Example drop names:

* Friday Night Gown Gala Drop
* Glamour Wears Vintage Gown Drop
* Weekend Rare Finds Drop
* The Curated Gent Drop
* Cultural Textile Drop
* Sunday Best Gown Drop

Drop page logic:

* If the drop has not started, show a countdown timer.
* If the drop is live, show the products in that drop.
* If the drop has ended, show an ended state.
* Allow admin to assign and remove products from drops.
* Allow admin to feature one drop on the homepage.

CART SYSTEM

Build a cart system.

For the MVP, a session-based cart is acceptable. However, structure the code in a way that database carts can be added later.

Cart requirements:

* Add product to cart
* Remove product from cart
* Show cart total
* Prevent adding sold_out or reserved products
* Prevent adding unpublished products
* Quantity should default to 1 for thrift items
* If product quantity is 1, do not allow quantity increments beyond 1

CHECKOUT SYSTEM

Build a checkout system with strict inventory protection.

Checkout flow:

1. Customer adds product to cart.
2. Customer opens checkout.
3. System confirms all cart items are available.
4. System reserves products for 15 minutes.
5. Customer enters name, email, phone, and delivery/pickup choice.
6. Customer chooses:

   * Delivery
   * In-store pickup
7. System creates an order with pending payment status.
8. System initializes Paystack payment.
9. Customer pays.
10. Payment is verified.
11. Order becomes paid.
12. Products become sold_out.
13. Customer sees confirmation page.
14. Admin sees order in dashboard.

Reservation logic:

* When checkout starts, products become reserved.
* reserved_until should be set to 15 minutes from the current time.
* If payment succeeds, products become sold_out.
* If payment fails, products return to available.
* If checkout expires, products return to available.
* Add a background job to release expired reservations.

ORDER SYSTEM

Create an Order model with:

* user_id
* order_number
* customer_name
* customer_email
* customer_phone
* total_amount
* delivery_method
* delivery_address
* pickup_code
* payment_status
* order_status
* created_at
* updated_at

Delivery methods:

* pickup
* delivery

Payment statuses:

* pending
* paid
* failed
* refunded

Order statuses:

* pending_payment
* processing
* ready_for_pickup
* out_for_delivery
* completed
* cancelled

Create OrderItem model with:

* order_id
* product_id
* product_name
* product_price
* quantity

Important:

Store product_name and product_price inside OrderItem so old orders remain accurate even if the product changes later.

Pickup requirements:

* If customer chooses pickup, generate a pickup code like GLAD-4729.
* Show pickup instructions on the confirmation page.
* Admin should be able to mark pickup orders as ready_for_pickup and completed.

PAYMENT SYSTEM

Integrate Paystack.

Create Payment model:

* order_id
* gateway
* reference
* amount
* status
* paid_at
* raw_response
* created_at
* updated_at

Payment flow:

1. Create order as pending_payment.
2. Create Paystack transaction reference.
3. Redirect customer to Paystack payment page.
4. Handle Paystack callback.
5. Verify payment server-side.
6. If payment succeeds:

   * payment.status = successful
   * order.payment_status = paid
   * order.order_status = processing
   * product.status = sold_out
   * product.quantity = 0
7. If payment fails:

   * payment.status = failed
   * order.payment_status = failed
   * reserved products return to available.

Security:

* Do not hardcode API keys.
* Use Rails credentials or environment variables.
* Include webhook endpoint for Paystack.
* Verify webhook signatures if available.
* Ensure payment verification happens server-side.

ADMIN DASHBOARD

Build a custom admin dashboard.

Admin roles:

* staff
* admin
* super_admin

Admin dashboard sections:

1. Dashboard overview
2. Product management
3. Category management
4. Drop management
5. Order management
6. VIP signup management
7. Store settings
8. Basic reports

Dashboard overview should show:

* Total sales
* Total orders
* Pending orders
* Available products
* Reserved products
* Sold-out products
* Pending pickup orders
* Pending delivery orders
* Glamour Wears Club signups
* Latest drop performance
* Recent orders

Product management:

Admin can:

* Add product
* Edit product
* Delete product
* Upload multiple images
* Upload product video
* Set price
* Set category
* Set size, color, material, condition, and measurements
* Set pickup availability
* Set delivery availability
* Publish/unpublish product
* Set product as featured
* Mark product as available
* Mark product as reserved
* Mark product as sold_out
* Assign product to drop

Drop management:

Admin can:

* Create drop
* Edit drop
* Schedule drop
* Start drop
* End drop
* Add products to drop
* Remove products from drop
* Feature drop on homepage

Order management:

Admin can:

* View all orders
* Search orders
* Filter by payment_status and order_status
* View order details
* Update order status
* Mark pickup as ready
* Mark order as completed
* Cancel order
* View customer details

VIP signup management:

Admin can:

* View all Glamour Wears Club signups
* Search signups
* Filter by preferred category
* Export CSV of leads

Store settings:

Admin can update:

* Store name
* Store address
* Phone number
* WhatsApp number
* Opening hours
* Google Maps link
* Instagram link
* TikTok link
* Pickup instructions
* Delivery instructions

USER AUTHENTICATION AND AUTHORIZATION

Use Devise for authentication.

User fields:

* name
* email
* phone
* encrypted_password
* role

Roles:

* customer
* staff
* admin
* super_admin

Rules:

* Customers can browse, shop, checkout, and view their own orders.
* Staff can manage products and orders.
* Admin can manage products, categories, drops, orders, VIP signups, and settings.
* Super admin can manage everything, including admin users.
* Use Pundit policies to protect admin routes.

GLAMOUR WEARS CLUB

Build a lead capture system publicly called Glamour Wears Club.

VipSignup fields:

* name
* email
* phone
* preferred_category
* discount_code
* created_at
* updated_at

Public copy:

Join the Glamour Wears Club and get 15% off your first gown.

Preferred category options:

* Women's Gowns
* Men's Clothing
* Headties
* Unsewn Materials
* All Drops

After signup:

* Show success message.
* Generate simple discount code.
* Store signup in database.
* Make signups visible in admin dashboard.

SOCIAL BIO LINKS PAGE

Create a page at:

/links

This page should be mobile-first and optimized for Instagram/TikTok bio traffic.

It should include buttons:

* Shop the Latest Glamour Wears Drop
* Visit Our Store
* Join the Glamour Wears Club
* Shipping & Pickup Policy
* Styling Resources
* Contact on WhatsApp

VISIT STORE PAGE

Create a page at:

/visit-store

It should include:

* Store address
* Google Maps button
* Opening hours
* Phone number
* WhatsApp number
* Local pickup explanation
* "Glamour Wears Sent Me" launch phrase section
* Store photo placeholder

STYLING RESOURCES PAGE

Create a page at:

/styling-resources

This page should support QR codes placed around the physical store.

It should include:

* Headtie styling guide section
* Unsewn material styling guide section
* Fabric care tips
* Product category links
* WhatsApp styling support CTA

POLICY PAGES

Create pages for:

Shipping & Pickup Policy:

* Explain delivery
* Explain local pickup
* Explain pickup code
* Explain pickup time
* Explain customer support process

Return/Exchange Policy:

* Explain that thrift items are unique
* Explain product condition notes
* Explain exchange terms
* Explain no-return or limited-return policy in a customer-friendly way

MARKETING TRACKING

Add placeholders for:

* Meta Pixel
* TikTok Pixel
* Google Analytics

Track these events where possible:

* PageView
* ViewContent
* AddToCart
* InitiateCheckout
* Purchase
* Lead

Do not hardcode pixel IDs. Store them in environment variables or store settings.

SEO REQUIREMENTS

Add basic SEO:

* Dynamic page titles
* Meta descriptions
* Product slugs
* Category slugs
* Drop slugs
* Open Graph image support
* Sitemap structure if possible
* Clean URLs

RESPONSIVE DESIGN REQUIREMENTS

The website must be fully responsive.

Design for:

* Mobile
* Tablet
* Desktop

The mobile version is very important because most traffic will likely come from Instagram, TikTok, and WhatsApp.

RAILS ROUTES

Use a clean route structure similar to this:

Rails.application.routes.draw do
root "storefront/home#index"

devise_for :users

namespace :storefront, path: "" do
get "shop", to: "products#index"
get "products/:slug", to: "products#show", as: :product
get "categories/:slug", to: "categories#show", as: :category

```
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
```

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

SERVICE OBJECTS

Create service objects for complex logic.

Recommended services:

app/services/inventory/reserve_product.rb
app/services/inventory/release_product.rb
app/services/inventory/mark_product_sold.rb
app/services/orders/create_order.rb
app/services/orders/complete_order.rb
app/services/payments/paystack_initialize.rb
app/services/payments/paystack_verify.rb

Inventory::ReserveProduct should:

* Check product is available.
* Set status to reserved.
* Set reserved_until to 15 minutes from now.

Inventory::ReleaseProduct should:

* Check if product is reserved.
* Check if reserved_until has expired.
* Return product to available.

Inventory::MarkProductSold should:

* Set product status to sold_out.
* Set quantity to 0.
* Clear reserved_until.

BACKGROUND JOBS

Create a job:

ReleaseExpiredReservationsJob

It should:

* Find reserved products where reserved_until is in the past.
* Set them back to available.
* Clear reserved_until.

Run this job regularly using Sidekiq scheduler, cron, or Rails recurring tasks depending on setup.

SEED DATA

Create seed data for:

* Admin user
* Store settings
* Categories
* Sample products
* Sample drops

Default admin:

email: [admin@glamourwears.com](mailto:admin@glamourwears.com)
password: password123

Make it clear in the README that this password should be changed immediately in production.

TESTING REQUIREMENTS

Add tests for:

* Product availability logic
* Product reservation logic
* Expired reservation release
* Product sold-out logic
* Cart add/remove
* Checkout order creation
* Payment verification behavior
* Admin authorization
* Customer order visibility

Use Rails default testing or RSpec, whichever is already configured.

SECURITY REQUIREMENTS

* Protect admin routes.
* Validate user input.
* Do not expose payment secrets.
* Verify payments server-side.
* Use strong parameters.
* Prevent customers from modifying prices from the frontend.
* Store order prices from the backend product records only.
* Prevent checkout for sold_out, reserved, draft, or unpublished products.
* Do not allow normal customers to access admin pages.

DEPLOYMENT REQUIREMENTS

Prepare the app for deployment.

Include:

* PostgreSQL production config
* Environment variable documentation
* Active Storage production storage notes
* Paystack keys setup
* Meta/TikTok/Google Analytics environment variables
* Background job setup
* README deployment guide

README REQUIREMENTS

Create a comprehensive README with:

1. Project overview
2. Tech stack
3. Setup instructions
4. Environment variables
5. Database setup
6. Seed command
7. How to run locally
8. Admin login
9. Payment setup
10. Background job setup
11. Deployment notes
12. Main features
13. Future improvements

DEVELOPMENT APPROACH

Build the app in clear phases.

Phase 1:

* Rails setup
* PostgreSQL
* Tailwind
* Devise
* Roles
* Storefront and admin layouts

Phase 2:

* Product model
* Category model
* Active Storage images
* Admin product CRUD
* Product listing
* Product details page

Phase 3:

* Drop model
* DropProduct join table
* Admin drop management
* Latest drop page
* Countdown timer

Phase 4:

* Cart
* Checkout
* Orders
* Order items
* Pickup/delivery selection

Phase 5:

* Paystack integration
* Payment verification
* Payment callback
* Payment webhook
* Sold-out automation

Phase 6:

* Inventory reservation
* Release expired reservations job
* Admin mark-sold-in-store button

Phase 7:

* Admin dashboard
* Reports
* Store settings
* VIP signups

Phase 8:

* Marketing tools
* Social bio links page
* Meta Pixel placeholder
* TikTok Pixel placeholder
* Google Analytics placeholder
* WhatsApp CTA
* QR-code-friendly styling resources page

Phase 9:

* Testing
* Security review
* Responsive design polish
* Deployment preparation

FINAL EXPECTED OUTPUT

At the end, deliver a fully working Ruby on Rails application for Glamour Wears with:

* Public storefront
* Product browsing
* Product details
* Category pages
* Digital drops
* Cart
* Checkout
* Paystack payment integration
* Delivery/pickup option
* Inventory reservation
* Sold-out automation
* Admin dashboard
* Product management
* Order management
* Drop management
* VIP lead capture
* Store settings
* Social bio links page
* Policy pages
* Marketing tracking placeholders
* Responsive UI
* Seed data
* README
* Tests

Build clean, maintainable, production-ready Rails code. Prioritize correct business logic, inventory safety, payment security, and a polished mobile-first customer experience.


