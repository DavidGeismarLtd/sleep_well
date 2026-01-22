class Order < ApplicationRecord
  # Associations
  belongs_to :user

  # Validations
  validates :total_cents, presence: true, numericality: { greater_than_or_equal_to: 0 }
  validates :status, presence: true, inclusion: { in: %w[pending paid fulfilled refunded canceled] }

  # Scopes
  scope :pending, -> { where(status: "pending") }
  scope :paid, -> { where(status: "paid") }
  scope :fulfilled, -> { where(status: "fulfilled") }
  scope :recent, -> { order(created_at: :desc) }

  # Money handling
  def total
    Money.new(total_cents, "GBP")
  end

  def total=(amount)
    if amount.is_a?(Money)
      self.total_cents = amount.cents
    else
      self.total_cents = (amount.to_f * 100).to_i
    end
  end

  def formatted_total
    "£#{total_cents / 100}"
  end

  # Status transitions
  def mark_as_paid!
    update!(status: "paid")
  end

  def mark_as_fulfilled!
    update!(status: "fulfilled")
  end

  def mark_as_refunded!
    update!(status: "refunded")
  end

  # Shipping address as single string
  def shipping_address
    [
      shipping_address_line1,
      shipping_address_line2,
      shipping_city,
      shipping_state,
      shipping_postal_code,
      shipping_country
    ].compact.join(", ")
  end
end

