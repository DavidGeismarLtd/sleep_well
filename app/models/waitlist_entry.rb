class WaitlistEntry < ApplicationRecord
  # Validations
  validates :email, presence: true, uniqueness: { case_sensitive: false }
  validates :email, format: { with: URI::MailTo::EMAIL_REGEXP }

  # Callbacks
  before_save :downcase_email

  # Scopes
  scope :unconverted, -> { where(converted: false) }
  scope :converted, -> { where(converted: true) }
  scope :recent, -> { order(created_at: :desc) }

  # Instance methods
  def mark_as_converted!
    update!(converted: true, converted_at: Time.current)
  end

  private

  def downcase_email
    self.email = email.downcase if email.present?
  end
end

