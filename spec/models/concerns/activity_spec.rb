# frozen_string_literal: true

require 'rails_helper'

RSpec.describe Activity do
  let(:cart) { create(:cart) }

  describe 'initial state' do
    it 'starts as active' do
      expect(cart).to be_active
    end
  end

  describe 'states' do
    it 'has active state' do
      expect(cart.status).to eq('active')
    end

    it 'has abandoned state' do
      cart.mark_as_abandoned!
      expect(cart.status).to eq('abandoned')
    end
  end

  describe 'events' do
    describe '#mark_as_abandoned!' do
      it 'changes status to abandoned' do
        expect do
          cart.mark_as_abandoned!
        end.to change(cart, :status).from('active').to('abandoned')
      end

      it 'cannot be called when already abandoned' do
        cart.mark_as_abandoned!
        expect { cart.mark_as_abandoned! }.to raise_error(AASM::InvalidTransition)
      end
    end

    describe '#restore!' do
      before { cart.mark_as_abandoned! }

      it 'changes status back to active' do
        expect { cart.restore! }.to change(cart, :status).from('abandoned').to('active')
      end

      it 'cannot be called when already active' do
        cart.restore!
        expect { cart.restore! }.to raise_error(AASM::InvalidTransition)
      end
    end
  end
end
