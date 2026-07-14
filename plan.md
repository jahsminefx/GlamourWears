Glamour Wears Website Build Plan - Ruby on Rails
1. Project Goal

Build a custom Ruby on Rails website for Glamour Wears that serves as the digital backbone of the business.

The website should help Glamour Wears:

Sell thrift items online
Promote scheduled product drops
Drive customers to the physical store
Capture leads through email/WhatsApp
Prevent double-selling of one-of-one thrift items
Support Instagram, TikTok, and paid ads
Manage inventory, orders, and customers from an admin dashboard

This should not be built as a simple brochure website. It should be a full thrift e-commerce and digital drop platform.

2. Recommended Rails Stack
Area	Recommended Tool
Backend	Ruby on Rails
Database	PostgreSQL
Frontend	Rails Views + Hotwire/Turbo
Styling	Tailwind CSS
Authentication	Devise
Authorization	Pundit
Image Upload	Active Storage
Image Storage	Cloudinary or AWS S3
Payments	Paystack or Flutterwave
Background Jobs	Sidekiq + Redis
Admin Dashboard	Custom Rails Admin
Analytics	Meta Pixel, TikTok Pixel, Google Analytics
Hosting	Render, Railway, Fly.io, DigitalOcean, or VPS

Best stack for this project:

Rails + PostgreSQL + Tailwind CSS + Hotwire + Active Storage + Paystack

3. Brand Direction for Glamour Wears
Brand Name

Use:

Glamour Wears

Possible tagline options:

Curated Thrift. Rare Finds. Fresh Drops.
Premium Thrift Finds for Everyday Style.
Where Affordable Fashion Meets Curated Style.
Your Home for Elegant Thrift Finds.

Brand Positioning

Glamour Wears should feel like a premium thrift boutique, not a random second-hand clothing store.

The website should present the brand as:

Stylish
Affordable
Curated
Trustworthy
Modern
Social-media friendly
Scarcity-driven through product drops

The design should follow the warm, simple, boutique-style tone already shown in the PDF.

4. Main Website Pages
Public Storefront Pages
Page	Purpose
Home	Introduce Glamour Wears and direct users to shop or visit store
Shop	Browse all available products
Latest Drop	Main page for current product release
Product Details	Show full product information
Women's Gowns	Main category page
Men's Clothing	Secondary category page
Headties	Category page with styling support
Unsewn Materials	Category page with texture/fabric details
Coming Soon Drops	Build anticipation before releases
Sold Archive	Show previously sold items and create FOMO
Visit Our Store	Address, map, hours, pickup info
Glamour Wears Club	VIP email/WhatsApp signup
Styling Resources	Headtie/fabric styling guides
Shipping & Pickup Policy	Explain delivery and click-and-collect
Return/Exchange Policy	Explain thrift-specific policies
Contact	WhatsApp, phone, social links
Social Bio Links Page	One page for Instagram/TikTok bio traffic

The marketing plan places strong emphasis on sending social media visitors to a structured funnel: shop the latest curated drop, visit the store, or check shipping/policies .

5. Homepage Structure

The homepage should be built like this:

Hero Section

Headline:

Discover Rare Thrift Finds at Glamour Wears

Subtext:

Shop curated gowns, men's fashion, headties, and unsewn materials - available online and in-store.

Buttons:

Shop Latest Drop
Visit Our Store

Featured Sections

The homepage should highlight:

Latest Drop
Women's Gowns
Men's Clothing
Headties
Unsewn Materials
Glamour Wears Club signup
Store visit section
Instagram/TikTok preview
Customer trust section

Since the current stock allocation focuses heavily on women's gowns, the homepage and ads should prioritize gowns first. The plan shows women's gowns at 80%, men's clothing at 10%, headties at 5%, and unsewn materials at 5% .

6. Product Categories

Start with these categories:

Women's Gowns
Men's Clothing
Headties
Unsewn Materials
New Arrivals
Latest Drop
Sold Out
Coming Soon

Women's gowns should receive the biggest space on the website because they are the strongest product category.

7. Core Rails Models
User

For customers, staff, admins, and super admins.

User
- name
- email
- phone
- encrypted_password
- role

Roles:

customer
staff
admin
super_admin
Category
Category
- name
- slug
- description
Product
Product
- name
- slug
- description
- price
- category_id
- size
- color
- material
- condition
- measurements
- sku
- quantity
- status
- pickup_available
- delivery_available
- featured
- published
- reserved_until

Product statuses:

draft
available
reserved
sold_out

Use Active Storage:

has_many_attached :images
has_one_attached :video
Drop

For scheduled product releases.

Drop
- name
- slug
- description
- starts_at
- ends_at
- status
- featured

Drop statuses:

draft
scheduled
live
ended

Example Glamour Wears drop names:

Friday Night Gown Gala Drop
Glamour Wears Vintage Gown Drop
Weekend Rare Finds Drop
The Curated Gent Drop
Cultural Textile Drop
Sunday Best Gown Drop

The plan recommends releasing thrift inventory through episodic drops instead of trickling items one by one .

DropProduct
DropProduct
- drop_id
- product_id
Cart

For MVP, use a session-based cart first.

Later, you can create database carts:

Cart
- user_id
- session_id
- status
CartItem
- cart_id
- product_id
- quantity
- price
Order
Order
- user_id
- order_number
- customer_name
- customer_email
- customer_phone
- total_amount
- delivery_method
- delivery_address
- pickup_code
- payment_status
- order_status

Delivery methods:

pickup
delivery

Payment statuses:

pending
paid
failed
refunded

Order statuses:

pending_payment
processing
ready_for_pickup
out_for_delivery
completed
cancelled
OrderItem
OrderItem
- order_id
- product_id
- product_name
- product_price
- quantity
Payment
Payment
- order_id
- gateway
- reference
- amount
- status
- paid_at
- raw_response
VipSignup

Rename this publicly as Glamour Wears Club.

VipSignup
- name
- email
- phone
- preferred_category
- discount_code

Example offer:

Join the Glamour Wears Club and get 15% off your first gown.

This replaces the old "MAMA JJ Club" language in the original plan.

StoreSetting
StoreSetting
- store_name
- address
- phone
- whatsapp
- opening_hours
- google_maps_link
- instagram_link
- tiktok_link
8. Important Business Logic
Prevent Double-Selling

This is one of the most important parts of the whole website.

Because thrift products are usually one-of-one, the system must prevent a product from being sold online and in-store at the same time. The plan specifically warns against double-selling one-of-a-kind thrift items and recommends real-time synchronization between physical and online sales .

Product status flow:

Available -> Reserved -> Sold Out

When a customer starts checkout:

Product becomes Reserved for 15 minutes

When payment succeeds:

Product becomes Sold Out

When payment fails or times out:

Product returns to Available

When staff sells an item in-store:

Admin marks product as Sold Out immediately
9. Checkout Flow

The checkout process should work like this:

Customer browses product.
Customer adds product to cart.
System checks if product is available.
Customer starts checkout.
Product becomes reserved.
Customer chooses delivery or pickup.
Customer pays using Paystack or Flutterwave.
System verifies payment.
Order becomes paid.
Product becomes sold out.
Customer receives confirmation.
Admin processes delivery or pickup.

For pickup orders, generate a pickup code like:

GLAD-4729
10. Admin Dashboard

The admin dashboard should allow Glamour Wears staff to manage everything.

Dashboard Overview

Show:

Total sales
Total orders
Available products
Reserved products
Sold-out products
Pending pickup orders
Pending delivery orders
VIP signups
Latest drop performance
Low stock / sold-out summary

Product Management

Admin can:

Add product
Edit product
Upload images
Add video
Set price
Set category
Set size and measurements
Mark as available
Mark as reserved
Mark as sold out
Assign product to a drop

Drop Management

Admin can:

Create drop
Schedule drop
Add products to drop
Publish drop
End drop
Show countdown
Feature drop on homepage

Order Management

Admin can:

View orders
Confirm payment status
Update delivery status
Mark pickup as ready
Mark order as completed
Cancel order
View customer details

Marketing Management

Admin can:

View Glamour Wears Club signups
Export WhatsApp/email leads
Edit homepage banners
Update social links
Update store address
Update pickup instructions

11. Marketing Features

The website should support the marketing campaign directly.

Add:

Meta Pixel
TikTok Pixel
Google Analytics
WhatsApp floating button
Glamour Wears Club signup form
Countdown timer
Product drop landing pages
Instagram/TikTok bio link page
Google Maps store link
QR-code destination pages
Abandoned cart email/WhatsApp reminder later

The plan recommends installing Meta Pixel from day one because paid traffic will be a key driver for customer acquisition .

12. Updated Brand Language

Replace all old brand text with Glamour Wears.

Old Name/Copy	New Glamour Wears Version
MAMA JJ	Glamour Wears
MAMA JJ Thrift Powerhouse	Glamour Wears
MAMA JJ Club	Glamour Wears Club
MAMA JJ Sent Me	Glamour Wears Sent Me
Shop the MAMA JJ Drop	Shop the Glamour Wears Drop
Prepared for MAMA JJ Management	Prepared for Glamour Wears Management

Launch phrase:

"Glamour Wears Sent Me"

VIP offer:

"Join the Glamour Wears Club and get 15% off your first gown."

Hero copy:

"Curated thrift fashion for stylish everyday living."

CTA:

"Shop the Latest Glamour Wears Drop."

13. Rails Routes

Suggested route structure:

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
14. Development Phases
Phase 1: Project Setup

Duration: 1-2 days

Set up Rails app
Configure PostgreSQL
Install Tailwind CSS
Install Devise
Set up roles
Create storefront layout
Create admin layout
Set up GitHub repository

Deliverable:

Working Rails foundation for Glamour Wears.

Phase 2: Product & Category System

Duration: 4-5 days

Build product model
Build category model
Add image uploads
Build admin product CRUD
Build product listing page
Build product detail page
Add search and filters
Add product statuses

Deliverable:

Admin can upload products, and customers can browse them.

Phase 3: Digital Drop System

Duration: 3-4 days

Create drop model
Create drop-product relationship
Build admin drop management
Assign products to drops
Build latest drop page
Add countdown timer
Add scheduled/live/ended states

Deliverable:

Glamour Wears can run scheduled product drops.

Phase 4: Cart, Checkout & Orders

Duration: 5-7 days

Build cart
Build checkout form
Add pickup/delivery option
Create order records
Create order items
Generate pickup code
Build confirmation page

Deliverable:

Customers can place orders.

Phase 5: Payment Integration

Duration: 3-5 days

Integrate Paystack or Flutterwave
Initialize payment
Verify payment
Handle callback
Handle webhook
Update order status
Mark products sold out after payment
Release products after failed/expired payment

Deliverable:

Customers can pay online safely.

Phase 6: Inventory Protection

Duration: 2-3 days

Add reservation logic
Add reserved_until field
Add checkout timeout
Add background job to release expired reservations
Add admin "mark sold in-store" button
Block checkout for reserved/sold products

Deliverable:

Glamour Wears can reduce the risk of double-selling.

Phase 7: Admin Dashboard

Duration: 4-6 days

Build dashboard summary
Build order management
Build inventory overview
Build drop performance overview
Build VIP signup list
Build store settings page

Deliverable:

Staff can manage the store from the backend.

Phase 8: Marketing & Launch Tools

Duration: 2-3 days

Add Meta Pixel
Add TikTok Pixel
Add Google Analytics
Add WhatsApp button
Add Glamour Wears Club signup
Add social bio links page
Add Google Maps link
Add QR-code destination pages

Deliverable:

Website is ready for ads, social media traffic, and launch campaign tracking.

Phase 9: Testing & Deployment

Duration: 3-4 days

Test product upload
Test image upload
Test cart
Test checkout
Test payment success
Test payment failure
Test expired reservations
Test admin dashboard
Test mobile responsiveness
Deploy to production

Deliverable:

Live Glamour Wears website.

15. Updated 14-Day Campaign Website Timeline

The original plan proposes a 14-day launch runway that synchronizes website deployment, teaser content, ads, and store opening . For Glamour Wears, update it like this:

Days 1-4: Asset Capture & Product Upload

Photograph products
Create product descriptions
Upload pricing and inventory
Organize products into categories
Prepare drops
Keep site locked with "Coming Soon" page

Days 5-9: Glamour Wears Club Lead Capture

Launch coming-soon page
Add countdown timer
Add Glamour Wears Club form
Offer 15% off first gown
Begin teaser posts on Instagram/TikTok

Days 10-13: Paid Ad Preparation

Install Meta Pixel
Install TikTok Pixel
Launch local ads
Promote gown-focused content
Push visitors to latest drop and VIP signup page

Day 14: Launch Day

Remove password/coming-soon lock
Launch first Glamour Wears drop
Open online checkout
Promote "Glamour Wears Sent Me" phrase
Place QR codes in store
Direct QR codes to styling resources and product pages

16. MVP Features to Build First

Build these first:

Authentication
Admin dashboard
Product upload
Product categories
Product detail page
Latest drop page
Cart
Checkout
Paystack/Flutterwave payment
Pickup/delivery option
Inventory reservation
Sold-out automation
Glamour Wears Club signup
WhatsApp button
Meta Pixel
Google Analytics
Deployment

Leave these for later:

Wishlist
Reviews
Loyalty points
Referral system
AI styling suggestions
Mobile app
Multi-branch inventory
Advanced POS system

Final Recommendation

Build Glamour Wears as a custom Rails-powered thrift commerce platform focused on:

Products + Drops + Inventory + Checkout + Payment + Pickup + Admin + Marketing Tracking

The key idea is this: Glamour Wears is not just building a website; it is building the digital operating system for its thrift business. The first version should be simple, clean, mobile-first, and strong enough to support product drops, online purchases, physical store visits, and campaign tracking.

