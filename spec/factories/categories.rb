FactoryBot.define do
  factory :category do
    sequence(:name) { |n| "種類#{n}" }
    default_usage_pattern { :daily }
    default_use_morning { true }
    default_use_night { true }
    default_weekly_count { nil }

    # 使い方が「週◯回」の種類（週の回数が必須になる）
    trait :weekly do
      default_usage_pattern { :weekly }
      default_weekly_count { 2 }
    end
  end
end
