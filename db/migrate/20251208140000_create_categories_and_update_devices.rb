class CreateCategoriesAndUpdateDevices < ActiveRecord::Migration[8.1]
  def change
    create_table :categories do |t|
      t.string :name, null: false
      t.string :slug # np. 'access-point' - przyda sie do ikonek
      t.string :color, default: '#6c757d' # Kolor etykiety
      t.timestamps
    end
    add_index :categories, :name, unique: true

    # Dodajemy relacje do devices
    add_reference :devices, :device_category, foreign_key: { to_table: :categories }
  end
end
