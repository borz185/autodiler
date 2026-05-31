class AddFieldsToRequests < ActiveRecord::Migration[7.1]
  def change
    # Поле для типа намерения покупки (buy, order, trade_in, credit)
    add_column :requests, :purchase_intent, :string
    
    # Текст модели авто (для сервиса, когда авто нет в базе)
    add_column :requests, :car_model_text, :string
    
    # Тип услуги сервиса (ТО, покраска и т.д.)
    add_column :requests, :service_type, :string
    
    # Дата записи (для тест-драйва и сервиса)
    add_column :requests, :appointment_date, :date
    
    # Время записи (для тест-драйва)
    add_column :requests, :appointment_time, :time
    
    # Индекс только для appointment_date (request_type уже есть)
    add_index :requests, :appointment_date
  end
end