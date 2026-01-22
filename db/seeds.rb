# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).

puts "Seeding database..."

# Create admin user
admin = User.find_or_create_by!(email: "admin@sleepwell.com") do |user|
  user.name = "Admin"
  user.password = "password123"
  user.password_confirmation = "password123"
  user.admin = true
end
puts "✓ Created admin user: #{admin.email}"

# Create test customer
customer = User.find_or_create_by!(email: "customer@example.com") do |user|
  user.name = "Test Customer"
  user.password = "password123"
  user.password_confirmation = "password123"
  user.admin = false
end
puts "✓ Created test customer: #{customer.email}"

# Create products
sleep_upgrade = Product.find_or_create_by!(name: "The Sleep Upgrade™") do |product|
  product.description = "A boxed, subscription-based ritual. Opening it should feel like opening something personal."
  product.price_cents = 14900 # £149
  product.product_type = "one_time"
  product.active = true
  # Note: stripe_price_id and stripe_product_id should be set after creating products in Stripe
end
puts "✓ Created product: #{sleep_upgrade.name} (£#{sleep_upgrade.price_cents / 100})"

monthly_refill = Product.find_or_create_by!(name: "Monthly Patch Refill") do |product|
  product.description = "Monthly refill of sleep patches and wind-down formula."
  product.price_cents = 3900 # £39
  product.product_type = "subscription"
  product.active = true
  # Note: stripe_price_id and stripe_product_id should be set after creating products in Stripe
end
puts "✓ Created product: #{monthly_refill.name} (£#{monthly_refill.price_cents / 100}/month)"

# Create sample waitlist entries
5.times do |i|
  WaitlistEntry.find_or_create_by!(email: "waitlist#{i + 1}@example.com") do |entry|
    entry.source = [ "direct", "instagram", "twitter", "google" ].sample
    entry.converted = false
  end
end
puts "✓ Created 5 sample waitlist entries"

puts "\n✅ Seeding complete!"
puts "\nAdmin credentials:"
puts "  Email: admin@sleepwell.com"
puts "  Password: password123"
puts "\nCustomer credentials:"
puts "  Email: customer@example.com"
puts "  Password: password123"
puts "\n⚠️  Remember to:"
puts "  1. Set up Stripe API keys in Rails credentials"
puts "  2. Create products in Stripe and update stripe_price_id in products"
puts "  3. Configure webhook endpoint in Stripe dashboard"
