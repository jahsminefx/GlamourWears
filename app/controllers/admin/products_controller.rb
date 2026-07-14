module Admin
  class ProductsController < BaseController
    before_action :set_product, only: [:show, :edit, :update, :destroy, :mark_sold]

    def index
      @products = policy_scope(Product).includes(:category).latest
    end

    def show
      authorize @product
    end

    def new
      @product = Product.new(quantity: 1, pickup_available: true, delivery_available: true)
      authorize @product
    end

    def create
      @product = Product.new(product_params)
      authorize @product

      if @product.save
        redirect_to admin_products_path, notice: "Product created."
      else
        render :new, status: :unprocessable_entity
      end
    end

    def edit
      authorize @product
    end

    def update
      authorize @product

      if @product.update(product_params)
        redirect_to admin_products_path, notice: "Product updated."
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      authorize @product
      @product.destroy
      redirect_to admin_products_path, notice: "Product deleted."
    end

    def mark_sold
      authorize @product, :update?
      Inventory::MarkProductSold.call(@product)
      redirect_to admin_products_path, notice: "Product marked sold out."
    end

    private

    def set_product
      @product = Product.find_by!(slug: params[:id])
    end

    def product_params
      params.require(:product).permit(
        :name, :slug, :description, :price, :category_id, :size, :color,
        :material, :condition, :measurements, :sku, :quantity, :status,
        :pickup_available, :delivery_available, :featured, :published, :video,
        images: []
      )
    end
  end
end
