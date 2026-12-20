class User < ApplicationRecord
  has_many :listings, dependent: :destroy
  has_many :favorites, dependent: :destroy
has_many :favorite_listings, through: :favorites, source: :listing
has_many :sent_messages, class_name:"Message"
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable
end
