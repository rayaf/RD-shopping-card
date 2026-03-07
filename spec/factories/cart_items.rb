# frozen_string_literal: true

FactoryBot.define do
  factory :cart_item do
    cart { association :cart }
    product { association :product }
    quantity { 1 }
  end
end
