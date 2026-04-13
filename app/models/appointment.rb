class Appointment < ApplicationRecord
  belongs_to :client
  belongs_to :service

  enum :status, {
    scheduled: 0,
    completed: 1,
    canceled: 2
  }

  validates :scheduled_at, presence: true
end
