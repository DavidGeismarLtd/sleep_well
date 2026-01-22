# SleepWell E-Commerce - Quick Start Guide

Get the SleepWell e-commerce platform running in 5 minutes.

## Prerequisites

- Ruby 3.3+
- PostgreSQL running
- Stripe account (free test account)

## Step 1: Install & Setup (2 minutes)

```bash
# Install dependencies
bundle install

# Setup database
bin/rails db:create db:migrate db:seed
```

## Step 2: Configure Stripe (2 minutes)

### Get Your Stripe Keys

1. Go to https://dashboard.stripe.com/test/apikeys
2. Copy your **Publishable key** (starts with `pk_test_`)
3. Copy your **Secret key** (starts with `sk_test_`)

### Add Keys to Rails

```bash
# Open credentials file
EDITOR="code --wait" bin/rails credentials:edit
```

Add this:
```yaml
stripe:
  publishable_key: pk_test_YOUR_KEY_HERE
  secret_key: sk_test_YOUR_KEY_HERE
```

Save and close.

### Create Products in Stripe

1. Go to https://dashboard.stripe.com/test/products
2. Click "Add product"

**Product 1:**
- Name: `The Sleep Upgrade™`
- Price: `149` GBP
- Type: One-time
- Click "Save product"
- Copy the **Price ID** (starts with `price_`)

**Product 2:**
- Name: `Monthly Patch Refill`
- Price: `39` GBP
- Type: Recurring (monthly)
- Click "Save product"
- Copy the **Price ID** (starts with `price_`)

### Update Database with Stripe IDs

```bash
bin/rails console
```

```ruby
# Update The Sleep Upgrade™
Product.find_by(name: "The Sleep Upgrade™").update!(
  stripe_price_id: "price_YOUR_PRICE_ID_HERE"
)

# Update Monthly Patch Refill
Product.find_by(name: "Monthly Patch Refill").update!(
  stripe_price_id: "price_YOUR_PRICE_ID_HERE"
)

exit
```

## Step 3: Setup Webhooks (1 minute)

### Install Stripe CLI

```bash
brew install stripe/stripe-cli/stripe
stripe login
```

### Forward Webhooks (keep this running in a separate terminal)

```bash
stripe listen --forward-to localhost:3000/webhooks/stripe
```

Copy the webhook signing secret (starts with `whsec_`) and add it to credentials:

```bash
EDITOR="code --wait" bin/rails credentials:edit
```

Add:
```yaml
stripe:
  publishable_key: pk_test_...
  secret_key: sk_test_...
  webhook_secret: whsec_YOUR_SECRET_HERE  # Add this line
```

## Step 4: Start the App

```bash
bin/dev
```

Visit: **http://localhost:3000**

## Test Accounts

**Admin:**
- URL: http://localhost:3000/admin
- Email: `admin@sleepwell.com`
- Password: `password123`

**Customer:**
- Email: `customer@example.com`
- Password: `password123`

## Test the Checkout

1. Go to http://localhost:3000/upgrade
2. Click "Begin Your Upgrade"
3. Use test card: `4242 4242 4242 4242`
4. Any future expiry, any CVC
5. Complete checkout
6. You'll be redirected to success page

## What to Test

✅ **Waitlist:** http://localhost:3000 - Submit your email
✅ **Product Page:** http://localhost:3000/sleep-upgrade - Explore the product
✅ **Checkout:** http://localhost:3000/upgrade - Make a test purchase
✅ **Account:** http://localhost:3000/account - View orders & subscriptions
✅ **Admin:** http://localhost:3000/admin - View dashboard

## Troubleshooting

**"Bundle install hangs"**
```bash
bundle config set --local jobs 4
bundle install
```

**"Can't connect to database"**
```bash
brew services start postgresql
```

**"Stripe error"**
- Check your API keys in credentials
- Make sure webhook forwarding is running
- Check Stripe Dashboard for errors

**"Missing credentials"**
```bash
EDITOR="code --wait" bin/rails credentials:edit
```

## Next Steps

📖 Read the full documentation:
- `README.md` - Complete setup guide
- `docs/SETUP_GUIDE.md` - Detailed setup instructions
- `docs/TESTING_CHECKLIST.md` - Comprehensive testing guide
- `docs/PRD.md` - Product requirements

🎨 Customize the brand:
- Edit views in `app/views/`
- Modify colors in Tailwind classes
- Update copy to match your brand voice

🚀 Deploy to production:
- See `README.md` for deployment instructions
- Use Kamal for Docker deployment
- Configure production Stripe keys

## Support

Questions? Check the docs or create an issue.

**Happy selling! 🌙**
