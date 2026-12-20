# 初期データ（マスタ）を入れるスクリプト
# - bin/rails db:seed で実行する。本番では Render のビルドコマンドで、デプロイのたびに流れる
# - 何回実行しても同じデータが増えないように、find_or_create_by! で書く（名前で探し、なければ作る）
# - ! 付きにしているのは、バリデーションで保存できなかったときに、黙って飛ばさずエラーで止めるため

# ------------------------------------------------------------
# 種類（categories）と、使い方の初期値
# - default_usage_pattern：daily（毎日）/ weekly（週◯回）/ by_skin（肌の調子に合わせて）
# - default_weekly_count：weekly のときだけ入れる（1〜6）。それ以外は nil
# - ブロックの中は「新しく作るときだけ」実行される。すでにある種類の初期値は、seed を流しても変わらない
# ------------------------------------------------------------
categories = [
  { name: "洗顔料",         default_usage_pattern: :daily,  default_use_morning: true,  default_use_night: true,  default_weekly_count: nil },
  { name: "化粧水",         default_usage_pattern: :daily,  default_use_morning: true,  default_use_night: true,  default_weekly_count: nil },
  { name: "美容液",         default_usage_pattern: :daily,  default_use_morning: false, default_use_night: true,  default_weekly_count: nil },
  { name: "乳液・クリーム", default_usage_pattern: :daily,  default_use_morning: true,  default_use_night: true,  default_weekly_count: nil },
  { name: "日焼け止め",     default_usage_pattern: :daily,  default_use_morning: true,  default_use_night: false, default_weekly_count: nil },
  { name: "パック",         default_usage_pattern: :weekly, default_use_morning: false, default_use_night: false, default_weekly_count: 2 },
  { name: "スポットケア(ニキビ用など)", default_usage_pattern: :by_skin,  default_use_morning: false,  default_use_night: false, default_weekly_count: nil }
]

categories.each do |attrs|
  Category.find_or_create_by!(name: attrs[:name]) do |category|
    category.assign_attributes(attrs.except(:name))
  end
end

# ------------------------------------------------------------
# 使う目的（care_purposes）
# - 「治る」「改善」など、効果をうたう言葉は使わない（薬機法の効果の表現に近くなるため）
# ------------------------------------------------------------
care_purposes = %w[保湿 美白 ニキビ 毛穴 赤み テカリ・皮脂 シワ・ハリ シミ]

care_purposes.each do |name|
  CarePurpose.find_or_create_by!(name: name)
end
