class Car < ApplicationRecord
  has_many :promotions, dependent: :nullify
  has_many :requests, dependent: :nullify
  has_many_attached :images

  # Валидации
  validates :brand, presence: true
  validates :model, presence: true
  validates :year, presence: true, numericality: { greater_than: 1900, less_than_or_equal_to: 2030 }
  validates :horsepower, presence: true, numericality: { greater_than: 0 }
  validates :price, presence: true, numericality: { greater_than: 0 }
  validates :vin, presence: true, uniqueness: true, format: { with: /\A[A-HJ-NPR-Z0-9]{17}\z/i, message: "должен быть корректным VIN-кодом" }
  validates :body_type, presence: true, inclusion: { in: %w[седан кроссовер внедорожник хэтчбек универсал купе] }
  validates :fuel_type, presence: true, inclusion: { in: %w[бензин дизель гибрид электро] }
  validates :transmission, presence: true, inclusion: { in: %w[автомат механика робот вариатор] }
  validates :drive_type, presence: true, inclusion: { in: %w[передний задний полный] }
  validates :availability, inclusion: { in: %w[в_наличии под_заказ] }
  validates :status, inclusion: { in: %w[доступен продан забронирован] }

  # Scope для активных автомобилей
  scope :active, -> { where(is_active: true) }
  scope :available, -> { where(status: 'доступен') }
  scope :in_stock, -> { where(availability: 'в_наличии') }
  scope :on_order, -> { where(availability: 'под_заказ') }
  scope :with_discount, -> { where.not(discount_price: nil) }
  scope :most_viewed, -> { order(view_count: :desc) }
  scope :newest, -> { order(year: :desc, created_at: :desc) }

  # Поиск по бренду и модели
  scope :by_brand, ->(brand) { where('brand ILIKE ?', "%#{brand}%") }
  scope :by_model, ->(model) { where('model ILIKE ?', "%#{model}%") }

  # Методы-хелперы
  def final_price
    discount_price || price
  end

  def has_discount?
    discount_price.present?
  end

  def discount_amount
    return nil unless has_discount?
    price - discount_price
  end

  def discount_percent
    return nil unless has_discount?
    ((discount_amount / price) * 100).round
  end

  # Обновление счётчика просмотров
  def increment_views!
    increment(:view_count, 1)
    save
  end

  # Получение массива изображений
  def all_images
    [image_url].compact + Array(images)
  end

  # Форматирование цены
  def formatted_price
    number_to_currency(price, unit: '₽', separator: ' ', delimiter: ' ', precision: 0)
  end

  def formatted_final_price
    number_to_currency(final_price, unit: '₽', separator: ' ', delimiter: ' ', precision: 0)
  end
end