class Product < ApplicationRecord
  belongs_to :user
  belongs_to :category
  has_many :product_care_purposes, dependent: :destroy
  has_many :care_purposes, through: :product_care_purposes
  # categoryのdefault_usage_patternと共有して参照するenum
  enum :usage_pattern, UsagePattern::VALUES, validate: true

  scope :morning, -> { daily.where(use_morning: true) }
  scope :night,   -> { daily.where(use_night: true) }

  # 使い方に合わない欄の値を消してから、バリデーションと保存を行う
  before_validation :clear_unused_usage_fields

  validates :name, presence: true
  # 使う目的（care_purposes）は任意なので、バリデーションを書かない（理由：02_design/決定記録_使う目的の任意化.md）
  validates :weekly_count, presence: true, if: :weekly?
  validates :weekly_count, numericality: { only_integer: true, in: 1..6 }, allow_nil: true
  validate :morning_or_night_selected, if: :daily?
  # 参考にした投稿のURL：空でもよい。入れるなら http / https のURLだけ（javascript: などをリンクにしないため）
  validates :reference_url,
            format: { with: /\A#{URI::DEFAULT_PARSER.make_regexp(%w[http https])}\z/,
                      message: "は http:// または https:// で始まるURLを入力してください" },
            allow_blank: true

  private

  # 例：「毎日」なのに週の回数が残る、ということがないようにする
  # 使い方が未選択のときは、エラーで画面を再表示したときに入力が消えないよう、何もしない
  def clear_unused_usage_fields
    return if usage_pattern.blank?

    self.weekly_count = nil unless weekly?
    # 朝・夜は DB で null: false なので、nil ではなく false にする
    self.use_morning = self.use_night = false unless daily?
  end

  # 「毎日」なら朝・夜のどちらか1つ以上
  def morning_or_night_selected
    errors.add(:base, "朝・夜のどちらかを選んでください") unless use_morning || use_night
  end
end
