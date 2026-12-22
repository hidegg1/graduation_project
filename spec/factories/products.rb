FactoryBot.define do
  factory :product do
    user { nil }
    category { nil }
    name { "MyString" }
    usage_pattern { 1 }
    use_morning { false }
    use_night { false }
    weekly_count { 1 }
    ingredients { "MyText" }
    memo { "MyText" }
    reference_url { "MyString" }
    started_on { "2026-12-22" }
  end
end
