class AddCategoryToDevices < ActiveRecord::Migration[8.1]
  def change
    add_column :devices, :category, :string
  end
end
