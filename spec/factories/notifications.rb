FactoryBot.define do
  factory :notification do
    association :user
    association :hospital
    message { "テスト通知" }
  end
end