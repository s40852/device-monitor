class Group < ApplicationRecord
  has_many :device_groups, dependent: :destroy
  has_many :devices, through: :device_groups

  validates :name, presence: true, uniqueness: true
end
