FactoryBot.define do
  factory :favorite do
    association :user
    association :hospital
  end
end
