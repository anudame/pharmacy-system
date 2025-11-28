# cPanel Deployment Steps

## Your Server Details
- **Path:** `/home/addisver/pharmacy`
- **Node.js Version:** 10 (via nodevenv)
- **Activation Command:** `source /home/addisver/nodevenv/pharmacy/10/bin/activate`

---

## 🚀 Step-by-Step Deployment

### 1. Activate Node.js Environment (Already Done)
```bash
source /home/addisver/nodevenv/pharmacy/10/bin/activate && cd /home/addisver/pharmacy
```

### 2. Verify Files Are Uploaded
```bash
ls -la
```

You should see:
- `src/` folder
- `client/dist/` folder
- `database/` folder
- `scripts/` folder
- `package.json`
- `.env`
- `setup.sql`

### 3. Install Dependencies
```bash
npm install --production
```

This will take a few minutes to download all required packages.

### 4. Setup Database

**Get your cPanel MySQL credentials:**
- Database name: (from cPanel MySQL Databases)
- Database user: (from cPanel MySQL Databases)
- Database password: (you set this)
- Database host: usually `localhost`

**Update .env file:**
```bash
nano .env
```

Update these values:
```env
NODE_ENV=production
PORT=3000

DB_HOST=localhost
DB_USER=addisver_pharmacy
DB_PASSWORD=your_database_password
DB_NAME=addisver_pharmacy_db

JWT_SECRET=change-this-to-a-random-32-character-string
JWT_EXPIRES_IN=8h
```

Press `Ctrl+X`, then `Y`, then `Enter` to save.

**Import Database Schema:**
```bash
# Get your database credentials from cPanel
mysql -u addisver_pharmacy -p addisver_pharmacy_db < database/schema.sql
mysql -u addisver_pharmacy -p addisver_pharmacy_db < setup.sql
```

### 5. Test the Application
```bash
node src/server.js
```

If you see:
```
Server running on port 3000
Database connected successfully
```

Great! Press `Ctrl+C` to stop it.

### 6. Setup as Node.js Application in cPanel

**Option A: Using cPanel Node.js Selector**

1. Go to cPanel → Software → Setup Node.js App
2. Click "Create Application"
3. Fill in:
   - **Node.js version:** 10.x
   - **Application mode:** Production
   - **Application root:** `/home/addisver/pharmacy`
   - **Application URL:** your domain or subdomain
   - **Application startup file:** `src/server.js`
   - **Environment variables:** Add from your .env file
4. Click "Create"
5. Click "Start App"

**Option B: Using PM2 (Recommended)**

```bash
# Install PM2 globally
npm install -g pm2

# Start application
pm2 start src/server.js --name pharmacy-api

# Save PM2 configuration
pm2 save

# Setup auto-restart on server reboot
pm2 startup
# Copy and run the command it gives you

# Check status
pm2 status
pm2 logs pharmacy-api
```

### 7. Configure Domain/Subdomain

**In cPanel:**

1. Go to **Domains** → **Subdomains** (or use main domain)
2. Create subdomain: `pharmacy.yourdomain.com`
3. Set document root to: `/home/addisver/pharmacy/client/dist`

**Setup .htaccess for API proxy:**

Create file: `/home/addisver/pharmacy/client/dist/.htaccess`

```apache
# Enable rewrite engine
RewriteEngine On

# Proxy API requests to Node.js backend
RewriteCond %{REQUEST_URI} ^/api
RewriteRule ^(.*)$ http://localhost:3000/$1 [P,L]

# Serve frontend files
RewriteCond %{REQUEST_FILENAME} !-f
RewriteCond %{REQUEST_FILENAME} !-d
RewriteRule ^(.*)$ /index.html [L]
```

### 8. Update Frontend API URL

If your domain is different from localhost, update:

```bash
nano client/dist/assets/index-*.js
```

Find and replace `http://localhost:3000` with your actual domain.

Or better, rebuild frontend with correct API URL:
```bash
# On your local computer, update client/src/api/index.js
# Then rebuild and re-upload client/dist/
```

### 9. Test Your Application

Visit: `http://pharmacy.yourdomain.com`

Login with:
- Username: `admin`
- Password: `admin123`
- Branch: `Main Branch`

---

## 🔧 Troubleshooting

### Check if Node.js is running:
```bash
pm2 status
# or
ps aux | grep node
```

### Check logs:
```bash
pm2 logs pharmacy-api
# or
tail -f /home/addisver/pharmacy/logs/error.log
```

### Restart application:
```bash
pm2 restart pharmacy-api
```

### Check database connection:
```bash
node scripts/test-mysql-connection.js
```

### Port already in use:
```bash
# Find process using port 3000
lsof -i :3000
# Kill it
kill -9 <PID>
```

---

## 📊 Useful Commands

```bash
# Check Node.js version
node --version

# Check npm version
npm --version

# List installed packages
npm list --depth=0

# Check disk space
df -h

# Check memory usage
free -m

# View running processes
pm2 list

# Monitor application
pm2 monit

# Stop application
pm2 stop pharmacy-api

# Delete application from PM2
pm2 delete pharmacy-api
```

---

## 🔐 Security Checklist

- [ ] Changed default admin password
- [ ] Updated JWT_SECRET in .env
- [ ] Database user has limited privileges
- [ ] Firewall configured (if VPS)
- [ ] SSL certificate installed (Let's Encrypt)
- [ ] Regular backups scheduled

---

## 📞 Need Help?

Common issues:
1. **500 Error:** Check PM2 logs: `pm2 logs pharmacy-api`
2. **Database Error:** Verify credentials in .env
3. **Port Conflict:** Change PORT in .env to different number
4. **Permission Error:** Run `chmod -R 755 /home/addisver/pharmacy`

---

## 🎉 You're Live!

Once everything is working:
1. Change admin password immediately
2. Create user accounts for your team
3. Import your medicine inventory
4. Start using the system!

Your pharmacy management system is now live at:
**http://pharmacy.yourdomain.com**
