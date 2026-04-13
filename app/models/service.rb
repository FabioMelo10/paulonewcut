class Service < ApplicationRecord
  has_many :appointments, dependent: :restrict_with_exception

  validates :name, presence: true


  attribute :active, :boolean, default: true
end
