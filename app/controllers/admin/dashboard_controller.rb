module Admin
  class DashboardController < BaseController
    def index
      @total_requests = Request.count
      @new_requests = Request.where(status: 'new').count
      @total_cars = Car.count
      @cars_available = Car.where(availability: 'в_наличии').count
      
      # Инициализируем объекты для форм в модальных окнах
      @car = Car.new
      @promotion = Promotion.new
    end
  end
end