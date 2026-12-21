FactoryBot.define do
  factory :care_purpose do
    sequence(:name) { |n| "目的#{n}" }
  end
end
