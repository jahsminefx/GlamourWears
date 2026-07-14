Rails.application.routes.draw do
  root "storefront/home#index"

  devise_for :users

  get "up" => "rails/health#show", as: :rails_health_check

  scope module: :storefront do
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

    get "glamour-wears-club", to: "vip_signups#new", as: :glamour_wears_club
    post "glamour-wears-club", to: "vip_signups#create"
    get "glad-thrift-club", to: redirect("/glamour-wears-club"), as: :legacy_glamour_wears_club
    post "glad-thrift-club", to: redirect("/glamour-wears-club", status: 307), as: nil

    get "visit-store", to: "pages#visit_store"
    get "shipping-and-pickup", to: "pages#shipping_pickup"
    get "returns-policy", to: "pages#returns_policy"
    get "styling-resources", to: "pages#styling_resources"
    get "links", to: "pages#links"
    get "contact", to: "pages#contact"
  end

  namespace :admin do
    root "dashboard#index"
    resources :products do
      patch :mark_sold, on: :member
    end
    resources :categories, except: [:show]
    resources :drops
    resources :orders, only: [:index, :show, :update, :destroy]
    resources :vip_signups, only: [:index, :show, :destroy]
    resource :settings, only: [:edit, :update]
  end

  namespace :payments do
    post "paystack/initialize", to: "paystack#initialize_payment"
    get "paystack/callback", to: "paystack#callback"
    post "paystack/webhook", to: "paystack#webhook"
  end
end
