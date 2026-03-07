# frozen_string_literal: true

require 'rails_helper'

RSpec.describe MarkCartAsAbandonedJob, type: :job do
  describe '#perform' do
    let!(:inactive_cart) { create(:cart, :inactive) }
    let!(:active_cart)   { create(:cart) }

    it 'marks inactive carts as abandoned' do
      described_class.new.perform
      expect(inactive_cart.reload.status).to eq('abandoned')
    end

    it 'does not mark recently active carts as abandoned' do
      described_class.new.perform
      expect(active_cart.reload.status).to eq('active')
    end

    it 'logs the number of carts marked as abandoned' do
      allow(Rails.logger).to receive(:info)
      described_class.new.perform
      expect(Rails.logger).to have_received(:info).with(/MarkCartAsAbandonedJob/)
    end
  end
end
