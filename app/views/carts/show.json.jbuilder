# frozen_string_literal: true

json.id @cart.id
json.products @cart.cart_items do |item|
  json.id item.product.id
  json.name item.product.name
  json.quantity item.quantity
  json.price item.product.price.to_f
  json.total_price (item.quantity * item.product.price).to_f
end
json.total_price @cart.calculate_total.to_f
