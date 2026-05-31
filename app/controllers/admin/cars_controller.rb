module Admin
  class CarsController < BaseController
    def index
      @cars = Car.order(created_at: :desc)

      if params[:search].present?
        # Фильтр по модели (частичное совпадение, без учёта регистра)
        if params[:search][:model].present?
          @cars = @cars.where("model ILIKE ?", "%#{params[:search][:model]}%")
        end
        # Фильтр по наличию
        if params[:search][:availability].present?
          @cars = @cars.where(availability: params[:search][:availability])
        end
      end
    end

    def new
      @car = Car.new
      render layout: false
    end

    def create
      @car = Car.new(car_params)
      if @car.save
        redirect_to admin_cars_path, notice: '✅ Автомобиль добавлен!'
      else
        flash.now[:alert] = "❌ Ошибка: #{@car.errors.full_messages.join(', ')}"
        render :new, layout: false, status: :unprocessable_entity
      end
    end

    def edit
      @car = Car.find(params[:id])
    end

    def update
      @car = Car.find(params[:id])
      if @car.update(car_params)
        redirect_to admin_cars_path, notice: '✅ Автомобиль обновлён.'
      else
        render :edit, status: :unprocessable_entity
      end
    end

    private
    def car_params
      params.require(:car).permit(
        :brand, :model, :year, :body_type, :engine_volume, :horsepower,
        :fuel_type, :transmission, :drive_type, :color, :vin, :price,
        :discount_price, :availability, :description, :is_active, :status,
        images: []
      )
    end
  end
end