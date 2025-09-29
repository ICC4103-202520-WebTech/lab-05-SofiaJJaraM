class Room < ApplicationRecord
    has_many :reservations, dependent: :destroy

    validates :number, presence: true, uniqueness: true
    validates :price, numericality: { greater_than_or_equal_to: 0 }
end
