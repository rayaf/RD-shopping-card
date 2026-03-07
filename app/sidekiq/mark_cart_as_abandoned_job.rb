# frozen_string_literal: true

class MarkCartAsAbandonedJob
  include Sidekiq::Job

  def perform
    inactive_carts = Cart.active.inactive
    inactive_carts.find_each(&:mark_as_abandoned!)
    Rails.logger.info(
      "[#{self.class.name}]: #{inactive_carts.count} was marked as inactive"
    )
  end
end
