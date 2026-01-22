# Heroku Quick Reference Commands

Common commands for managing your Heroku deployment.

---

## App Management

```bash
# Create new app
heroku create [app-name]

# List all your apps
heroku apps

# Get app info
heroku info

# Open app in browser
heroku open

# Rename app
heroku apps:rename new-name

# Delete app (CAREFUL!)
heroku apps:destroy --app app-name
```

---

## Deployment

```bash
# Deploy from master branch
git push heroku master

# Deploy from different branch
git push heroku your-branch:master

# Force push (use with caution)
git push heroku master --force
```

---

## Logs

```bash
# Tail logs in real-time
heroku logs --tail

# View last 200 lines
heroku logs -n 200

# Filter by source
heroku logs --source app
heroku logs --source heroku

# Filter by process
heroku logs --ps web.1
```

---

## Configuration

```bash
# View all config vars
heroku config

# Get specific var
heroku config:get RAILS_MASTER_KEY

# Set config var
heroku config:set KEY=value

# Set multiple vars
heroku config:set KEY1=value1 KEY2=value2

# Unset config var
heroku config:unset KEY

# Edit config interactively
heroku config:edit
```

---

## Database

```bash
# View database info
heroku pg:info

# Open database console
heroku pg:psql

# Run migrations
heroku run rails db:migrate

# Rollback migration
heroku run rails db:rollback

# Reset database (CAREFUL!)
heroku pg:reset DATABASE_URL
heroku run rails db:migrate
heroku run rails db:seed

# Create backup
heroku pg:backups:capture

# Download latest backup
heroku pg:backups:download

# List backups
heroku pg:backups

# Restore from backup
heroku pg:backups:restore
```

---

## Rails Console & Commands

```bash
# Open Rails console
heroku run rails console

# Run Rails command
heroku run rails db:seed
heroku run rails db:migrate:status

# Run Rake task
heroku run rake task:name

# Open bash shell
heroku run bash
```

---

## Dynos & Scaling

```bash
# View dyno status
heroku ps

# Scale web dynos
heroku ps:scale web=1
heroku ps:scale web=2

# Restart all dynos
heroku restart

# Restart specific dyno
heroku restart web.1

# Stop all dynos
heroku ps:stop web

# View dyno sizes
heroku ps:type
```

---

## Releases & Rollback

```bash
# View release history
heroku releases

# View specific release
heroku releases:info v123

# Rollback to previous release
heroku rollback

# Rollback to specific release
heroku rollback v123
```

---

## Addons

```bash
# List all addons
heroku addons

# Add PostgreSQL
heroku addons:create heroku-postgresql:essential-0

# View addon info
heroku addons:info heroku-postgresql

# Open addon dashboard
heroku addons:open heroku-postgresql

# Destroy addon (CAREFUL!)
heroku addons:destroy heroku-postgresql
```

---

## Domains

```bash
# List domains
heroku domains

# Add custom domain
heroku domains:add www.example.com

# Remove domain
heroku domains:remove www.example.com

# View SSL certificate info
heroku certs
```

---

## Maintenance Mode

```bash
# Enable maintenance mode
heroku maintenance:on

# Disable maintenance mode
heroku maintenance:off

# Check maintenance status
heroku maintenance
```

---

## Environment

```bash
# View current stack
heroku stack

# View buildpacks
heroku buildpacks

# Add buildpack
heroku buildpacks:add heroku/ruby

# Clear buildpacks
heroku buildpacks:clear
```

---

## Monitoring

```bash
# View metrics (requires paid dyno)
heroku metrics

# View router logs
heroku logs --source router --tail

# Check app status
heroku status
```

---

## Local Development

```bash
# Run app locally with Heroku environment
heroku local

# Run specific process
heroku local web

# Run with Procfile.dev
heroku local -f Procfile.dev
```

---

## Troubleshooting

```bash
# Check for errors
heroku logs --tail | grep -i error

# View build logs
heroku logs --source heroku

# Check dyno status
heroku ps

# Restart app
heroku restart

# Run bash to investigate
heroku run bash

# Check database connection
heroku pg:info
heroku run rails db:migrate:status

# Verify config vars
heroku config

# Check recent releases
heroku releases
```

---

## Useful Aliases

Add these to your `~/.zshrc` or `~/.bashrc`:

```bash
alias h='heroku'
alias hl='heroku logs --tail'
alias hc='heroku run rails console'
alias hp='heroku ps'
alias hr='heroku restart'
alias hconf='heroku config'
```

Then use:
```bash
h open
hl
hc
```

---

## Emergency Commands

```bash
# App is down - quick restart
heroku restart && heroku logs --tail

# Database issues - check and migrate
heroku pg:info
heroku run rails db:migrate:status
heroku run rails db:migrate

# Rollback bad deployment
heroku releases
heroku rollback

# Check if Heroku is having issues
heroku status
```

---

## Pro Tips

1. **Always check logs after deployment:**
   ```bash
   git push heroku master && heroku logs --tail
   ```

2. **Test in staging first:**
   ```bash
   git push staging master
   # Test thoroughly
   git push production master
   ```

3. **Backup before major changes:**
   ```bash
   heroku pg:backups:capture
   ```

4. **Use maintenance mode for migrations:**
   ```bash
   heroku maintenance:on
   heroku run rails db:migrate
   heroku restart
   heroku maintenance:off
   ```

5. **Monitor costs:**
   ```bash
   heroku ps:type
   heroku addons
   ```

