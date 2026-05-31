class CreateCars < ActiveRecord::Migration[7.1]
  def change
    create_table :cars do |t|
      t.string :brand, default: "Mercedes-Benz", null: false
      t.string :model, null: false
      t.integer :year, null: false
      t.string :body_type, null: false # седан, кроссовер, внедорожник, хэтчбек
      t.decimal :engine_volume, precision: 3, scale: 1 # например 2.0, 3.0
      t.integer :horsepower, null: false # 249, 367 и т.д.
      t.string :fuel_type, null: false # бензин, дизель, гибрид, электро
      t.string :transmission, null: false # автомат, механика, робот
      t.string :drive_type, null: false # передний, задний, полный
      t.string :color, null: false
      t.string :vin, null: false # VIN-код автомобиля
      t.decimal :price, precision: 10, scale: 2, null: false
      t.decimal :discount_price, precision: 10, scale: 2 # цена со скидкой
      t.string :availability, default: "в наличии", null: false # в наличии / под заказ
      t.text :description # подробное описание
      t.string :image_url # главное фото
      t.jsonb :images, default: [] # дополнительные фото в виде массива URL
      t.jsonb :features, default: {} # комплектация (климат, мультимедиа, безопасность)
      t.boolean :is_active, default: true # показывать на сайте
      t.string :status, default: "доступен" # доступен, продан, забронирован
      t.integer :view_count, default: 0 # счётчик просмотров
      t.timestamps
    end

    add_index :cars, :vin, unique: true
    add_index :cars, :brand
    add_index :cars, :model
    add_index :cars, :availability
    add_index :cars, :is_active
  end
end