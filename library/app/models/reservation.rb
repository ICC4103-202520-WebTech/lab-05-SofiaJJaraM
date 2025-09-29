class Reservation < ApplicationRecord
  belongs_to :guest
  belongs_to :room
  has_many :service_usages, dependent: :destroy
  has_one :invoice, dependent: :destroy

  validates :code, presence: true, uniqueness: true
  validates :check_in, presence: true
  validates :check_out, presence: true
end