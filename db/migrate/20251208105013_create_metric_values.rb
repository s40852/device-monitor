class CreateMetricValues < ActiveRecord::Migration[8.1]
  def change
    create_table :metric_values do |t|
      t.references :metric, null: false, foreign_key: true
      t.decimal :value
      t.datetime :recorded_at

      t.timestamps
    end
  end
end
