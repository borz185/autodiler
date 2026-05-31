require_relative '../config/environment'

PHOTOS_DIR = Rails.root.join('tmp', 'car_photos')

puts "🔍 Поиск фотографий в #{PHOTOS_DIR}..."

Car.find_each do |car|
  car_folder = PHOTOS_DIR.join(car.id.to_s)
  
  unless car_folder.exist?
    puts "⏭️ Пропуск ID #{car.id} (нет папки с фото)"
    next
  end

  files = Dir.glob("#{car_folder}/*.{jpg,jpeg,png,JPG,JPEG,PNG}")
  
  if files.empty?
    puts "⏭️ Пропуск ID #{car.id} (папка пустая)"
    next
  end

  # Пропускаем, если фото уже прикреплены
  if car.images.attached?
    puts "⏭️ Пропуск ID #{car.id} (фото уже есть)"
    next
  end

  files.each do |file|
    car.images.attach(
      io: File.open(file),
      filename: File.basename(file),
      content_type: 'image/jpeg'
    )
  end

  puts "✅ Прикреплено #{files.count} фото к #{car.brand} #{car.model} (ID: #{car.id})"
end

puts "\n🎉 Готово! Перезапусти сервер: rails server"