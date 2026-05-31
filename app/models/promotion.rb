class Promotion < ApplicationRecord
  has_one_attached :cover_image
  belongs_to :car, optional: true

  # Валидации
  validates :title, presence: true
  validates :discount_percent, numericality: { greater_than: 0, less_than_or_equal_to: 100 }, allow_nil: true
  validates :discount_amount, numericality: { greater_than: 0 }, allow_nil: true

  # Scope
  scope :active, -> { where(is_active: true) }
  scope :current, -> { where('start_date <= ? AND end_date >= ?', Date.current, Date.current) }
  scope :upcoming, -> { where('start_date > ?', Date.current) }
  scope :expired, -> { where('end_date < ?', Date.current) }
  scope :by_position, -> { order(position: :asc) }

  # Методы
  def is_current?
    start_date <= Date.current && end_date >= Date.current
  end

  def days_left
    return nil unless end_date
    (end_date - Date.current).to_i
  end

  def formatted_discount
    if discount_percent.present?
      "-#{discount_percent}%"
    elsif discount_amount.present?
      "Выгода #{number_to_currency(discount_amount, unit: '₽', separator: ' ', delimiter: ' ', precision: 0)}"
    end
  end
end