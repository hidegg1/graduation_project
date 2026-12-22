class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
        :rememberable, :validatable

  # ユーザーを削除したら、その人の商品も削除する（DBの外部キーも on_delete: :cascade）
  has_many :products, dependent: :destroy
end
