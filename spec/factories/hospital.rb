FactoryBot.define do
  factory :hospital do
    name { "Test Hospital" }
    address { "123 Test Street" }
    emergency_transport { false }
  end
end
