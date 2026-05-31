class CreateRequests < ActiveRecord::Migration[7.1]
  def change
    create_table :requests do |t|
      t.string :request_type, null: false # general, test_drive, purchase, financial
      t.string :name, null: false
      t.string :phone, null: false
      t.string :email
      t.text :message # текст обращения
      t.references :car, null: true, foreign_key: true # привязка к авто
      t.string :status, default: "new", null: false # new, in_progress, completed, cancelled
      t.text :admin_comment # комментарий администратора
      t.string :source, default: "website" # источник: сайт, телефон, соцсети
      t.string :preferred_contact_time # удобное время для связи
      t.timestamps
    end

    add_index :requests, :request_type
    add_index :requests, :status
    add_index :requests, :phone
    add_index :requests, :email
    add_index :requests, :created_at
  end
end