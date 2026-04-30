FactoryBot.define do
  factory :hospital do
    name { "Test Hospital" }
    address { "123 Test Street" }
    region { "福島市" }
    emergency_transport { false }
  end
end