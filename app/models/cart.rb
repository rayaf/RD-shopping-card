# frozen_string_literal: true

class Cart < ApplicationRecord
  include Activity

  before_validation :set_default_total_price, on: :create

  STATUSES = %w[active abandoned].freeze

  has_many :cart_items, dependent: :destroy
  has_many :products, through: :cart_items

  enum :status, STATUSES.zip(STATUSES).to_h, default: 'active'

  validates :total_price, numericality: { greater_than_or_equal_to: 0 }

  scope :inactive, -> { where(updated_at: ..3.hours.ago) }
  scope :abandoned, -> { where(updated_at: ..7.days.ago) }

  def touch_interaction!
    restore! if abandoned?
  end

  def calculate_total
    cart_items.includes(:product).sum do |item|
      item.quantity * item.product.price
    end
  end

  private

  def set_default_total_price
    self.total_price ||= 0.0
  end
end
