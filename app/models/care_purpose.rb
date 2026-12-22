class CarePurpose < ApplicationRecord
  has_many :product_care_purposes, dependent: :restrict_with_error
  has_many :products, through: :product_care_purposes

  validates :name, presence: true, uniqueness: true
end
