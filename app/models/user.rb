class User < ApplicationRecord
  has_secure_password

  # Associations
  has_many :orders, dependent: :destroy
  has_many :subscriptions, dependent: :destroy

  # Validations
  validates :email, presence: true, uniqueness: { case_sensitive: false }
  validates :email, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :name, presence: true, on: :update

  # Callbacks
  before_save :downcase_email

  # Scopes
  scope :admins, -> { where(admin: true) }
  scope :customers, -> { where(admin: false) }

  private

  def downcase_email
    self.email = email.downcase if email.present?
  end
end
