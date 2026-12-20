class CarePurpose < ApplicationRecord
  # 使う目的の名前：必須・重複不可（DBにもユニークインデックスあり）
  validates :name, presence: true, uniqueness: true
end
