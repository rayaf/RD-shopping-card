# frozen_string_literal: true

require 'rails_helper'

RSpec.describe RemoveAbandonedCartsJob, type: :job do
  describe '#perform' do
    let!(:abandoned_cart) { create(:cart, :abandoned) }
    let!(:active_cart)    { create(:cart) }

    it 'destroys abandoned carts' do
      expect { described_class.new.perform }.to change(Cart, :count).by(-1)
    end

    it 'destroys the correct cart' do
      described_class.new.perform
      expect(Cart.exists?(abandoned_cart.id)).to be(false)
    end

    it 'does not destroy active carts' do
      described_class.new.perform
      expect(Cart.exists?(active_cart.id)).to be(true)
    end

    it 'logs the number of carts destroyed' do
      allow(Rails.logger).to receive(:info)
      described_class.new.perform
      expect(Rails.logger).to have_received(:info).with(/RemoveAbandonedCartsJob/)
    end
  end
end
