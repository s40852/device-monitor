class Category < ApplicationRecord
  has_many :devices, foreign_key: :device_category_id, dependent: :nullify
  
  validates :name, presence: true, uniqueness: true
  
  # Automatycznie generuj slug przed zapisem
  before_save :generate_slug
  
  def to_s
    name
  end
  
  private
  
  def generate_slug
    self.slug = name.parameterize if name.present?
  end
end
