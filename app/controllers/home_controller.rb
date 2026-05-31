class HomeController < ApplicationController
  def index
    # Загружаем активные акции для карусели
    @promotions = Promotion.active.order(position: :asc).limit(4)

    # Загружаем доступные авто (для будущего блока или скрытых секций)
    @cars = Car.available.active.order(created_at: :desc).limit(6)

    # Статистика для блока метрик
    @stats = {
      in_stock: Car.where(availability: 'в_наличии').count,
      on_order: Car.where(availability: 'под_заказ').count,
      total_cars: Car.count
    }
  end
end