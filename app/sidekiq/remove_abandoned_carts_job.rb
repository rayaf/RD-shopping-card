# frozen_string_literal: true

class RemoveAbandonedCartsJob
  include Sidekiq::Job

  def perform
    inactive_carts = Cart.abandoned.abandoned
    Cart.abandoned.abandoned.find_each(&:destroy!)
    Rails.logger.info(
      "[#{self.class.name}]: #{inactive_carts.count} was destroyed"
    )
  end
end
