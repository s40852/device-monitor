class CreateAlerts < ActiveRecord::Migration[8.1]
  def change
    create_table :alerts do |t|
      t.references :metric, null: false, foreign_key: true
      t.decimal :threshold
      t.string :alert_type
      t.string :status
      t.text :message
      t.datetime :triggered_at

      t.timestamps
    end
  end
end
