class CarsController < ApplicationController
  def index
    # Показываем только авто в наличии со статусом "доступен"
    @cars = Car.where(availability: 'в_наличии', status: 'доступен')
               .order(created_at: :desc)
  end

  def order
    @cars = Car.where(availability: 'под_заказ', status: 'доступен').order(created_at: :desc)
    render :order
  end

  def show
    @car = Car.find(params[:id])
    
    # Показываем страницу, если авто доступно (статус "доступен"), независимо от наличия
    # Редиректим только если статус НЕ "доступен" (продан, снят с продажи и т.д.)
    if @car.status != 'доступен'
      # Определяем, откуда пришёл пользователь, чтобы вернуть его обратно
      referer = request.referer
      if referer&.include?('/order')
        redirect_to order_path, alert: 'Автомобиль временно недоступен для заказа'
      else
        redirect_to cars_path, alert: 'Автомобиль временно недоступен'
      end
      return
    end
    
    # Увеличиваем счётчик просмотров
    @car.increment!(:view_count)
  end
end