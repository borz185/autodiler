class CreatePromotions < ActiveRecord::Migration[7.1]
  def change
    create_table :promotions do |t|
      t.string :title, null: false # название акции
      t.text :description # описание
      t.integer :discount_percent # процент скидки
      t.decimal :discount_amount, precision: 10, scale: 2 # сумма скидки
      t.string :image_url # фото акции
      t.date :start_date # дата начала
      t.date :end_date # дата окончания
      t.references :car, null: true, foreign_key: true # привязка к конкретному авто
      t.boolean :is_active, default: true # показывать на сайте
      t.integer :position, default: 0 # позиция для сортировки
      t.string :type_promotion, default: "акция" # тип: акция, выгодное предложение, новинка
      t.timestamps
    end

    add_index :promotions, :is_active
    add_index :promotions, :start_date
    add_index :promotions, :end_date
    add_index :promotions, :position
  end
end