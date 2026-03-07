class Shift < ApplicationRecord
  belongs_to :assignment

  enum :status, { pending: 1, started: 2, finished: 3 }, default: :pending
end
