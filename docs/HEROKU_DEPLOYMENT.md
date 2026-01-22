# Heroku Deployment Guide

## Overview

This guide covers deploying the SleepWell e-commerce application to Heroku.

---

## Prerequisites

1. **Heroku CLI installed**
   ```bash
   brew tap heroku/brew && brew install heroku
   ```

2. **Heroku account**
   - Sign up at https://signup.heroku.com/

3. **Git repository**
   - Your code must be in a Git repository

---

## Initial Setup

### 1. Login to Heroku

```bash
heroku login
```

### 2. Create Heroku App

```bash
# Create app (Heroku will assign a random name)
heroku create

# OR create with specific name
heroku create sleep-well-app
```

### 3. Add PostgreSQL Database

```bash
heroku addons:create heroku-postgresql:essential-0
```

**Note:** `essential-0` is the cheapest paid tier ($5/month). For free tier (limited), use `heroku-postgresql:mini`.

---

## Configuration

### 1. Set Environment Variables

```bash
# Rails master key (REQUIRED)
heroku config:set RAILS_MASTER_KEY=$(cat config/master.key)

# Stripe API keys (REQUIRED for payments)
heroku config:set STRIPE_PUBLISHABLE_KEY=your_stripe_publishable_key
heroku config:set STRIPE_SECRET_KEY=your_stripe_secret_key
heroku config:set STRIPE_WEBHOOK_SECRET=your_stripe_webhook_secret

# Rails environment
heroku config:set RAILS_ENV=production
heroku config:set RACK_ENV=production

# Puma configuration (optional, recommended)
heroku config:set WEB_CONCURRENCY=2
heroku config:set RAILS_MAX_THREADS=5
```

### 2. View Current Config

```bash
heroku config
```

---

## Deployment

### 1. Deploy to Heroku

```bash
git push heroku master
```

**If you're on a different branch:**
```bash
git push heroku your-branch:master
```

### 2. Run Database Migrations

The `release` process in the Procfile will automatically run migrations, but you can also run manually:

```bash
heroku run rails db:migrate
```

### 3. Seed Database (Optional)

```bash
heroku run rails db:seed
```

---

## Post-Deployment

### 1. Open Your App

```bash
heroku open
```

### 2. View Logs

```bash
# Tail logs in real-time
heroku logs --tail

# View last 200 lines
heroku logs -n 200

# Filter by process
heroku logs --source app --tail
```

### 3. Run Rails Console

```bash
heroku run rails console
```

---

## Stripe Webhook Configuration

After deployment, you need to configure Stripe webhooks to point to your Heroku app:

1. **Get your Heroku app URL:**
   ```bash
   heroku info
   ```

2. **Configure webhook in Stripe Dashboard:**
   - Go to https://dashboard.stripe.com/webhooks
   - Click "Add endpoint"
   - URL: `https://your-app-name.herokuapp.com/webhooks/stripe`
   - Events to send:
     - `checkout.session.completed`
     - `customer.subscription.created`
     - `customer.subscription.updated`
     - `customer.subscription.deleted`
     - `invoice.payment_succeeded`
     - `invoice.payment_failed`

3. **Update webhook secret:**
   ```bash
   heroku config:set STRIPE_WEBHOOK_SECRET=whsec_your_new_webhook_secret
   ```

---

## Asset Compilation

Rails 8 with Propshaft and Tailwind CSS will automatically compile assets during deployment.

**Verify assets are precompiled:**
```bash
heroku run rails assets:precompile
```

---

## Scaling

### View Current Dynos

```bash
heroku ps
```

### Scale Web Dynos

```bash
# Scale to 1 dyno (free/hobby tier)
heroku ps:scale web=1

# Scale to 2 dynos (for production)
heroku ps:scale web=2
```

---

## Troubleshooting

### Check Build Logs

```bash
heroku logs --source heroku --tail
```

### Restart App

```bash
heroku restart
```

### Check Database Connection

```bash
heroku pg:info
```

### Run Bash Console

```bash
heroku run bash
```

### Common Issues

**1. Assets not loading:**
- Check that `RAILS_MASTER_KEY` is set correctly
- Verify assets compiled: `heroku run rails assets:precompile`

**2. Database connection errors:**
- Verify PostgreSQL addon is attached: `heroku addons`
- Check `DATABASE_URL` is set: `heroku config:get DATABASE_URL`

**3. Stripe webhooks failing:**
- Verify webhook URL is correct
- Check `STRIPE_WEBHOOK_SECRET` matches Stripe dashboard
- View webhook logs in Stripe dashboard

---

## Maintenance

### Backup Database

```bash
heroku pg:backups:capture
heroku pg:backups:download
```

### Restore Database

```bash
heroku pg:backups:restore
```

### Update App

```bash
git add .
git commit -m "Your commit message"
git push heroku master
```

---

## Cost Estimation

**Minimum setup (Hobby tier):**
- Hobby Dyno: $7/month
- PostgreSQL Essential-0: $5/month
- **Total: ~$12/month**

**Production setup:**
- Standard Dynos (2x): $50/month
- PostgreSQL Standard-0: $50/month
- **Total: ~$100/month**

---

## Additional Resources

- [Heroku Rails Guide](https://devcenter.heroku.com/articles/getting-started-with-rails8)
- [Heroku Postgres](https://devcenter.heroku.com/articles/heroku-postgresql)
- [Heroku CLI Commands](https://devcenter.heroku.com/articles/heroku-cli-commands)

