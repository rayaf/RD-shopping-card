# frozen_string_literal: true

class CartItem < ApplicationRecord
  belongs_to :cart
  belongs_to :product

  validates :quantity, numericality: { greater_than: 0 }

  def total_price
    quantity * product.price
  end

  def payload_format
    {
      id: product.id,
      name: product.name,
      quantity: quantity,
      unit_price: product.price,
      total_price: total_price
    }
  end
end
