class TestDrivesController < ApplicationController
  def index
    # Загружаем только доступные авто в наличии для выпадающего списка
    @available_cars = Car.where(availability: 'в_наличии', status: 'доступен')
                         .order(:brand, :model, :year)
  end
end