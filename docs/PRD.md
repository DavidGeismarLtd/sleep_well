# SleepWell E-Commerce Platform - Product Requirements Document

## Executive Summary

SleepWell is a premium sleep enhancement brand positioned as "night ownership" - selling sleep as an upgrade, not recovery. This PRD outlines the minimal viable e-commerce platform focused on direct, premium purchase experiences without traditional product catalogs or shopping carts.

**Brand Positioning:** Private luxury, performance enhancement, quiet rebellion against chaos
**Target Market:** Premium customers seeking transformative sleep experiences
**Core Product:** The Sleep Upgrade™ subscription box (£149 initial, £39 monthly refills)

---

## 1. Waitlist Landing Page

### Purpose
Capture pre-launch interest and build anticipation for The Sleep Upgrade™ launch.

### Requirements

#### Functional Requirements
- **Email Collection Form**
  - Single input field for email address
  - Email validation (format, uniqueness)
  - Turbo Frame submission (no page reload)
  - Success confirmation message
  - Error handling for invalid/duplicate emails

- **Data Storage**
  - Store email, timestamp, referral source (UTM parameters)
  - Track conversion from waitlist to purchase
  - Export capability for email marketing

#### Design Requirements
- **Aesthetic:** Deep blacks (#0a0a0a), warm shadows, minimal text
- **Typography:** Large, confident headlines; minimal body copy
- **Imagery:** Night-time only, no smiling models, close-up product shots
- **Copy Tone:** "Enter the quiet. Own your night."
- **Mobile-first:** Fully responsive, touch-optimized

#### Technical Requirements
- Route: `GET /` (root path)
- Controller: `WaitlistController#index`
- Model: `WaitlistEntry` (email:string, source:string, converted:boolean, timestamps)
- Turbo Streams for form submission
- Rate limiting: 5 submissions per IP per hour

---

## 2. One-Click Checkout Page

### Purpose
Direct purchase experience for The Sleep Upgrade™ box without cart/browsing friction.

### Requirements

#### Functional Requirements
- **Product Display**
  - The Sleep Upgrade™ box details
  - Price: £149 (initial box)
  - Subscription option: £39/month for refills
  - Product imagery (mask, patches, ritual card)
  - Minimal, compelling copy

- **Checkout Flow**
  - Stripe Checkout integration (hosted)
  - One-time purchase OR subscription selection
  - Customer email collection
  - Shipping address collection
  - Payment processing via Stripe

- **Post-Purchase**
  - Order confirmation page
  - Email confirmation (transactional)
  - Account creation (automatic)
  - Redirect to customer portal

#### Design Requirements
- **Layout:** Single-column, focused experience
- **CTA:** "Begin Your Upgrade" (not "Buy Now")
- **Trust Signals:** Secure payment badge, 30-day guarantee
- **No distractions:** No navigation, no related products

#### Technical Requirements
- Route: `GET /upgrade`
- Controller: `CheckoutController#show`, `CheckoutController#create`
- Stripe Checkout Session creation
- Webhook handling for payment confirmation
- Order creation upon successful payment
- Automatic user account creation

---

## 3. Stripe Payment Integration

### Purpose
Handle secure payment processing for one-time and recurring subscription payments.

### Requirements

#### Functional Requirements
- **Stripe Checkout**
  - Create checkout sessions for one-time purchases
  - Create checkout sessions for subscriptions
  - Handle success/cancel redirects
  - Collect shipping addresses

- **Stripe Billing**
  - Create subscription products and prices
  - Manage recurring billing cycles
  - Handle payment failures
  - Prorate subscription changes

- **Webhook Processing**
  - `checkout.session.completed` - Create order/subscription
  - `invoice.paid` - Fulfill subscription order
  - `invoice.payment_failed` - Notify customer
  - `customer.subscription.deleted` - Cancel subscription
  - `customer.subscription.updated` - Update subscription status

#### Security Requirements
- Webhook signature verification
- Idempotency keys for API calls
- Secure credential storage (Rails credentials)
- PCI compliance (Stripe handles card data)

#### Technical Requirements
- Gem: `stripe` (~> 12.0)
- Environment variables: `STRIPE_PUBLISHABLE_KEY`, `STRIPE_SECRET_KEY`, `STRIPE_WEBHOOK_SECRET`
- Controller: `WebhooksController#stripe`
- Service: `StripeService` for API interactions
- Job: `ProcessStripeWebhookJob` for async webhook processing

---

## 4. User Account System

### Purpose
Enable customers to manage their subscriptions, view orders, and update account details.

### Requirements

#### Functional Requirements
- **Authentication**
  - Email/password registration
  - Secure login (bcrypt password hashing)
  - Password reset via email
  - Session management
  - "Remember me" functionality

- **Account Management**
  - View profile details
  - Update email/password
  - View order history
  - Manage shipping addresses
  - Delete account (GDPR compliance)

- **Auto-Registration**
  - Create account automatically on first purchase
  - Send welcome email with password setup link
  - Seamless transition from guest to registered user

#### Design Requirements
- Minimal, dark aesthetic consistent with brand
- Clear navigation to subscription management
- Mobile-optimized forms

#### Technical Requirements
- Use `bcrypt` gem for password hashing
- Model: `User` (email:string, password_digest:string, name:string)
- Controller: `SessionsController`, `RegistrationsController`, `PasswordsController`
- Routes: `/login`, `/signup`, `/logout`, `/account`
- Authentication helper methods in `ApplicationController`

---

## 5. Subscription Management

### Purpose
Allow customers to view, pause, cancel, or modify their Sleep Upgrade™ subscriptions.

### Requirements

#### Functional Requirements
- **View Subscription**
  - Current subscription status (active, paused, canceled)
  - Next billing date
  - Billing amount
  - Payment method (last 4 digits)
  - Subscription history

- **Modify Subscription**
  - Pause subscription (up to 3 months)
  - Resume paused subscription
  - Cancel subscription (with retention flow)
  - Update payment method
  - Update shipping address

- **Billing Portal**
  - Stripe Customer Portal integration
  - Self-service billing management
  - Invoice history
  - Download receipts

#### Design Requirements
- Clear status indicators (active/paused/canceled)
- Calm, non-aggressive retention messaging
- "Take a break" instead of "Cancel"
- Confirmation modals for destructive actions

#### Technical Requirements
- Route: `GET /account/subscription`
- Controller: `SubscriptionsController`
- Model: `Subscription` (user_id, stripe_subscription_id, status, next_billing_date)
- Stripe Customer Portal session creation
- Service: `SubscriptionService` for pause/resume/cancel logic

---

## 6. Admin Panel

### Purpose
Internal dashboard for managing orders, subscriptions, customers, and waitlist.

### Requirements

#### Functional Requirements
- **Dashboard Overview**
  - Total revenue (today, week, month)
  - Active subscriptions count
  - Waitlist size
  - Recent orders

- **Order Management**
  - List all orders (filterable, searchable)
  - View order details
  - Update fulfillment status
  - Refund orders
  - Export orders (CSV)

- **Subscription Management**
  - List all subscriptions
  - View subscription details
  - Manually pause/cancel subscriptions
  - Handle failed payments

- **Customer Management**
  - List all customers
  - View customer details
  - View customer order history
  - Search by email/name

- **Waitlist Management**
  - View waitlist entries
  - Export to CSV
  - Mark as converted
  - Send launch invitations

#### Security Requirements
- Admin authentication (separate from customer auth)
- Role-based access control
- Audit logging for sensitive actions
- IP whitelist (optional)

#### Technical Requirements
- Route: `/admin/*` (namespace)
- Authentication: Admin user model with separate login
- Controllers: `Admin::DashboardController`, `Admin::OrdersController`, etc.
- Authorization: Simple role check or use `pundit` gem
- Styling: Minimal admin theme consistent with brand

---

## Database Schema

### Core Models

#### User
```ruby
- id: bigint (primary key)
- email: string (unique, indexed)
- password_digest: string
- name: string
- created_at: datetime
- updated_at: datetime
```

#### WaitlistEntry
```ruby
- id: bigint (primary key)
- email: string (unique, indexed)
- source: string (UTM tracking)
- converted: boolean (default: false)
- converted_at: datetime
- created_at: datetime
- updated_at: datetime
```

#### Product
```ruby
- id: bigint (primary key)
- name: string
- description: text
- price_cents: integer
- stripe_price_id: string
- product_type: string (one_time, subscription)
- active: boolean (default: true)
- created_at: datetime
- updated_at: datetime
```

#### Order
```ruby
- id: bigint (primary key)
- user_id: bigint (foreign key)
- stripe_checkout_session_id: string
- stripe_payment_intent_id: string
- total_cents: integer
- status: string (pending, paid, fulfilled, refunded)
- shipping_name: string
- shipping_address_line1: string
- shipping_address_line2: string
- shipping_city: string
- shipping_postal_code: string
- shipping_country: string
- created_at: datetime
- updated_at: datetime
```

#### Subscription
```ruby
- id: bigint (primary key)
- user_id: bigint (foreign key)
- stripe_subscription_id: string (unique, indexed)
- stripe_customer_id: string
- status: string (active, paused, canceled)
- current_period_start: datetime
- current_period_end: datetime
- cancel_at: datetime
- paused_at: datetime
- created_at: datetime
- updated_at: datetime
```
---

## Technical Stack

### Backend
- **Framework:** Rails 8.1.2
- **Database:** PostgreSQL
- **Authentication:** bcrypt (has_secure_password)
- **Payment:** Stripe API v12+
- **Background Jobs:** Solid Queue
- **Caching:** Solid Cache

### Frontend
- **JavaScript:** Turbo Rails + Stimulus
- **CSS:** Tailwind CSS
- **Forms:** Turbo Frames for seamless submissions
- **Real-time:** Turbo Streams for updates

### Infrastructure
- **Deployment:** Kamal (Docker containers)
- **Web Server:** Puma with Thruster
- **Email:** Action Mailer (SMTP provider TBD)
- **File Storage:** Active Storage (for product images)

---

## Implementation Phases

### Phase 1: Foundation (Week 1)
- Database models and migrations
- User authentication system
- Basic routing structure

### Phase 2: Stripe Integration (Week 1-2)
- Stripe gem setup
- Checkout session creation
- Webhook handling
- Subscription creation

### Phase 3: Customer-Facing Pages (Week 2)
- Waitlist landing page
- One-click checkout page
- Account/subscription management

### Phase 4: Admin Panel (Week 3)
- Admin authentication
- Dashboard and reporting
- Order/subscription management
- Waitlist management

### Phase 5: Polish & Testing (Week 3-4)
- Brand aesthetic implementation
- Mobile optimization
- Security audit
- End-to-end testing

---

## Success Metrics

### Business Metrics
- Waitlist conversion rate (target: 15%+)
- Average order value (target: £149)
- Subscription retention rate (target: 80% at 3 months)
- Customer lifetime value (target: £500+)

### Technical Metrics
- Page load time (target: <2s)
- Checkout completion rate (target: 70%+)
- Payment success rate (target: 95%+)
- Zero security vulnerabilities

---

## Risk Mitigation

### Payment Failures
- Automated retry logic via Stripe
- Email notifications for failed payments
- Grace period before subscription cancellation

### Security
- Regular security audits (Brakeman, Bundler Audit)
- Webhook signature verification
- Rate limiting on all forms
- HTTPS enforcement

### Compliance
- GDPR: Account deletion, data export
- PCI: Stripe handles all card data
- Privacy policy and terms of service

---

## Appendix: Brand Voice Guidelines

### Copy Examples
- **CTA:** "Begin Your Upgrade" (not "Buy Now")
- **Subscription:** "Monthly Ritual" (not "Subscription")
- **Cancel:** "Take a Break" (not "Cancel")
- **Product:** "The Sleep Upgrade™" (always with ™)

### Visual Guidelines
- **Colors:** Deep black (#0a0a0a), warm grays (#2a2a2a, #4a4a4a)
- **Typography:** Large, confident, minimal
- **Imagery:** Night-time only, no morning scenes
- **Tone:** Calm power, quiet confidence

---

**Document Version:** 1.0
**Last Updated:** 2026-01-17
**Owner:** SleepWell Product Team
