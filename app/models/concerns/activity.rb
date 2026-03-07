# frozen_string_literal: true

module Activity
  extend ActiveSupport::Concern

  included do
    include AASM

    aasm column: 'status' do
      state :active, initial: true
      state :abandoned

      event :mark_as_abandoned do
        transitions from: :active, to: :abandoned
      end

      event :restore do
        transitions from: :abandoned, to: :active
      end
    end
  end
end
