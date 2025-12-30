class CreateStatusLogs < ActiveRecord::Migration[8.1]
  def change
    create_table :status_logs do |t|
      t.references :device, null: false, foreign_key: true
      t.string :old_status
      t.string :new_status
      t.datetime :changed_at

      t.timestamps
    end
  end
end
