class Product < ApplicationRecord
  # Validations
  validates :name, presence: true
  validates :price_cents, presence: true, numericality: { greater_than_or_equal_to: 0 }
  validates :product_type, presence: true, inclusion: { in: %w[one_time subscription] }

  # Scopes
  scope :active, -> { where(active: true) }
  scope :one_time, -> { where(product_type: "one_time") }
  scope :subscription, -> { where(product_type: "subscription") }

  # Money handling
  def price
    Money.new(price_cents, "GBP")
  end

  def price=(amount)
    if amount.is_a?(Money)
      self.price_cents = amount.cents
    else
      self.price_cents = (amount.to_f * 100).to_i
    end
  end

  def formatted_price
    "£#{price_cents / 100}"
  end
end

