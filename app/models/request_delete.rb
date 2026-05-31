class Request < ApplicationRecord
  belongs_to :car, optional: true

  # Константы для типов заявок
  REQUEST_TYPES = {
    general: 'general',
    test_drive: 'test_drive',
    purchase: 'purchase',
    financial: 'financial'
  }.freeze

  STATUS_TYPES = {
    new: 'new',
    in_progress: 'in_progress',
    completed: 'completed',
    cancelled: 'cancelled'
  }.freeze

  # Валидации
  validates :request_type, presence: true, inclusion: { in: REQUEST_TYPES.values }
  validates :name, presence: true, length: { minimum: 2, maximum: 100 }
  validates :phone, presence: true, format: { with: /\A\+?\d[\d\s\-\(\)]{9,}\z/, message: "должен быть корректным номером телефона" }
  validates :email, format: { with: URI::MailTo::EMAIL_REGEXP }, allow_blank: true
  validates :status, inclusion: { in: STATUS_TYPES.values }

  # Scope
  scope :by_type, ->(type) { where(request_type: type) }
  scope :by_status, ->(status) { where(status: status) }
  scope :newest_first, -> { order(created_at: :desc) }
  scope :today, -> { where('created_at >= ?', Date.current.beginning_of_day) }

  # Методы-хелперы
  def type_label
    case request_type
    when 'general' then 'Общий вопрос'
    when 'test_drive' then 'Запись на тест-драйв'
    when 'purchase' then 'Покупка авто'
    when 'financial' then 'Финансовый вопрос'
    else 'Неизвестно'
    end
  end

  def status_label
    case status
    when 'new' then 'Новая'
    when 'in_progress' then 'В работе'
    when 'completed' then 'Завершена'
    when 'cancelled' then 'Отменена'
    else 'Неизвестно'
    end
  end

  def formatted_phone
    phone.gsub(/\D/, '').gsub(/(\d{1})(\d{3})(\d{3})(\d{2})(\d{2})/, '+\1 (\2) \3-\4-\5')
  end

  # Перевод статуса
  def mark_as_in_progress!
    update(status: 'in_progress')
  end

  def mark_as_completed!
    update(status: 'completed')
  end

  def mark_as_cancelled!
    update(status: 'cancelled')
  end
end