# Hosting Guide - What to Upload

## 📦 Files/Folders to Upload to Your Host

### Required Folders & Files:

```
pharmacy-system/
├── src/                    ← Backend code (REQUIRED)
│   ├── config/
│   ├── middleware/
│   ├── routes/
│   ├── services/
│   └── server.js
├── client/dist/            ← Built frontend (REQUIRED)
├── database/               ← Database schemas (REQUIRED)
├── scripts/                ← Setup scripts (REQUIRED)
├── uploads/                ← File uploads folder (REQUIRED)
├── package.json            ← Dependencies list (REQUIRED)
├── package-lock.json       ← Dependency lock file (REQUIRED)
├── .env                    ← Environment config (REQUIRED - configure first!)
└── setup.sql               ← Initial data (REQUIRED)
```

### DO NOT Upload:
- ❌ `node_modules/` - Install on server instead
- ❌ `client/src/` - Already built in `client/dist/`
- ❌ `client/node_modules/` - Not needed
- ❌ `.git/` - Version control (if exists)
- ❌ Test files and documentation (optional)

---

## 🚀 Step-by-Step Hosting Instructions

### Option 1: Shared Hosting (cPanel/Plesk)

**Requirements:**
- Node.js support (v16+)
- MySQL database
- SSH access (recommended)

**Steps:**

1. **Create ZIP file of required folders:**
   ```bash
   # On your computer, create a zip with these folders:
   - src/
   - client/dist/
   - database/
   - scripts/
   - uploads/
   - package.json
   - package-lock.json
   - .env
   - setup.sql
   ```

2. **Upload via cPanel File Manager or FTP:**
   - Upload the ZIP file
   - Extract it in your hosting directory (e.g., `/home/username/pharmacy-app/`)

3. **Setup Database:**
   - Create MySQL database in cPanel
   - Import `database/schema.sql`
   - Import `setup.sql`
   - Note: database name, username, password

4. **Configure .env file:**
   ```env
   NODE_ENV=production
   PORT=3000
   
   DB_HOST=localhost
   DB_USER=your_db_user
   DB_PASSWORD=your_db_password
   DB_NAME=your_db_name
   
   JWT_SECRET=change-this-to-random-string-32-chars
   JWT_EXPIRES_IN=8h
   ```

5. **Install Dependencies via SSH:**
   ```bash
   cd /home/username/pharmacy-app
   npm install --production
   ```

6. **Start Application:**
   ```bash
   # Using Node.js selector in cPanel, or:
   node src/server.js
   
   # Or with PM2:
   npm install -g pm2
   pm2 start src/server.js --name pharmacy
   pm2 save
   ```

7. **Setup Domain/Subdomain:**
   - Point domain to your app directory
   - Configure as Node.js application in cPanel
   - Set entry point: `src/server.js`

---

### Option 2: VPS/Cloud Server (AWS, DigitalOcean, Azure)

**Steps:**

1. **Connect to Server:**
   ```bash
   ssh root@your-server-ip
   ```

2. **Install Node.js & MySQL:**
   ```bash
   # Ubuntu/Debian
   curl -fsSL https://deb.nodesource.com/setup_18.x | sudo -E bash -
   sudo apt-get install -y nodejs mysql-server
   
   # Install PM2
   npm install -g pm2
   ```

3. **Upload Files:**
   ```bash
   # On your computer:
   scp -r src/ client/dist/ database/ scripts/ uploads/ package.json .env setup.sql root@your-server-ip:/var/www/pharmacy/
   
   # Or use SFTP client like FileZilla
   ```

4. **Setup Database:**
   ```bash
   mysql -u root -p
   CREATE DATABASE pharmacy_db;
   CREATE USER 'pharmacy_user'@'localhost' IDENTIFIED BY 'secure_password';
   GRANT ALL PRIVILEGES ON pharmacy_db.* TO 'pharmacy_user'@'localhost';
   FLUSH PRIVILEGES;
   EXIT;
   
   # Import schema
   mysql -u root -p pharmacy_db < /var/www/pharmacy/database/schema.sql
   mysql -u root -p pharmacy_db < /var/www/pharmacy/setup.sql
   ```

5. **Install Dependencies:**
   ```bash
   cd /var/www/pharmacy
   npm install --production
   ```

6. **Configure .env:**
   ```bash
   nano .env
   # Update database credentials and JWT_SECRET
   ```

7. **Start with PM2:**
   ```bash
   pm2 start src/server.js --name pharmacy-api
   pm2 startup
   pm2 save
   ```

8. **Setup Nginx (Recommended):**
   ```bash
   sudo apt install nginx
   sudo nano /etc/nginx/sites-available/pharmacy
   ```
   
   Add this configuration:
   ```nginx
   server {
       listen 80;
       server_name your-domain.com;
       
       # Serve frontend
       location / {
           root /var/www/pharmacy/client/dist;
           try_files $uri $uri/ /index.html;
       }
       
       # Proxy API
       location /api {
           proxy_pass http://localhost:3000;
           proxy_http_version 1.1;
           proxy_set_header Upgrade $http_upgrade;
           proxy_set_header Connection 'upgrade';
           proxy_set_header Host $host;
           proxy_cache_bypass $http_upgrade;
       }
   }
   ```
   
   Enable site:
   ```bash
   sudo ln -s /etc/nginx/sites-available/pharmacy /etc/nginx/sites-enabled/
   sudo nginx -t
   sudo systemctl restart nginx
   ```

9. **Setup SSL (Optional but Recommended):**
   ```bash
   sudo apt install certbot python3-certbot-nginx
   sudo certbot --nginx -d your-domain.com
   ```

---

### Option 3: Heroku (Quick Deploy)

1. **Install Heroku CLI:**
   ```bash
   npm install -g heroku
   heroku login
   ```

2. **Create Heroku App:**
   ```bash
   heroku create pharmacy-app-name
   ```

3. **Add MySQL Database:**
   ```bash
   heroku addons:create cleardb:ignite
   heroku config:get CLEARDB_DATABASE_URL
   ```

4. **Update .env with Heroku database URL**

5. **Create Procfile:**
   ```
   web: node src/server.js
   ```

6. **Deploy:**
   ```bash
   git init
   git add .
   git commit -m "Initial deploy"
   git push heroku main
   ```

7. **Import Database:**
   ```bash
   heroku run bash
   mysql -h host -u user -p database < database/schema.sql
   ```

---

## 📋 Quick Checklist

Before uploading:
- [ ] Build frontend: `cd client && npm run build`
- [ ] Configure `.env` with production values
- [ ] Change JWT_SECRET to random string
- [ ] Test locally: `node src/server.js`
- [ ] Create database backup

After uploading:
- [ ] Install dependencies: `npm install --production`
- [ ] Import database schema
- [ ] Configure environment variables
- [ ] Start application
- [ ] Test login at http://your-domain.com
- [ ] Change default admin password

---

## 🔧 Troubleshooting

**Port already in use:**
```bash
# Find process using port 3000
lsof -i :3000
# Kill it
kill -9 <PID>
```

**Database connection error:**
- Check .env credentials
- Ensure MySQL is running
- Test connection: `mysql -u user -p database`

**Permission errors:**
```bash
# Fix folder permissions
chmod -R 755 /var/www/pharmacy
chown -R www-data:www-data /var/www/pharmacy
```

**Application not starting:**
```bash
# Check logs
pm2 logs pharmacy-api
# Or
journalctl -u pharmacy -f
```

---

## 📞 Need Help?

Common hosting providers with Node.js support:
- **Heroku** - Easy, free tier available
- **DigitalOcean** - $5/month VPS
- **AWS EC2** - Scalable, free tier
- **Vercel** - Frontend hosting
- **Railway** - Simple deployment
- **Render** - Free tier available

Choose based on your budget and technical expertise!
