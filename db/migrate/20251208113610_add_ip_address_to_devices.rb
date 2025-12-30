class AddIpAddressToDevices < ActiveRecord::Migration[8.1]
  def change
    add_column :devices, :ip_address, :string
    add_column :devices, :location, :string
  end
end
