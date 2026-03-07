# frozen_string_literal: true

class CartsController < ApplicationController
  before_action :set_or_create_cart, only: %i[create add_item show remove_item]

  def show
    render :show
  end

  def create
    add_or_update_product
  end

  def add_item
    add_or_update_product
  end

  def remove_item
    cart_item = @cart.cart_items.find_by(product_id: params[:product_id])

    if cart_item
      cart_item.destroy
      @cart.touch_interaction!
      render :show
    else
      render json: { error: 'Product not found in cart.' }, status: :not_found
    end
  end

  private

  def add_or_update_product
    product_id = params[:product_id]
    quantity = params[:quantity].to_i

    if quantity <= 0
      return render json: { error: 'The quantity must be greater than zero.' },
        status: :unprocessable_entity
    end

    cart_item = @cart.cart_items.find_or_initialize_by(product_id: product_id)

    cart_item.quantity = cart_item.new_record? ? quantity : (cart_item.quantity + quantity)

    if cart_item.save
      @cart.touch_interaction!
      render :show
    else
      render json: { errors: cart_item.errors }, status: :unprocessable_entity
    end
  end

  def set_or_create_cart
    @cart = Cart.find_by(id: session[:cart_id]) if session[:cart_id]
    return if @cart

    @cart = Cart.create!(total_price: 0)
    session[:cart_id] = @cart.id
  end
end
