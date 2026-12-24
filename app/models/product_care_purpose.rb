class ProductCarePurpose < ApplicationRecord
  belongs_to :product
  belongs_to :care_purpose

  # 1つの商品に同じ使う目的は1回だけ（DBにも product_id + care_purpose_id のユニークインデックスあり）
  validates :care_purpose_id, uniqueness: { scope: :product_id }
end
