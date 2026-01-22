class Subscription < ApplicationRecord
  # Associations
  belongs_to :user

  # Validations
  validates :stripe_subscription_id, presence: true, uniqueness: true
  validates :stripe_customer_id, presence: true
  validates :status, presence: true, inclusion: { in: %w[active paused canceled incomplete incomplete_expired past_due trialing unpaid] }

  # Scopes
  scope :active, -> { where(status: "active") }
  scope :paused, -> { where(status: "paused") }
  scope :canceled, -> { where(status: "canceled") }
  scope :recent, -> { order(created_at: :desc) }

  # Status checks
  def active?
    status == "active"
  end

  def paused?
    status == "paused"
  end

  def canceled?
    status == "canceled"
  end

  # Status transitions
  def pause!
    update!(status: "paused", paused_at: Time.current)
  end

  def resume!
    update!(status: "active", paused_at: nil)
  end

  def cancel!
    update!(status: "canceled", canceled_at: Time.current)
  end

  # Next billing information
  def next_billing_date
    current_period_end
  end

  def days_until_next_billing
    return nil unless current_period_end
    ((current_period_end - Time.current) / 1.day).to_i
  end
end

