# 使い方（毎日・週◯回・肌の調子に合わせて）の選択肢
# Category（default_usage_pattern）と Product（usage_pattern）で同じ値を使うため、ここで1か所だけ定義する
module UsagePattern
  # DBには数値で保存される。既存データの意味が変わるので、数値は後から変えないこと
  VALUES = {
    daily: 0,   # 毎日
    weekly: 1,  # 週◯回
    by_skin: 2  # 肌の調子に合わせて
  }.freeze
end
