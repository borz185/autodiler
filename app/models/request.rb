class Request < ApplicationRecord
  belongs_to :car, optional: true

  # Типы заявок
  REQUEST_TYPES = {
    consultation: 'consultation',    # Консультация (перезвоните мне)
    test_drive: 'test_drive',        # Тест-драйв
    service: 'service',              # Сервис
    purchase: 'purchase'             # Покупка (включая buy, order, trade_in, credit)
  }.freeze

  # Намерения покупки
  PURCHASE_INTENTS = {
    buy: 'buy',              # Купить (в наличии)
    order: 'order',          # Заказать (под заказ)
    trade_in: 'trade_in',    # Trade-in
    credit: 'credit'         # Кредит
  }.freeze

  # Виды услуг сервиса
  SERVICE_TYPES = {
    to: 'to',                      # ТО
    paint: 'paint',                # Покраска
    body: 'body',                  # Кузовной ремонт
    detailing: 'detailing',        # Детейлинг
    chip_tuning: 'chip_tuning',    # Чип-тюнинг
    engine: 'engine',              # Двигатель
    suspension: 'suspension',      # Подвеска
    other: 'other'                 # Другое
  }.freeze

  
  # Статусы заявок
  STATUS_TYPES = {
    new: 'new',              # Новая
    processed: 'processed',  # В обработке
    completed: 'completed',  # Выполнена
    rejected: 'rejected'     # Отклонена
  }.freeze

  # Валидации
  validates :request_type, presence: true, inclusion: { in: REQUEST_TYPES.values }
  validates :name, presence: true
    validates :phone, presence: true, format: {
    with: /\A(\+7|8)\s?\(?\d{3}\)?[\s.-]?\d{3}[\s.-]?\d{2}[\s.-]?\d{2}\z|\A\+?\d{10,15}\z/,
    message: "должен быть в формате +7 (999) 123-45-67 или 89991234567"
  }

  validates :email, format: {
    with: /\A[\w+\-.]+@[a-z\d\-]+(\.[a-z\d\-]+)*\.[a-z]+\z/i,
    message: "должен быть в формате name@example.com",
    allow_blank: true
  }
  
  # Валидации для конкретных типов
  validates :car_id, presence: true, if: -> { request_type == 'test_drive' }
  validates :appointment_date, presence: true, if: -> { request_type == 'test_drive' }
  validates :appointment_time, presence: true, if: -> { request_type == 'test_drive' }
  validates :service_type, presence: true, if: -> { request_type == 'service' }
  validates :car_model_text, presence: true, if: -> { request_type == 'service' }

  # Проверка на дублирование записи на тест-драйв
  validate :test_drive_slot_available, if: -> { request_type == 'test_drive' }

  # Методы для отображения
  def type_label
    case request_type
    when 'consultation' then 'Консультация'
    when 'test_drive' then 'Тест-драйв'
    when 'service' then 'Сервис'
    when 'purchase' then 'Покупка'
    else 'Неизвестно'
    end
  end

  def status_label
    case status
    when 'new' then 'Новая'
    when 'processed' then 'В обработке'
    when 'completed' then 'Выполнена'
    when 'rejected' then 'Отклонена'
    else 'Неизвестно'
    end
  end

  def purchase_intent_label
    return nil unless purchase_intent
    case purchase_intent
    when 'buy' then 'Купить (в наличии)'
    when 'order' then 'Заказать'
    when 'trade_in' then 'Trade-in'
    when 'credit' then 'Кредит'
    else purchase_intent
    end
  end

  def service_type_label
    return nil unless service_type
    case service_type
    when 'to' then 'ТО'
    when 'paint' then 'Покраска'
    when 'body' then 'Кузовной ремонт'
    when 'detailing' then 'Детейлинг'
    when 'chip_tuning' then 'Чип-тюнинг'
    when 'engine' then 'Двигатель'
    when 'suspension' then 'Подвеска'
    when 'other' then 'Другое'
    else service_type
    end
  end

  def formatted_phone
    phone.gsub(/\D/, '').gsub(/(\d{1})(\d{3})(\d{3})(\d{2})(\d{2})/, '+\1 (\2) \3-\4-\5')
  end

  private
  
  def test_drive_slot_available
    existing_request = Request.where(
      request_type: 'test_drive',
      car_id: car_id,
      appointment_date: appointment_date,
      appointment_time: appointment_time
    ).where.not(id: id).first
    
    if existing_request
      errors.add(:base, "На это время уже записан тест-драйв данного автомобиля. Пожалуйста, выберите другое время.")
    end
  end
end