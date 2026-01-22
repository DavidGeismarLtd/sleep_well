# Heroku Deployment Checklist

Use this checklist to ensure a smooth deployment to Heroku.

---

## Pre-Deployment

- [ ] **Code is committed to Git**
  ```bash
  git status
  git add .
  git commit -m "Prepare for Heroku deployment"
  ```

- [ ] **All tests pass locally**
  ```bash
  rails test
  ```

- [ ] **Assets compile successfully**
  ```bash
  rails assets:precompile
  rails assets:clobber  # Clean up after testing
  ```

- [ ] **Database migrations are up to date**
  ```bash
  rails db:migrate:status
  ```

- [ ] **Environment variables documented**
  - List all required ENV vars in `.env.example` or README

---

## Heroku Setup

- [ ] **Heroku CLI installed**
  ```bash
  heroku --version
  ```

- [ ] **Logged into Heroku**
  ```bash
  heroku login
  ```

- [ ] **Heroku app created**
  ```bash
  heroku create your-app-name
  ```

- [ ] **PostgreSQL addon added**
  ```bash
  heroku addons:create heroku-postgresql:essential-0
  ```

- [ ] **Verify addons**
  ```bash
  heroku addons
  ```

---

## Configuration

- [ ] **RAILS_MASTER_KEY set**
  ```bash
  heroku config:set RAILS_MASTER_KEY=$(cat config/master.key)
  ```

- [ ] **Stripe keys configured**
  ```bash
  heroku config:set STRIPE_PUBLISHABLE_KEY=pk_live_xxx
  heroku config:set STRIPE_SECRET_KEY=sk_live_xxx
  heroku config:set STRIPE_WEBHOOK_SECRET=whsec_xxx
  ```

- [ ] **Rails environment set**
  ```bash
  heroku config:set RAILS_ENV=production RACK_ENV=production
  ```

- [ ] **Puma configuration set (optional)**
  ```bash
  heroku config:set WEB_CONCURRENCY=2 RAILS_MAX_THREADS=5
  ```

- [ ] **Verify all config vars**
  ```bash
  heroku config
  ```

---

## Deployment

- [ ] **Push code to Heroku**
  ```bash
  git push heroku master
  ```

- [ ] **Verify deployment succeeded**
  ```bash
  heroku logs --tail
  ```

- [ ] **Check dyno status**
  ```bash
  heroku ps
  ```

- [ ] **Run database migrations** (should auto-run via release process)
  ```bash
  heroku run rails db:migrate
  ```

- [ ] **Seed database if needed**
  ```bash
  heroku run rails db:seed
  ```

---

## Post-Deployment Testing

- [ ] **Open app in browser**
  ```bash
  heroku open
  ```

- [ ] **Test homepage loads**
  - Visit root URL
  - Check for errors in browser console

- [ ] **Test waitlist signup**
  - Submit email on waitlist page
  - Verify email is saved in database

- [ ] **Test product page**
  - Visit `/sleep-upgrade`
  - Check all images load
  - Verify scroll effects work
  - Test navigation anchors

- [ ] **Test checkout flow**
  - Click "Upgrade" button
  - Verify Stripe checkout loads
  - Test with Stripe test card: `4242 4242 4242 4242`

- [ ] **Test user authentication**
  - Register new account
  - Login
  - Logout
  - Test password validation

- [ ] **Test account dashboard**
  - View subscription status
  - Test pause/cancel subscription

- [ ] **Check admin panel**
  - Login as admin
  - Verify all sections load
  - Check data displays correctly

---

## Stripe Webhook Setup

- [ ] **Get Heroku app URL**
  ```bash
  heroku info | grep "Web URL"
  ```

- [ ] **Configure webhook in Stripe Dashboard**
  - URL: `https://your-app.herokuapp.com/webhooks/stripe`
  - Events: `checkout.session.completed`, `customer.subscription.*`, `invoice.payment_*`

- [ ] **Update webhook secret**
  ```bash
  heroku config:set STRIPE_WEBHOOK_SECRET=whsec_new_secret
  ```

- [ ] **Test webhook**
  - Make test purchase
  - Check webhook logs in Stripe dashboard
  - Verify order created in database

---

## Monitoring

- [ ] **Set up log monitoring**
  ```bash
  heroku logs --tail
  ```

- [ ] **Check error tracking** (optional: add Sentry/Rollbar)

- [ ] **Monitor performance** (optional: add New Relic/Scout)

- [ ] **Set up uptime monitoring** (optional: add Pingdom/UptimeRobot)

---

## Security

- [ ] **SSL enabled** (automatic on Heroku)
  - Verify HTTPS works: `https://your-app.herokuapp.com`

- [ ] **Credentials encrypted**
  - Verify `config/credentials.yml.enc` is committed
  - Verify `config/master.key` is NOT committed (in `.gitignore`)

- [ ] **Environment variables secure**
  - No secrets in code
  - All sensitive data in Heroku config vars

- [ ] **Database backups enabled**
  ```bash
  heroku pg:backups:schedules
  ```

---

## Final Checks

- [ ] **Custom domain configured** (if applicable)
  ```bash
  heroku domains:add www.yourdomain.com
  ```

- [ ] **Email delivery configured** (if using email)

- [ ] **Analytics added** (Google Analytics, etc.)

- [ ] **Favicon and meta tags set**

- [ ] **robots.txt configured**

- [ ] **Sitemap generated** (if needed)

---

## Rollback Plan

If something goes wrong:

```bash
# View releases
heroku releases

# Rollback to previous version
heroku rollback

# OR rollback to specific version
heroku rollback v123
```

---

## Success! 🎉

Your app is now live on Heroku!

**Next steps:**
- Monitor logs for errors
- Set up automated backups
- Configure custom domain
- Add monitoring/alerting
- Plan scaling strategy

