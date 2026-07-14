module Admin
  class DropsController < BaseController
    before_action :set_drop, only: [:show, :edit, :update, :destroy]

    def index
      @drops = policy_scope(Drop).latest_first
    end

    def show
      authorize @drop
    end

    def new
      @drop = Drop.new
      authorize @drop
    end

    def create
      @drop = Drop.new(drop_params)
      authorize @drop

      if @drop.save
        redirect_to admin_drops_path, notice: "Drop created."
      else
        render :new, status: :unprocessable_entity
      end
    end

    def edit
      authorize @drop
    end

    def update
      authorize @drop

      if @drop.update(drop_params)
        redirect_to admin_drops_path, notice: "Drop updated."
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      authorize @drop
      @drop.destroy
      redirect_to admin_drops_path, notice: "Drop deleted."
    end

    private

    def set_drop
      @drop = Drop.find_by!(slug: params[:id])
    end

    def drop_params
      params.require(:drop).permit(:name, :slug, :description, :starts_at, :ends_at, :status, :featured, product_ids: [])
    end
  end
end
