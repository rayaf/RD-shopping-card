# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'carts/show' do
  let(:product) { create(:product, name: 'Test Product', price: 10.0) }
  let(:cart)    { create(:cart) }

  before { create(:cart_item, cart: cart, product: product, quantity: 3) }

  context 'when cart has items' do
    subject(:json) { JSON.parse(rendered) }

    before do
      assign(:cart, cart)
      render
    end

    it 'exposes the cart id' do
      expect(json['id']).to eq(cart.id)
    end

    it 'exposes the total price of the cart' do
      expect(json['total_price']).to eq(30.0)
    end

    describe 'products array' do
      subject(:product_json) { json['products'].first }

      it { expect(product_json['id']).to eq(product.id) }
      it { expect(product_json['name']).to eq('Test Product') }
      it { expect(product_json['quantity']).to eq(3) }
      it { expect(product_json['price']).to eq(10.0) }
      it { expect(product_json['total_price']).to eq(30.0) }
    end
  end

  context 'when cart has no items' do
    subject(:json) { JSON.parse(rendered) }

    let(:empty_cart) { create(:cart) }

    before do
      assign(:cart, empty_cart)
      render
    end

    it 'returns an empty products list' do
      expect(json['products']).to be_empty
    end

    it 'returns total_price as zero' do
      expect(json['total_price']).to eq(0.0)
    end
  end
end
