# frozen_string_literal: true

FactoryBot.define do
  factory :cart do
    total_price { 0.0 }
    status { 'active' }

    trait :inactive do
      status { 'abandoned' }
      updated_at { 4.hours.ago }
    end

    trait :abandoned do
      status { 'abandoned' }
      updated_at { 8.days.ago }
    end

    trait :with_items do
      transient do
        items_count { 2 }
      end

      after(:create) do |cart, evaluator|
        create_list(:cart_item, evaluator.items_count, cart: cart)
      end
    end
  end
end
