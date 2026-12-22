class Category < ApplicationRecord
  has_many :products, dependent: :restrict_with_error

  # 種類の名前：必須・重複不可（DBにもユニークインデックスあり）
  validates :name, presence: true, uniqueness: true

  # 使い方の初期値：選択肢は UsagePattern（app/models/concerns/usage_pattern.rb）で共有
  # validate: true で、空や一覧にない値を例外ではなくバリデーションエラーにする（presence も兼ねる）
  enum :default_usage_pattern, UsagePattern::VALUES, validate: true

  # 朝・夜に使うかの初期値：true か false のどちらか（presence だと false が弾かれるため inclusion を使う）
  validates :default_use_morning, inclusion: { in: [ true, false ] }
  validates :default_use_night, inclusion: { in: [ true, false ] }

  # 週の回数の初期値：使い方が「週◯回」のときだけ必須
  validates :default_weekly_count, presence: true, if: :weekly?

  # 週の回数の初期値：空でもよい。入れるなら 1〜6 の整数
  validates :default_weekly_count,
            numericality: { only_integer: true, greater_than_or_equal_to: 1, less_than_or_equal_to: 6 },
            allow_nil: true
end
