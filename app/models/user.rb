class User < ApplicationRecord

  
  
  has_many :properties, foreign_key: "host_id", dependent: :destroy
  has_secure_password
  validates :email, presence: true, uniqueness: true

  
  ROLE_GUEST = 0
  ROLE_HOST = 1
  
  
  
  def guest?
    role == ROLE_GUEST
  end

  def host?
    role == ROLE_HOST
  end
end
