# SleepWell E-Commerce Testing Checklist

## Prerequisites

Before testing, ensure:
- [ ] `bundle install` completed successfully
- [ ] Database created and migrated (`bin/rails db:create db:migrate`)
- [ ] Database seeded (`bin/rails db:seed`)
- [ ] Stripe API keys configured in credentials
- [ ] Stripe products created and IDs updated in database
- [ ] Stripe webhook forwarding active (for local testing)
- [ ] Server running (`bin/dev`)

## 1. Waitlist Landing Page

**URL:** http://localhost:3000

### Test Cases:
- [ ] Page loads with dark aesthetic (black background, white text)
- [ ] "SleepWell" heading displays correctly
- [ ] Brand copy displays: "Sleep is not recovery. Sleep is an upgrade."
- [ ] Email input field is visible and functional
- [ ] "Join the Waitlist" button is visible
- [ ] Submit valid email → Success message appears
- [ ] Submit duplicate email → Error message appears
- [ ] Submit invalid email → Validation error appears
- [ ] Check database: `WaitlistEntry.last` should show new entry

### Expected Behavior:
- Form submits via Turbo (no page reload)
- Success message replaces form
- Email is stored in `waitlist_entries` table

---

## 2. Product Details Page

**URL:** http://localhost:3000/sleep-upgrade

### Test Cases:
- [ ] Page loads with dark aesthetic
- [ ] Hero section displays with product image placeholder
- [ ] "The Sleep Upgrade™" heading displays correctly
- [ ] All 7 sections render properly:
  - [ ] Hero with CTA
  - [ ] What's Inside (4 items)
  - [ ] Philosophy section
  - [ ] Social Proof (3 testimonials)
  - [ ] Pricing (2 options)
  - [ ] FAQ (5 questions)
  - [ ] Final CTA
- [ ] All CTA buttons link to `/upgrade`
- [ ] Hover effects work on cards and buttons
- [ ] Responsive on mobile (test with browser dev tools)
- [ ] Typography hierarchy is clear and readable
- [ ] "Most Popular" badge displays on subscription option
- [ ] Star ratings display in testimonials
- [ ] Checkmarks display in pricing lists

### Navigation Tests:
- [ ] Can access from waitlist page "Explore" link
- [ ] Can access from waitlist success "Can't wait?" button
- [ ] Can access directly via `/sleep-upgrade` URL
- [ ] All CTAs redirect to checkout page

### Expected Behavior:
- Smooth scrolling through sections
- Professional, premium feel
- Clear value proposition
- Builds desire before checkout

---

## 3. User Authentication

### Registration

**URL:** http://localhost:3000/signup

- [ ] Page loads with registration form
- [ ] Name, email, password, password confirmation fields present
- [ ] Submit valid data → Account created, redirected to account page
- [ ] Submit duplicate email → Error message appears
- [ ] Submit mismatched passwords → Error message appears
- [ ] Check database: `User.last` should show new user

### Login

**URL:** http://localhost:3000/login

- [ ] Page loads with login form
- [ ] Email and password fields present
- [ ] Submit valid credentials → Logged in, redirected
- [ ] Submit invalid credentials → Error message appears
- [ ] "Forgot password?" link present
- [ ] "Sign up" link present

### Logout

- [ ] Click "Log Out" → Session cleared, redirected to home

---

## 3. One-Click Checkout

**URL:** http://localhost:3000/upgrade

### Test Cases:
- [ ] Page loads with product details
- [ ] "The Sleep Upgrade™" heading displays
- [ ] Product description displays
- [ ] Two purchase options visible:
  - [ ] One-time purchase (£149)
  - [ ] Monthly subscription (£149 initial, £39/month)
- [ ] Click "Begin Your Upgrade" → Redirects to Stripe Checkout
- [ ] Complete Stripe checkout with test card (4242 4242 4242 4242)
- [ ] Redirected to success page
- [ ] Success page displays confirmation
- [ ] Check database: `Order.last` should show new order
- [ ] If subscription: `Subscription.last` should show new subscription

### Expected Behavior:
- Stripe Checkout opens in same window
- After payment, webhook creates Order and User (if guest)
- User is auto-logged in after purchase
- Success page shows "Welcome to the quiet" message

---

## 4. Account Management

**URL:** http://localhost:3000/account

### Test Cases:
- [ ] Requires authentication (redirects to login if not logged in)
- [ ] Displays user email
- [ ] Shows subscription status (if applicable)
- [ ] Shows next billing date (if active subscription)
- [ ] Lists recent orders
- [ ] "Manage Billing" button → Opens Stripe Customer Portal
- [ ] "Pause Ritual" button (if active) → Pauses subscription
- [ ] "Resume Ritual" button (if paused) → Resumes subscription
- [ ] "Edit Account" link present
- [ ] "Delete Account" link present

### Expected Behavior:
- Subscription actions update status in database
- Stripe Customer Portal allows full billing management
- Order history displays correctly

---

## 5. Subscription Management

**URL:** http://localhost:3000/subscriptions

### Test Cases:
- [ ] Requires authentication
- [ ] Lists all user subscriptions
- [ ] Shows subscription status (active, paused, canceled)
- [ ] Shows next billing date
- [ ] Pause action works
- [ ] Resume action works
- [ ] Cancel action works
- [ ] Check Stripe Dashboard: subscription status matches

### Expected Behavior:
- Actions sync with Stripe API
- Database updates reflect Stripe state
- Webhooks handle Stripe-initiated changes

---

## 6. Admin Panel

**URL:** http://localhost:3000/admin

**Login:** admin@sleepwell.com / password123

### Dashboard
- [ ] Requires admin authentication
- [ ] Shows revenue metrics (today, week, month)
- [ ] Shows active subscription count
- [ ] Shows waitlist count
- [ ] Lists recent orders

### Orders Management
**URL:** http://localhost:3000/admin/orders

- [ ] Lists all orders
- [ ] Shows order details (ID, customer, amount, status, date)
- [ ] Filter by status works
- [ ] Search by customer email works
- [ ] Click order → View order details
- [ ] Update order status works

### Subscriptions Management
**URL:** http://localhost:3000/admin/subscriptions

- [ ] Lists all subscriptions
- [ ] Shows subscription details
- [ ] Filter by status works
- [ ] Admin can pause/resume/cancel subscriptions

### Customers Management
**URL:** http://localhost:3000/admin/customers

- [ ] Lists all customers
- [ ] Search by name/email works
- [ ] Click customer → View customer details
- [ ] Shows customer's orders and subscriptions

### Waitlist Management
**URL:** http://localhost:3000/admin/waitlist_entries

- [ ] Lists all waitlist entries
- [ ] Shows email, source, converted status
- [ ] Filter by converted status works
- [ ] Export to CSV works
- [ ] Delete entry works

---

## 7. Stripe Webhooks

### Test Cases:
- [ ] Stripe CLI forwarding active
- [ ] Complete a checkout → `checkout.session.completed` event received
- [ ] Check logs: ProcessStripeWebhookJob executed
- [ ] Order created in database
- [ ] User created (if guest checkout)
- [ ] Subscription created (if subscription purchase)
- [ ] Waitlist entry marked as converted (if email matches)

### Test Webhook Events:
```bash
# In terminal with Stripe CLI
stripe trigger checkout.session.completed
stripe trigger invoice.paid
stripe trigger customer.subscription.updated
```

---

## 8. Mobile Responsiveness

### Test on Mobile Viewport:
- [ ] Waitlist page responsive
- [ ] Checkout page responsive
- [ ] Login/signup forms responsive
- [ ] Account page responsive
- [ ] Admin panel usable on mobile

---

## 9. Error Handling

### Test Cases:
- [ ] Invalid Stripe API keys → Graceful error
- [ ] Webhook signature mismatch → Rejected
- [ ] Database connection error → Error page
- [ ] Missing product → Error message
- [ ] Unauthorized admin access → Redirected

---

## 10. Security

### Test Cases:
- [ ] Non-admin cannot access /admin routes
- [ ] Non-authenticated cannot access /account
- [ ] CSRF tokens present in forms
- [ ] Passwords are hashed (check database)
- [ ] Stripe webhook signatures verified

---

## Common Test Cards

- **Success:** 4242 4242 4242 4242
- **Decline:** 4000 0000 0000 0002
- **3D Secure:** 4000 0025 0000 3155
- **Insufficient funds:** 4000 0000 0000 9995

Use any future expiry date and any 3-digit CVC.

---

## Debugging Tips

### Check Logs:
```bash
tail -f log/development.log
```

### Rails Console:
```bash
bin/rails console

# Check last order
Order.last

# Check last subscription
Subscription.last

# Check last waitlist entry
WaitlistEntry.last

# Check Stripe webhook events
# (if you have a webhook events table)
```

### Stripe Dashboard:
- Check Payments → All payments
- Check Customers → All customers
- Check Subscriptions → All subscriptions
- Check Developers → Webhooks → Events

---

## Success Criteria

All checkboxes above should be checked ✅ before considering the implementation complete.
