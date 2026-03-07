# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'Carts' do
  let!(:product) { create(:product) }

  describe 'GET /cart' do
    context 'when a cart already exists in session' do
      before do
        post '/cart', params: { product_id: product.id, quantity: 1 }, as: :json
        get '/cart', as: :json
      end

      it { expect(response).to have_http_status(:ok) }

      it 'returns the cart with products' do
        expect(response.parsed_body['products'].first['id']).to eq(product.id)
      end
    end

    context 'when no cart exists in session' do
      before { get '/cart', as: :json }

      it { expect(response).to have_http_status(:ok) }

      it 'creates a new empty cart' do
        expect(session[:cart_id]).to be_present
      end
    end
  end

  describe 'POST /cart' do
    let(:params) { { product_id: product.id, quantity: 2 } }

    context 'with valid params' do
      it 'returns status ok' do
        post '/cart', params: params, as: :json
        expect(response).to have_http_status(:ok)
      end

      it 'persists the cart_id in session' do
        post '/cart', params: params, as: :json
        expect(session[:cart_id]).to be_present
      end

      it 'adds a new cart item' do
        expect { post '/cart', params: params, as: :json }.to change(CartItem, :count).by(1)
      end

      it 'returns the cart with the added product' do
        post '/cart', params: params, as: :json
        expect(response.parsed_body['products'].first['quantity']).to eq(2)
      end
    end

    context 'with quantity zero or negative' do
      let(:params) { { product_id: product.id, quantity: 0 } }

      it do
        post '/cart', params: params, as: :json
        expect(response).to have_http_status(:unprocessable_entity)
      end
    end
  end

  describe 'POST /cart/add_item' do
    let(:params) { { product_id: product.id, quantity: 1 } }

    before { post '/cart', params: params, as: :json }

    context 'when product already exists in cart' do
      it 'does not create a duplicate cart item' do
        expect { post '/cart/add_item', params: params, as: :json }
          .not_to change(CartItem, :count)
      end

      it 'increments the quantity of the existing item' do
        expect { post '/cart/add_item', params: params, as: :json }
          .to change { CartItem.last.quantity }.by(1)
      end
    end

    context 'when adding a different product' do
      let(:another_product) { create(:product) }

      it 'creates a new cart item' do
        expect do
          post '/cart/add_item', params: { product_id: another_product.id, quantity: 2 },
            as: :json
        end.to change(CartItem, :count).by(1)
      end
    end
  end

  describe 'DELETE /cart/:product_id' do
    before { post '/cart', params: { product_id: product.id, quantity: 1 }, as: :json }

    context 'when product exists in cart' do
      it 'removes the cart item', :aggregate_failures do
        expect do
          delete "/cart/#{product.id}", as: :json
        end.to change(CartItem, :count).by(-1)
        expect(response).to have_http_status(:ok)
      end
    end

    context 'when product is not in cart' do
      it 'returns not_found status' do
        delete '/cart/999', as: :json
        expect(response).to have_http_status(:not_found)
      end

      it 'returns a descriptive error message' do
        delete '/cart/999', as: :json
        expect(response.parsed_body['error']).to eq('Product not found in cart.')
      end
    end
  end
end
