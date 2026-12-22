class Product < ApplicationRecord
  belongs_to :user
  belongs_to :category
  has_many :product_care_purposes, dependent: :destroy
  has_many :care_purposes, through: :product_care_purposes
  # categoryのdefault_usage_patternと共有して参照するenum
  enum :usage_pattern, UsagePattern::VALUES, validate: true

  validates :name, presence: true
  # 使う目的は1つ以上
  validates :care_purposes, presence: true
  validates :weekly_count, presence: true, if: :weekly?
  validates :weekly_count, numericality: { only_integer: true, in: 1..6 }, allow_nil: true
  validate :morning_or_night_selected, if: :daily?

  private

  # 「毎日」なら朝・夜のどちらか1つ以上
  def morning_or_night_selected
    errors.add(:base, "朝・夜のどちらかを選んでください") unless use_morning || use_night
  end
end
