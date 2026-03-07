# frozen_string_literal: true

require 'rails_helper'

RSpec.describe Cart do
  subject(:cart) { build(:cart) }

  describe 'associations' do
    it { is_expected.to have_many(:cart_items).dependent(:destroy) }
    it { is_expected.to have_many(:products).through(:cart_items) }
  end

  describe 'validations' do
    it do
      expect(cart).to validate_numericality_of(:total_price).is_greater_than_or_equal_to(0)
    end
  end

  describe 'enums' do
    it { expect(described_class.statuses.keys).to match_array(%w[active abandoned]) }
  end

  describe 'scopes' do
    describe '.inactive' do
      let!(:inactive_cart) { create(:cart, :inactive) }
      let!(:active_cart)   { create(:cart) }

      it 'includes carts without interaction for over 3 hours' do
        expect(described_class.inactive).to include(inactive_cart)
      end

      it 'excludes recently updated carts' do
        expect(described_class.inactive).not_to include(active_cart)
      end
    end

    describe '.abandoned' do
      let!(:abandoned_cart) { create(:cart, :abandoned) }
      let!(:active_cart)    { create(:cart) }

      it 'includes carts not updated in over 7 days' do
        expect(described_class.abandoned).to include(abandoned_cart)
      end

      it 'excludes recently updated carts' do
        expect(described_class.abandoned).not_to include(active_cart)
      end
    end
  end

  describe '#calculate_total' do
    let(:cart)    { create(:cart) }
    let(:product) { create(:product, price: 10.0) }

    before { create(:cart_item, cart: cart, product: product, quantity: 3) }

    it 'returns the sum of quantity * price across all items' do
      expect(cart.calculate_total).to eq(30.0)
    end

    context 'when cart has no items' do
      let(:empty_cart) { create(:cart) }

      it 'returns zero' do
        expect(empty_cart.calculate_total).to eq(0)
      end
    end
  end

  describe '#touch_interaction!' do
    context 'when cart is abandoned' do
      subject(:cart) { create(:cart, :abandoned) }

      it 'restores the cart to active status' do
        expect do
          cart.touch_interaction!
        end.to change(cart, :status).from('abandoned').to('active')
      end
    end

    context 'when cart is already active' do
      subject(:cart) { create(:cart) }

      it 'does not change the status' do
        expect { cart.touch_interaction! }.not_to change(cart, :status)
      end
    end
  end
end
