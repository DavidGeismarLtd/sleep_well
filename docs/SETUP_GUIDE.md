# SleepWell E-Commerce Setup Guide

## Quick Start

### 1. Install Dependencies

```bash
bundle install
```

### 2. Setup Database

```bash
# Create and migrate database
bin/rails db:create db:migrate

# Seed initial data (admin user, products, sample waitlist)
bin/rails db:seed
```

### 3. Configure Stripe

#### A. Get Stripe API Keys

1. Sign up at https://stripe.com
2. Go to Developers → API Keys
3. Copy your test keys:
   - Publishable key (starts with `pk_test_`)
   - Secret key (starts with `sk_test_`)

#### B. Add Keys to Rails

**Option 1: Rails Credentials (Recommended)**

```bash
EDITOR="code --wait" bin/rails credentials:edit
```

Add:
```yaml
stripe:
  publishable_key: pk_test_xxxxx
  secret_key: sk_test_xxxxx
  webhook_secret: whsec_xxxxx  # Add this after webhook setup
```

**Option 2: Environment Variables**

```bash
export STRIPE_PUBLISHABLE_KEY=pk_test_xxxxx
export STRIPE_SECRET_KEY=sk_test_xxxxx
export STRIPE_WEBHOOK_SECRET=whsec_xxxxx
```

#### C. Create Products in Stripe

1. Go to Stripe Dashboard → Products
2. Create two products:

**Product 1: The Sleep Upgrade™**
- Name: The Sleep Upgrade™
- Price: £149.00 GBP
- Type: One-time
- Copy the Price ID (starts with `price_`)

**Product 2: Monthly Patch Refill**
- Name: Monthly Patch Refill
- Price: £39.00 GBP
- Type: Recurring (monthly)
- Copy the Price ID (starts with `price_`)

#### D. Update Database with Stripe IDs

```bash
bin/rails console
```

```ruby
# Update The Sleep Upgrade™
sleep_upgrade = Product.find_by(name: "The Sleep Upgrade™")
sleep_upgrade.update!(
  stripe_price_id: "price_xxxxx",  # Replace with your Price ID
  stripe_product_id: "prod_xxxxx"  # Replace with your Product ID
)

# Update Monthly Patch Refill
monthly_refill = Product.find_by(name: "Monthly Patch Refill")
monthly_refill.update!(
  stripe_price_id: "price_xxxxx",  # Replace with your Price ID
  stripe_product_id: "prod_xxxxx"  # Replace with your Product ID
)
```

#### E. Setup Webhooks (for local development)

**Using Stripe CLI (Recommended)**

```bash
# Install Stripe CLI
brew install stripe/stripe-cli/stripe

# Login
stripe login

# Forward webhooks to local server
stripe listen --forward-to localhost:3000/webhooks/stripe
```

Copy the webhook signing secret (starts with `whsec_`) and add it to your credentials.

**For Production**

1. Go to Stripe Dashboard → Developers → Webhooks
2. Add endpoint: `https://yourdomain.com/webhooks/stripe`
3. Select events:
   - `checkout.session.completed`
   - `invoice.paid`
   - `invoice.payment_failed`
   - `customer.subscription.created`
   - `customer.subscription.updated`
   - `customer.subscription.deleted`
4. Copy webhook signing secret to production credentials

### 4. Start the Application

```bash
bin/dev
```

Visit: http://localhost:3000

## Test Accounts

**Admin Access:**
- URL: http://localhost:3000/admin
- Email: admin@sleepwell.com
- Password: password123

**Customer Account:**
- Email: customer@example.com
- Password: password123

## Testing Stripe Payments

Use these test card numbers:

- **Success:** 4242 4242 4242 4242
- **Decline:** 4000 0000 0000 0002
- **3D Secure:** 4000 0025 0000 3155

Any future expiry date and any 3-digit CVC.

## Troubleshooting

### Bundle Install Issues

If bundle install hangs:
```bash
bundle config set --local jobs 4
bundle install
```

### Database Connection Issues

Check PostgreSQL is running:
```bash
brew services list
brew services start postgresql
```

### Stripe Webhook Issues

Make sure Stripe CLI is forwarding:
```bash
stripe listen --forward-to localhost:3000/webhooks/stripe
```

### Missing Credentials

If you see "missing credentials" error:
```bash
EDITOR="code --wait" bin/rails credentials:edit
```

## Next Steps

1. ✅ Complete Stripe setup
2. ✅ Test waitlist signup at http://localhost:3000
3. ✅ Test checkout at http://localhost:3000/upgrade
4. ✅ Test subscription management
5. ✅ Explore admin panel at http://localhost:3000/admin

## Support

See [README.md](../README.md) for full documentation.

