module Admin
  class RequestsController < BaseController
    def index
      @requests = Request.order(created_at: :desc)

      if params[:search].present?
        # 1. Фильтр по типу заявки
        @requests = @requests.where(request_type: params[:search][:type]) if params[:search][:type].present?
        
        # 2. Фильтр по статусу
        @requests = @requests.where(status: params[:search][:status]) if params[:search][:status].present?
        
        # 3. Фильтр по клиенту (имя ИЛИ телефон)
        if params[:search][:client].present?
          term = "%#{params[:search][:client]}%"
          @requests = @requests.where("name ILIKE ? OR phone ILIKE ?", term, term)
        end
      end

      @requests = @requests.limit(100)
    end

    def show
      @request = Request.find(params[:id])
    end

    def update
      @request = Request.find(params[:id])
      if @request.update(request_params)
        redirect_to admin_request_path(@request), notice: '✅ Статус обновлён.'
      else
        render :show, status: :unprocessable_entity
      end
    end

    private
    def request_params
      params.require(:request).permit(:status)
    end
  end
end