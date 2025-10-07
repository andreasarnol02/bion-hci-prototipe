class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable, :confirmable

  has_many :reservations, dependent: :destroy
  has_many :reviews, dependent: :destroy
  has_many :favorites, dependent: :destroy
  has_many :favorite_restaurants, through: :favorites, source: :restaurant

  validates :name, presence: true, length: { minimum: 2, maximum: 100 }
  validates :preferred_language, inclusion: { in: %w[en id] }, allow_blank: true
  validates :phone, format: { with: /\A[\+]?[0-9][\d\s\-\(\)]{7,15}\z/,
                                 message: "must be a valid phone number" }, allow_blank: true

  before_save :set_default_language

  private

  def set_default_language
    self.preferred_language ||= "en"
  end
end
