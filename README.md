# SleepWell E-Commerce Platform

A premium sleep enhancement brand e-commerce platform built with Rails 8. Positioned as "night ownership" - selling sleep as an upgrade, not recovery.

## Brand Positioning

- **Tagline:** Sleep is not recovery. Sleep is an upgrade.
- **Aesthetic:** Deep blacks, warm shadows, minimal design
- **Target:** Premium customers seeking transformative sleep experiences
- **Core Product:** The Sleep Upgrade™ subscription box (£149 initial, £39 monthly refills)

## Features

### Customer-Facing
- ✅ Waitlist landing page with email collection
- ✅ Premium product details page with conversion-focused design
- ✅ One-click checkout (Stripe integration)
- ✅ User authentication and account management
- ✅ Subscription management (pause, resume, cancel)
- ✅ Stripe Customer Portal for billing
- ✅ Order history and tracking

### Admin Panel
- ✅ Dashboard with revenue metrics
- ✅ Order management
- ✅ Subscription management
- ✅ Customer management
- ✅ Waitlist management with CSV export

## Tech Stack

- **Framework:** Rails 8.1.2
- **Database:** PostgreSQL
- **Authentication:** bcrypt (has_secure_password)
- **Payments:** Stripe API
- **Frontend:** Turbo Rails + Stimulus + Tailwind CSS
- **Background Jobs:** Solid Queue
- **Deployment:** Kamal (Docker)

## Prerequisites

- Ruby 3.3+
- PostgreSQL 14+
- Node.js 18+ (for asset compilation)
- Stripe account

## Setup Instructions

### 1. Clone and Install Dependencies

```bash
git clone <repository-url>
cd sleep_well
bundle install
```

### 2. Database Setup

```bash
# Create databases
bin/rails db:create

# Run migrations
bin/rails db:migrate

# Seed initial data
bin/rails db:seed
```

### 3. Configure Stripe

#### Create Stripe Products

1. Log in to your Stripe Dashboard
2. Create two products:
   - **The Sleep Upgrade™** (one-time payment: £149)
   - **Monthly Patch Refill** (recurring: £39/month)
3. Copy the Price IDs

#### Update Products with Stripe IDs

```ruby
# In Rails console (bin/rails console)
sleep_upgrade = Product.find_by(name: "The Sleep Upgrade™")
sleep_upgrade.update(
  stripe_price_id: "price_xxxxx",
  stripe_product_id: "prod_xxxxx"
)

monthly_refill = Product.find_by(name: "Monthly Patch Refill")
monthly_refill.update(
  stripe_price_id: "price_xxxxx",
  stripe_product_id: "prod_xxxxx"
)
```

#### Set Stripe API Keys

```bash
# Edit credentials
EDITOR="code --wait" bin/rails credentials:edit

# Add the following:
stripe:
  publishable_key: pk_test_xxxxx
  secret_key: sk_test_xxxxx
  webhook_secret: whsec_xxxxx
```

Or use environment variables:
```bash
export STRIPE_PUBLISHABLE_KEY=pk_test_xxxxx
export STRIPE_SECRET_KEY=sk_test_xxxxx
export STRIPE_WEBHOOK_SECRET=whsec_xxxxx
```

#### Configure Stripe Webhooks

1. In Stripe Dashboard, go to Developers → Webhooks
2. Add endpoint: `https://yourdomain.com/webhooks/stripe`
3. Select events:
   - `checkout.session.completed`
   - `invoice.paid`
   - `invoice.payment_failed`
   - `customer.subscription.created`
   - `customer.subscription.updated`
   - `customer.subscription.deleted`
4. Copy the webhook signing secret to credentials

### 4. Run the Application

```bash
# Development server
bin/dev

# Or separately:
bin/rails server
bin/rails tailwindcss:watch
```

Visit: http://localhost:3000

### 5. Test Accounts

**Admin:**
- Email: admin@sleepwell.com
- Password: password123
- Access: http://localhost:3000/admin

**Customer:**
- Email: customer@example.com
- Password: password123

## Testing Stripe Integration

Use Stripe test cards:
- Success: `4242 4242 4242 4242`
- Decline: `4000 0000 0000 0002`
- 3D Secure: `4000 0025 0000 3155`

## Key Routes

### Public
- `/` - Waitlist landing page
- `/sleep-upgrade` - Product details page
- `/upgrade` - One-click checkout
- `/login` - User login
- `/signup` - User registration

### Authenticated
- `/account` - Account dashboard
- `/subscriptions` - Subscription management
- `/billing` - Stripe billing portal

### Admin
- `/admin` - Admin dashboard
- `/admin/orders` - Order management
- `/admin/subscriptions` - Subscription management
- `/admin/customers` - Customer management
- `/admin/waitlist_entries` - Waitlist management

### Webhooks
- `/webhooks/stripe` - Stripe webhook endpoint

## Deployment

### Using Kamal

```bash
# Setup
bin/kamal setup

# Deploy
bin/kamal deploy

# Check status
bin/kamal app logs
```

### Environment Variables (Production)

Required:
- `RAILS_MASTER_KEY` - Rails credentials key
- `STRIPE_SECRET_KEY` - Stripe secret key
- `STRIPE_PUBLISHABLE_KEY` - Stripe publishable key
- `STRIPE_WEBHOOK_SECRET` - Stripe webhook secret
- `DATABASE_URL` - PostgreSQL connection string

## Development

### Running Tests

```bash
# Run all tests
bin/rails test

# Run specific test
bin/rails test test/models/user_test.rb
```

### Code Quality

```bash
# Rubocop
bin/rubocop

# Brakeman (security)
bin/brakeman

# Bundle audit
bin/bundler-audit
```

## Documentation

- [Product Requirements Document](docs/PRD.md) - Detailed feature specifications
- [Stripe Integration Guide](https://stripe.com/docs/payments/checkout)
- [Rails 8 Guides](https://guides.rubyonrails.org/)

## Support

For issues or questions, contact: support@sleepwell.com

## License

Proprietary - All rights reserved
