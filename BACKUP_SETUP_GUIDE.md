# Database Backup System - Setup Guide

## Overview
Automated backup system for the Pharmacy Management System database with 30-day retention.

---

## Quick Start

### 1. Fix Stock Alerts Schema
```bash
node scripts/fix-stock-alerts-schema.js
```

### 2. Test Excel Import
```bash
node scripts/test-excel-import.js
```

### 3. Manual Backup
```bash
node scripts/backup-database.js
```

### 4. Restore from Backup
```bash
node scripts/restore-database.js
```

---

## Automated Daily Backups

### Windows Task Scheduler

1. **Open Task Scheduler**
   - Press `Win + R`
   - Type `taskschd.msc`
   - Press Enter

2. **Create New Task**
   - Click "Create Basic Task"
   - Name: "Pharmacy DB Backup"
   - Description: "Daily database backup at 2 AM"

3. **Set Trigger**
   - Trigger: Daily
   - Start: Tomorrow at 2:00 AM
   - Recur every: 1 day

4. **Set Action**
   - Action: Start a program
   - Program: `C:\Program Files\nodejs\node.exe`
   - Arguments: `C:\Users\Anu\Desktop\bonsa\scripts\backup-database.js`
   - Start in: `C:\Users\Anu\Desktop\bonsa`

5. **Finish**
   - Check "Open Properties dialog"
   - Under "General" tab, select "Run whether user is logged on or not"
   - Click OK

---

## Manual Backup Commands

### Create Backup
```bash
# Using Node.js script
node scripts/backup-database.js

# Or using mysqldump directly
mysqldump -u root -p pharmacy_db > backups/manual_backup.sql
```

### List Backups
```bash
dir backups\*.sql
```

### Restore Backup
```bash
# Interactive restore
node scripts/restore-database.js

# Or using mysql directly
mysql -u root -p pharmacy_db < backups/pharmacy_db_backup_2025-11-23_02-00-00.sql
```

---

## Backup Features

### ✅ What's Included
- All database tables and data
- User accounts and permissions
- Stored procedures and triggers
- Database structure (schema)

### 📁 Backup Location
- Directory: `C:\Users\Anu\Desktop\bonsa\backups\`
- Format: `pharmacy_db_backup_YYYY-MM-DD_HH-MM-SS.sql`
- Retention: 30 days (automatic cleanup)

### 🔒 Security
- Backups stored locally
- Recommend copying to external drive weekly
- Consider cloud backup for critical data

---

## Testing the Backup System

### Test 1: Create Backup
```bash
node scripts/backup-database.js
```
**Expected Output:**
```
🔄 Starting database backup...
✅ Backup completed successfully!
📦 File size: 2.45 MB
```

### Test 2: Verify Backup File
```bash
# Check if file exists and has content
dir backups\*.sql
```

### Test 3: Test Restore (Use Test Database!)
```bash
# Create test database first
mysql -u root -p -e "CREATE DATABASE pharmacy_db_test;"

# Restore to test database
mysql -u root -p pharmacy_db_test < backups/latest_backup.sql

# Verify
mysql -u root -p pharmacy_db_test -e "SHOW TABLES;"
```

---

## Troubleshooting

### Issue: "mysqldump not found"
**Solution:** Add MySQL to PATH
```bash
# Add to System Environment Variables
C:\Program Files\MySQL\MySQL Server 8.0\bin
```

### Issue: "Access denied"
**Solution:** Check database credentials in `.env` file
```
DB_HOST=localhost
DB_USER=root
DB_PASSWORD=your_password
DB_NAME=pharmacy_db
```

### Issue: "Backup file is empty"
**Solution:** Check MySQL service is running
```bash
# Check MySQL service
Get-Service -Name MySQL*

# Start if stopped
Start-Service -Name MySQL80
```

---

## Best Practices

### Daily Tasks
- ✅ Automated backup runs at 2 AM
- ✅ Verify backup completed (check logs)

### Weekly Tasks
- ✅ Copy latest backup to external drive
- ✅ Test restore on test database
- ✅ Review backup file sizes

### Monthly Tasks
- ✅ Archive important backups
- ✅ Review retention policy
- ✅ Update backup procedures

---

## Emergency Recovery

### If Database is Corrupted

1. **Stop the application**
   ```bash
   # Stop all node processes
   Stop-Process -Name node -Force
   ```

2. **Restore from latest backup**
   ```bash
   node scripts/restore-database.js
   # Select the most recent backup
   ```

3. **Verify restoration**
   ```bash
   # Check tables exist
   mysql -u root -p pharmacy_db -e "SHOW TABLES;"
   
   # Check data
   mysql -u root -p pharmacy_db -e "SELECT COUNT(*) FROM medicines;"
   ```

4. **Restart application**
   ```bash
   npm run server
   cd client && npm run dev
   ```

---

## Cloud Backup (Recommended)

### Option 1: Google Drive
- Install Google Drive Desktop
- Set backup folder to sync
- Automatic cloud backup

### Option 2: Dropbox
- Install Dropbox
- Move backups folder to Dropbox
- Create symlink to original location

### Option 3: OneDrive
- Use OneDrive folder for backups
- Automatic sync to cloud

---

## Backup Monitoring

### Check Last Backup
```bash
# List recent backups
dir backups\*.sql /O-D | Select-Object -First 5
```

### Backup Size Monitoring
```bash
# Check total backup size
Get-ChildItem backups\*.sql | Measure-Object -Property Length -Sum
```

### Email Notifications (Optional)
Add email notification to backup script for failures.

---

## Summary

✅ **Completed:**
1. Stock alerts schema fixed
2. Excel import tested
3. Browser cache clear instructions
4. Automated backup system created

🎯 **Next Steps:**
1. Run `node scripts/fix-stock-alerts-schema.js`
2. Test Excel import with sample file
3. Set up Windows Task Scheduler for daily backups
4. Test restore procedure once

📞 **Support:**
- Backup issues: Check MySQL service and credentials
- Restore issues: Verify backup file integrity
- Automation issues: Check Task Scheduler logs
