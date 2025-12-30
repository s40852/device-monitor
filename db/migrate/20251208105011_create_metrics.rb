class CreateMetrics < ActiveRecord::Migration[8.1]
  def change
    create_table :metrics do |t|
      t.references :device, null: false, foreign_key: true
      t.string :name
      t.string :unit
      t.text :description

      t.timestamps
    end
  end
end
