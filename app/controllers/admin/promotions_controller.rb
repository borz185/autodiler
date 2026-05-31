module Admin
  class PromotionsController < BaseController
    def index
      @promotions = Promotion.order(position: :asc)
    end

    def new
      @promotion = Promotion.new
      render layout: false
    end

    def create
      @promotion = Promotion.new(promotion_params)
      if @promotion.save
        redirect_to admin_promotions_path, notice: '✅ Акция добавлена!'
      else
        flash.now[:alert] = "❌ Ошибка: #{@promotion.errors.full_messages.join(', ')}"
        render :new, layout: false, status: :unprocessable_entity
      end
    end

        def edit
      @promotion = Promotion.find(params[:id])
    end

    def update
      @promotion = Promotion.find(params[:id])
      if @promotion.update(promotion_params)
        redirect_to admin_promotions_path, notice: '✅ Акция обновлена!'
      else
        render :edit, status: :unprocessable_entity
      end
    end

    private
    def promotion_params
      params.require(:promotion).permit(
        :title, :description, :discount_percent, :discount_amount,
        :image_url, :start_date, :end_date, :is_active, :position,
        :type_promotion, :car_id, cover_image: []
      )
    end
  end
end