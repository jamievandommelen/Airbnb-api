class Property < ApplicationRecord
  belongs_to :host, class_name: "User", foreign_key: "host_id"
  # has_many :bookings, dependent: :destroy
end
