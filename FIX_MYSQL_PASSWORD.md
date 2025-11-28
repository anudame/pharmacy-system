# Fix MySQL Password Issue

## 🔴 Error: Access denied for user 'root'@'localhost' (using password: YES)

This means MySQL is rejecting your password. Here's how to fix it:

## ✅ Solution 1: Test Your Connection (Recommended)

Run this interactive helper:

```bash
npm run test:mysql
```

This will:
- Test your current .env settings
- Try common password configurations
- Guide you through fixing the issue
- Tell you exactly what to put in .env

## ✅ Solution 2: Find Your MySQL Password

### For WAMP Users:
1. Open WAMP control panel
2. Click on MySQL → MySQL Console
3. If it asks for password, that's your password
4. If it opens without asking, your password is **empty**

**If password is empty**, update `.env`:
```env
DB_PASSWORD=
```
Or just remove the DB_PASSWORD line entirely.

### For XAMPP Users:
1. Default password is usually **empty**
2. Try updating `.env`:
```env
DB_PASSWORD=
```

### For Standalone MySQL:
1. You set this during installation
2. Common defaults: empty, "root", "password", "admin"

## ✅ Solution 3: Reset MySQL Root Password

### Windows (WAMP/XAMPP):

**Option A: Using phpMyAdmin**
1. Open phpMyAdmin (http://localhost/phpmyadmin)
2. Go to User Accounts
3. Find 'root'@'localhost'
4. Click "Change password"
5. Set new password
6. Update `.env` with new password

**Option B: Using MySQL Console**
```sql
-- Login to MySQL (if you can)
mysql -u root -p

-- Change password
ALTER USER 'root'@'localhost' IDENTIFIED BY 'new_password';
FLUSH PRIVILEGES;
```

Then update `.env`:
```env
DB_PASSWORD=new_password
```

## ✅ Solution 4: Create New Database User

Instead of using root, create a dedicated user:

```sql
-- Login to MySQL as root
mysql -u root -p

-- Create new user
CREATE USER 'pharmacy_user'@'localhost' IDENTIFIED BY 'StrongPassword123';

-- Grant permissions
GRANT ALL PRIVILEGES ON pharmacy_db.* TO 'pharmacy_user'@'localhost';
FLUSH PRIVILEGES;

-- Create database
CREATE DATABASE IF NOT EXISTS pharmacy_db;
```

Then update `.env`:
```env
DB_USER=pharmacy_user
DB_PASSWORD=StrongPassword123
```

## ✅ Solution 5: Check MySQL is Running

### WAMP:
- Look for WAMP icon in system tray
- Should be green (all services running)
- If orange/red, click → MySQL → Start/Restart Service

### XAMPP:
- Open XAMPP Control Panel
- MySQL should show "Running" in green
- If not, click "Start"

### Verify MySQL is Running:
```bash
# Check if MySQL is listening on port 3306
netstat -an | findstr 3306
```

Should show: `0.0.0.0:3306` or `127.0.0.1:3306`

## ✅ Solution 6: Try Different Hosts

Sometimes `localhost` doesn't work. Try:

```env
# Option 1: Use IP address
DB_HOST=127.0.0.1

# Option 2: Use localhost
DB_HOST=localhost
```

## 🧪 Test Your Configuration

After updating `.env`, test the connection:

```bash
npm run test:mysql
```

Or test manually:
```bash
mysql -h 127.0.0.1 -u root -p
```

Enter your password when prompted. If it works, use that password in `.env`.

## 📋 Common Password Configurations

Try these in order:

### 1. Empty Password (Most Common for WAMP/XAMPP)
```env
DB_PASSWORD=
```

### 2. Default Passwords
```env
DB_PASSWORD=root
# or
DB_PASSWORD=password
# or
DB_PASSWORD=admin
```

### 3. Your Custom Password
```env
DB_PASSWORD=your_actual_password
```

## 🔍 Verify .env File

Your `.env` should look like this:

```env
PORT=3000
DB_TYPE=mysql
DB_HOST=127.0.0.1
DB_USER=root
DB_PASSWORD=your_actual_password_here
DB_NAME=pharmacy_db
JWT_SECRET=my_secret_key_12345
NODE_ENV=development
```

**Important:** 
- No quotes around the password
- No spaces around the `=`
- Replace `your_actual_password_here` with real password

## ✅ After Fixing

Once you can connect:

```bash
# 1. Test connection
npm run test:mysql

# 2. Run migration
npm run migrate:enhanced

# 3. Start system
npm run dev
```

## 🆘 Still Not Working?

### Check MySQL Error Log:
- WAMP: `C:\wamp64\logs\mysql.log`
- XAMPP: `C:\xampp\mysql\data\*.err`

### Try Command Line:
```bash
# Test connection
mysql -h 127.0.0.1 -u root -p

# If it works, you're using the right password
# If it fails, you need to reset MySQL password
```

### Last Resort - Reinstall MySQL:
1. Backup your data first!
2. Uninstall MySQL/WAMP/XAMPP
3. Reinstall
4. Set a known password during installation

## 📞 Quick Checklist

- [ ] MySQL service is running (green in WAMP/XAMPP)
- [ ] Correct password in `.env` (no quotes, no spaces)
- [ ] Database `pharmacy_db` exists (or will be created)
- [ ] User has proper permissions
- [ ] Can connect via command line: `mysql -u root -p`
- [ ] Test script passes: `npm run test:mysql`

---

**Once connection works, proceed with migration:**
```bash
npm run migrate:enhanced
```
