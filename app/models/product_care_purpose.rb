class ProductCarePurpose < ApplicationRecord
  belongs_to :product
  belongs_to :care_purpose
end
