# Очистка
Request.destroy_all
Promotion.destroy_all
Car.destroy_all

puts "🚀 Создание тестовых данных для Mercedes AUTO-SEV..."

# 1. Автомобили (без сложных полей images/features)
cars_data = [
  {
    brand: "Mercedes-Benz", model: "S-Class", year: 2024, body_type: "седан",
    engine_volume: 3.0, horsepower: 367, fuel_type: "бензин", transmission: "автомат",
    drive_type: "полный", color: "черный", vin: "WDDUG8CB5LA123456",
    price: 12990000, discount_price: 11490000, availability: "в_наличии",
    description: "Роскошный седан бизнес-класса с полным приводом.",
    image_url: "https://images.unsplash.com/photo-1618843479313-40f8afb4b4d8?w=800"
  },
  {
    brand: "Mercedes-Benz", model: "E-Class", year: 2024, body_type: "седан",
    engine_volume: 2.0, horsepower: 249, fuel_type: "бензин", transmission: "автомат",
    drive_type: "задний", color: "белый", vin: "WDDWF8EB6LA789012",
    price: 7990000, discount_price: 7290000, availability: "в_наличии",
    description: "Среднеразмерный седан с превосходной динамикой.",
    image_url: "https://images.unsplash.com/photo-1552519507-da3b142c6e3d?w=800"
  },
  {
    brand: "Mercedes-Benz", model: "GLE", year: 2023, body_type: "внедорожник",
    engine_volume: 3.0, horsepower: 367, fuel_type: "дизель", transmission: "автомат",
    drive_type: "полный", color: "серый", vin: "4JGDA5KB8PA345678",
    price: 9490000, availability: "в_наличии",
    description: "Полноразмерный внедорожник с пневмоподвеской.",
    image_url: "https://images.unsplash.com/photo-1520031441872-265e4ff70366?w=800"
  },
  {
    brand: "Mercedes-Benz", model: "C-Class", year: 2024, body_type: "седан",
    engine_volume: 1.5, horsepower: 184, fuel_type: "гибрид", transmission: "автомат",
    drive_type: "задний", color: "синий", vin: "WDDWF4KB8PR901234",
    price: 5490000, availability: "под_заказ",
    description: "Компактный седан с гибридной силовой установкой.",
    image_url: "https://images.unsplash.com/photo-1549399542-7e3f8b79c341?w=800"
  },
  {
    brand: "Mercedes-Benz", model: "GLC", year: 2024, body_type: "кроссовер",
    engine_volume: 2.0, horsepower: 197, fuel_type: "бензин", transmission: "автомат",
    drive_type: "полный", color: "красный", vin: "WDC0G4KB8PF567890",
    price: 6990000, discount_price: 6290000, availability: "в_наличии",
    description: "Компактный кроссовер с полным приводом.",
    image_url: "https://images.unsplash.com/photo-1519245659620-e859806a8d3b?w=800"
  }
]

cars_data.each do |data|
  Car.create!(data)
  puts "  ✅ Авто: #{data[:brand]} #{data[:model]}"
end

# 2. Акции
promotions_data = [
  {
    title: "Выгода до 1 500 000 ₽ на S-Class",
    description: "Специальное предложение на флагманский седан.",
    discount_percent: 12, discount_amount: 1500000,
    image_url: "https://images.unsplash.com/photo-1618843479313-40f8afb4b4d8?w=800",
    start_date: Date.current, end_date: Date.current + 30.days,
    is_active: true, position: 1, type_promotion: "акция"
  },
  {
    title: "Trade-in: выгода до 800 000 ₽",
    description: "Обменяйте свой автомобиль с максимальной выгодой.",
    discount_amount: 800000,
    image_url: "https://images.unsplash.com/photo-1552519507-da3b142c6e3d?w=800",
    start_date: Date.current, end_date: Date.current + 60.days,
    is_active: true, position: 2, type_promotion: "выгодное_предложение"
  },
  {
    title: "Кредит от 0.01% годовых",
    description: "Специальные условия для новых клиентов.",
    image_url: "https://images.unsplash.com/photo-1520031441872-265e4ff70366?w=800",
    start_date: Date.current, end_date: Date.current + 90.days,
    is_active: true, position: 3, type_promotion: "акция"
  }
]

promotions_data.each do |data|
  Promotion.create!(data)
  puts "  ✅ Акция: #{data[:title]}"
end

puts "\n Готово! Запущено #{Car.count} авто и #{Promotion.count} акций."