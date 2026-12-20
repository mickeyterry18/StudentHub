class Listing < ApplicationRecord
  belongs_to :user

  has_many_attached :images

  has_many :favorites, dependent: :destroy

  validates :title, presence: true
  validates :price, presence: true
  validates :category, presence: true
end