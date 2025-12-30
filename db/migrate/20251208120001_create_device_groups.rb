class CreateDeviceGroups < ActiveRecord::Migration[8.1]
  def change
    create_table :device_groups do |t|
      t.references :device, null: false, foreign_key: true
      t.references :group, null: false, foreign_key: true
      t.timestamps
    end
    add_index :device_groups, [:device_id, :group_id], unique: true
  end
end
