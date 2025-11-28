# MySQL Setup Guide - Enhanced Inventory System

## 🎯 MySQL Configuration

Your system is now configured to use MySQL. Follow these steps:

## Step 1: Configure MySQL Password

Edit your `.env` file and set your MySQL password:

```env
DB_TYPE=mysql
DB_HOST=127.0.0.1
DB_USER=root
DB_PASSWORD=your_actual_mysql_password_here
DB_NAME=pharmacy_db
```

**Important:** Replace `your_actual_mysql_password_here` with your real MySQL root password.

## Step 2: Ensure MySQL is Running

### On Windows (WAMP/XAMPP):
- Start WAMP/XAMPP control panel
- Start MySQL service
- Verify it's running (green light)

### Check MySQL Connection:
```bash
mysql -u root -p
```
Enter your password when prompted.

## Step 3: Create Database (if not exists)

```sql
CREATE DATABASE IF NOT EXISTS pharmacy_db;
USE pharmacy_db;
```

Or run the setup script:
```bash
mysql -u root -p < database/schema.sql
```

## Step 4: Run Enhanced Inventory Migration

```bash
npm run migrate:enhanced
```

**Expected Output:**
```
🚀 Starting enhanced inventory system migration...
✅ Connected to database
📝 Executing SQL statements...
✅ Created table: purchase_orders
✅ Created table: warehouses
✅ Altered table: medicines
...
✅ Enhanced inventory system migration completed!
```

## Step 5: Verify Installation

```bash
npm run verify:enhanced
```

This will check:
- ✅ All 13 new tables created
- ✅ All enhanced columns added
- ✅ Indexes created
- ✅ System settings configured

## Step 6: Start the System

```bash
npm run dev
```

You should see:
```
Server running on port 3000
🚀 Starting enhanced stock monitoring (interval: 60 minutes)...
Enhanced stock monitoring active
```

## 🔧 Troubleshooting

### Error: "Access denied for user 'root'@'localhost'"

**Solution 1: Check Password**
```env
# In .env file
DB_PASSWORD=your_correct_password
```

**Solution 2: Grant Permissions**
```sql
-- Login to MySQL as admin
mysql -u root -p

-- Grant permissions
GRANT ALL PRIVILEGES ON pharmacy_db.* TO 'root'@'localhost';
FLUSH PRIVILEGES;
```

**Solution 3: Create New User**
```sql
-- Create dedicated user
CREATE USER 'pharmacy_user'@'localhost' IDENTIFIED BY 'strong_password';
GRANT ALL PRIVILEGES ON pharmacy_db.* TO 'pharmacy_user'@'localhost';
FLUSH PRIVILEGES;
```

Then update `.env`:
```env
DB_USER=pharmacy_user
DB_PASSWORD=strong_password
```

### Error: "Unknown database 'pharmacy_db'"

**Solution:**
```bash
# Create database first
mysql -u root -p -e "CREATE DATABASE pharmacy_db;"

# Or run schema
mysql -u root -p < database/schema.sql
```

### Error: "Can't connect to MySQL server"

**Solution:**
1. Check if MySQL is running
2. Verify host and port in `.env`
3. Check firewall settings
4. Try `127.0.0.1` instead of `localhost`

### Error: "Table already exists"

**This is normal!** The migration script handles this gracefully. These count as "Skipped" not errors.

## 📊 Verify Database Structure

After migration, check your database:

```sql
-- Login to MySQL
mysql -u root -p pharmacy_db

-- List all tables
SHOW TABLES;

-- Check new tables
DESCRIBE purchase_orders;
DESCRIBE warehouses;
DESCRIBE stock_movements;

-- Check enhanced columns
DESCRIBE medicines;
DESCRIBE sales_invoices;
```

You should see:
- Original tables (medicines, sales_invoices, etc.)
- 13 new tables (purchase_orders, warehouses, etc.)
- New columns in existing tables (sku, order_status, etc.)

## 🎯 Test the System

### Test 1: Check API Health
```bash
curl http://localhost:3000/api/health
```

Expected: `{"status":"ok","message":"Pharmacy Management System API"}`

### Test 2: Check Dashboard (requires auth token)
```bash
curl -H "Authorization: Bearer YOUR_TOKEN" http://localhost:3000/api/reports/dashboard
```

### Test 3: Check Stock Alerts
```bash
curl -H "Authorization: Bearer YOUR_TOKEN" http://localhost:3000/api/stock-alerts
```

### Test 4: Trigger Manual Stock Check
```bash
curl -X POST -H "Authorization: Bearer YOUR_TOKEN" http://localhost:3000/api/stock-alerts/check
```

## 📋 Database Backup (Recommended)

Before running migration, backup your database:

```bash
# Backup
mysqldump -u root -p pharmacy_db > backup_before_upgrade.sql

# Restore if needed
mysql -u root -p pharmacy_db < backup_before_upgrade.sql
```

## 🚀 Quick Start Commands

```bash
# 1. Configure .env with MySQL password
# 2. Ensure MySQL is running
# 3. Run migration
npm run migrate:enhanced

# 4. Verify
npm run verify:enhanced

# 5. Start system
npm run dev
```

## ✅ Success Indicators

You'll know everything is working when:
- ✅ Migration completes without errors
- ✅ Verification shows all tables present
- ✅ Server starts with "Enhanced stock monitoring active"
- ✅ API endpoints respond
- ✅ No database connection errors

## 📚 Next Steps

After successful setup:
1. ✅ Review **ENHANCED_QUICKSTART.md** for usage examples
2. ✅ Check **ENHANCED_INVENTORY_GUIDE.md** for complete documentation
3. ✅ Test creating a purchase order
4. ✅ Generate reports
5. ✅ Configure notifications (optional)

## 🔐 Security Best Practices

1. **Use Strong Password:**
   ```env
   DB_PASSWORD=Use_A_Strong_P@ssw0rd_Here
   ```

2. **Create Dedicated User:**
   ```sql
   CREATE USER 'pharmacy_app'@'localhost' IDENTIFIED BY 'strong_password';
   GRANT SELECT, INSERT, UPDATE, DELETE ON pharmacy_db.* TO 'pharmacy_app'@'localhost';
   ```

3. **Never Commit .env:**
   - `.env` is in `.gitignore`
   - Use `.env.example` as template

4. **Regular Backups:**
   ```bash
   # Daily backup script
   mysqldump -u root -p pharmacy_db > backup_$(date +%Y%m%d).sql
   ```

## 🆘 Still Having Issues?

1. **Check MySQL Service:**
   - Windows: Services → MySQL → Running
   - WAMP: Green icon
   - XAMPP: MySQL status green

2. **Check Logs:**
   - MySQL error log
   - Application console output

3. **Test Connection:**
   ```bash
   mysql -u root -p -h 127.0.0.1 -e "SELECT 1;"
   ```

4. **Verify Port:**
   ```bash
   netstat -an | findstr 3306
   ```

## 📞 Common MySQL Ports

- Default: 3306
- WAMP: 3306
- XAMPP: 3306

If using different port, update `.env`:
```env
DB_PORT=3307
```

---

**Database**: MySQL  
**Migration Script**: apply-enhanced-inventory.js  
**Status**: Ready to Run ✅
