# frozen_string_literal: true

require 'rails_helper'

RSpec.describe '/products' do
  describe 'GET /products' do
    before { create_list(:product, 3) }

    it 'returns status ok' do
      get products_url, as: :json
      expect(response).to have_http_status(:ok)
    end

    it 'returns all products' do
      get products_url, as: :json
      expect(response.parsed_body.size).to eq(3)
    end
  end

  describe 'GET /products/:id' do
    let(:product) { create(:product) }

    it 'returns status ok' do
      get product_url(product), as: :json
      expect(response).to have_http_status(:ok)
    end

    it 'returns the requested product' do
      get product_url(product), as: :json
      expect(response.parsed_body['id']).to eq(product.id)
    end
  end

  describe 'POST /products' do
    context 'with valid params' do
      let(:params) { { product: attributes_for(:product) } }

      it 'creates a new product' do
        expect { post products_url, params: params, as: :json }
          .to change(Product, :count).by(1)
      end

      it 'returns status created' do
        post products_url, params: params, as: :json
        expect(response).to have_http_status(:created)
      end

      it 'returns the created product' do
        post products_url, params: params, as: :json
        expect(response.parsed_body['name']).to eq(params[:product][:name])
      end
    end

    context 'with invalid params' do
      let(:params) { { product: attributes_for(:product, :invalid) } }

      it 'does not create a product' do
        expect { post products_url, params: params, as: :json }
          .not_to change(Product, :count)
      end

      it 'returns status unprocessable_entity' do
        post products_url, params: params, as: :json
        expect(response).to have_http_status(:unprocessable_entity)
      end
    end
  end

  describe 'PATCH /products/:id' do
    let(:product) { create(:product) }

    context 'with valid params' do
      let(:params) { { product: { name: 'Updated name', price: 99.0 } } }

      it 'updates the product' do
        patch product_url(product), params: params, as: :json
        expect(product.reload.name).to eq('Updated name')
      end

      it 'returns status ok' do
        patch product_url(product), params: params, as: :json
        expect(response).to have_http_status(:ok)
      end

      it 'returns the updated product' do
        patch product_url(product), params: params, as: :json
        expect(response.parsed_body['name']).to eq('Updated name')
      end
    end

    context 'with invalid params' do
      let(:params) { { product: attributes_for(:product, :invalid) } }

      it 'does not update the product' do
        original_name = product.name
        patch product_url(product), params: params, as: :json
        expect(product.reload.name).to eq(original_name)
      end

      it 'returns status unprocessable_entity' do
        patch product_url(product), params: params, as: :json
        expect(response).to have_http_status(:unprocessable_entity)
      end
    end
  end

  describe 'DELETE /products/:id' do
    let!(:product) { create(:product) }

    it 'destroys the product' do
      expect { delete product_url(product), as: :json }
        .to change(Product, :count).by(-1)
    end

    it 'returns status no_content' do
      delete product_url(product), as: :json
      expect(response).to have_http_status(:no_content)
    end
  end
end
