# frozen_string_literal: true

FactoryBot.define do
  factory :product do
    name { 'Product test' }
    price { 10.0 }

    trait :invalid do
      name { nil }
      price { -1 }
    end
  end
end
