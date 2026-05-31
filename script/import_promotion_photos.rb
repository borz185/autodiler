require_relative '../config/environment'

PHOTOS_DIR = Rails.root.join('tmp', 'promotion_photos')

puts "🔍 Поиск фотографий акций в #{PHOTOS_DIR}..."

Promotion.find_each do |promo|
  promo_folder = PHOTOS_DIR.join(promo.id.to_s)
  
  unless promo_folder.exist?
    puts "⏭️ Пропуск акции ID #{promo.id} (нет папки с фото)"
    next
  end

  files = Dir.glob("#{promo_folder}/*.{jpg,jpeg,png,JPG,JPEG,PNG}")
  
  if files.empty?
    puts "⏭️ Пропуск акции ID #{promo.id} (папка пустая)"
    next
  end

  # Пропускаем, если фото уже прикреплено
  if promo.cover_image.attached?
    puts "⏭️ Пропуск акции ID #{promo.id} (фото уже есть)"
    next
  end

  # Берём первое фото из папки как обложку
  first_file = files.first
  
  promo.cover_image.attach(
    io: File.open(first_file),
    filename: File.basename(first_file),
    content_type: 'image/jpeg'
  )

  puts "✅ Прикреплено фото к акции '#{promo.title}' (ID: #{promo.id})"
end

puts "\n🎉 Готово! Перезапусти сервер: rails server"