class DeviceGroup < ApplicationRecord
  belongs_to :device
  belongs_to :group
end
