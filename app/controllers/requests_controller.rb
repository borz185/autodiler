class RequestsController < ApplicationController
  protect_from_forgery with: :exception

  def create
    @request = Request.new(request_params)
    
    if @request.save
      render json: { 
        success: true, 
        message: 'Заявка успешно отправлена! Мы перезвоним вам в ближайшее время.' 
      }, status: :ok
    else
      render json: { 
        success: false, 
        errors: @request.errors.full_messages 
      }, status: :unprocessable_entity
    end
  end

  private

  def request_params
    # Разрешаем все возможные поля, валидации сработают в модели
    params.require(:request).permit(
      :request_type,
      :name,
      :phone,
      :email,
      :message,
      :car_id,
      :purchase_intent,
      :car_model_text,
      :service_type,
      :appointment_date,
      :appointment_time,
      :preferred_contact_time
    )
  end
end