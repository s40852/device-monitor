class AddPingIntervalToDevices < ActiveRecord::Migration[8.1]
  def change
    # Domyslnie co minute (60s), zeby nie zajechać sieci
    add_column :devices, :ping_interval, :integer, default: 60
    
    # Kiedy ostatnio sprawdzalismy?
    add_column :devices, :last_checked_at, :datetime
  end
end
