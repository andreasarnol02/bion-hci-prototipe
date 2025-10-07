class AdminUser < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :recoverable, :rememberable, :validatable,
         :confirmable, :lockable, :trackable

  # Validations
  validates :name, presence: true, length: { minimum: 2, maximum: 100 }
  validates :role, inclusion: { in: %w[admin super_admin manager] }
  validates :email, presence: true, uniqueness: true

  # Scopes
  scope :active, -> { where(active: true) }
  scope :inactive, -> { where(active: false) }
  scope :by_role, ->(role) { where(role: role) }

  # Enums for roles
  ROLES = %w[admin super_admin manager].freeze

  # Instance methods
  def active_for_authentication?
    super && active?
  end

  def inactive_message
    active? ? super : :account_inactive
  end

  def super_admin?
    role == "super_admin"
  end

  def manager?
    role == "manager"
  end

  def display_name
    name.present? ? name : email
  end

  def can_manage_users?
    super_admin?
  end

  def can_manage_restaurants?
    %w[admin super_admin manager].include?(role)
  end

  def can_manage_reservations?
    %w[admin super_admin manager].include?(role)
  end
end
