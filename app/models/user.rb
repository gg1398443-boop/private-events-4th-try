class User < ApplicationRecord
  has_secure_password
  has_many :sessions, dependent: :destroy
  has_many :hosted_events, class_name: "Event", foreign_key: "host_id"
  has_many :booked_events, class_name: "Event", foreign_key: "guest_id"

  normalizes :email_address, with: ->(e) { e.strip.downcase }
end
