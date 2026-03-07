# frozen_string_literal: true

require 'rails_helper'

RSpec.describe CartItem do
  let(:cart_item) { create(:cart_item, quantity: 3) }

  describe 'associations' do
    it { is_expected.to belong_to(:cart) }
    it { is_expected.to belong_to(:product) }
  end

  describe 'validations' do
    it { is_expected.to validate_numericality_of(:quantity).is_greater_than(0) }
  end

  describe '#total_price' do
    it 'returns quantity multiplied by product price' do
      expected = cart_item.quantity * cart_item.product.price
      expect(cart_item.total_price).to eq(expected)
    end
  end

  describe '#payload_format' do
    subject(:payload) { cart_item.payload_format }

    it 'includes product id' do
      expect(payload[:id]).to eq(cart_item.product.id)
    end

    it 'includes product name' do
      expect(payload[:name]).to eq(cart_item.product.name)
    end

    it 'includes quantity' do
      expect(payload[:quantity]).to eq(cart_item.quantity)
    end

    it 'includes unit_price' do
      expect(payload[:unit_price]).to eq(cart_item.product.price)
    end

    it 'includes total_price' do
      expect(payload[:total_price]).to eq(cart_item.total_price)
    end
  end
end
