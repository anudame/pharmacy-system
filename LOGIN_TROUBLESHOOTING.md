# Login Troubleshooting Guide

## Super Admin Login Credentials

**Main Branch Super Admin:**
- **Branch Name:** Main Branch (case-sensitive!)
- **Username:** admin
- **Password:** admin123

## Common Login Issues

### Issue 1: "Invalid credentials or user not found in this branch"

**Causes:**
1. Branch name doesn't match exactly (case-sensitive)
2. User not assigned to the selected branch
3. User status is inactive
4. Branch status is inactive

**Solutions:**

1. **Check exact branch name:**
   ```bash
   node -e "const mysql = require('mysql2/promise'); require('dotenv').config(); (async () => { const conn = await mysql.createConnection({ host: process.env.DB_HOST || 'localhost', user: process.env.DB_USER || 'root', password: process.env.DB_PASSWORD || '', database: process.env.DB_NAME || 'pharmacy_db' }); const [branches] = await conn.query('SELECT branch_id, branch_name, status FROM branches'); console.table(branches); await conn.end(); })()"
   ```

2. **Check user-branch assignment:**
   ```bash
   node scripts/assign-users-to-branch.js
   ```

3. **Verify user status:**
   ```bash
   node scripts/list-all-users.js
   ```

### Issue 2: Frontend not connecting to backend

**Check:**
1. Backend server is running: `npm run server`
2. Frontend dev server is running: `npm run client`
3. API URL is correct in `client/src/api/index.js`

### Issue 3: CORS errors

**Solution:**
Make sure backend has CORS enabled (already configured in `src/server.js`)

## Testing Login via API

Test login directly with the API:

```bash
node scripts/test-super-admin-login.js
```

This will:
- Check database for admin user
- Test API login
- Verify Super Admin access
- Show dashboard stats

## Manual API Test

Using curl or Postman:

```bash
curl -X POST http://localhost:3000/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "branchName": "Main Branch",
    "username": "admin",
    "password": "admin123"
  }'
```

## Frontend Login Steps

1. Open browser to `http://localhost:5173` (or your Vite port)
2. Select "Main Branch" from dropdown
3. Enter username: `admin`
4. Enter password: `admin123`
5. Click Login

## After Successful Login

You should see:
- ✅ Redirected to `/dashboard`
- ✅ Super Admin banner at top
- ✅ "Super Admin" menu item in navigation
- ✅ User info in localStorage

Check localStorage:
```javascript
// In browser console
console.log(JSON.parse(localStorage.getItem('user')))
// Should show: isSuperAdmin: true
```

## Reset Everything

If all else fails:

```bash
# 1. Stop all servers
# 2. Reset database
node scripts/set-main-branch.js
node scripts/link-sub-branches.js
node scripts/assign-users-to-branch.js

# 3. Restart servers
npm run server
npm run client
```

## Create New Admin User

If you need a fresh admin user:

```bash
node scripts/create-admin-user.js
```

## Check Server Logs

When login fails, check the terminal running `npm run server` for error messages.

## Browser Console

Check browser console (F12) for:
- Network errors
- API response errors
- JavaScript errors

## Common Mistakes

1. ❌ Typing "main branch" instead of "Main Branch"
2. ❌ Wrong password
3. ❌ Backend not running
4. ❌ User inactive in database
5. ❌ Branch inactive in database

## Support Commands

```bash
# List all branches
node -e "const mysql = require('mysql2/promise'); require('dotenv').config(); (async () => { const conn = await mysql.createConnection({ host: process.env.DB_HOST || 'localhost', user: process.env.DB_USER || 'root', password: process.env.DB_PASSWORD || '', database: process.env.DB_NAME || 'pharmacy_db' }); const [branches] = await conn.query('SELECT * FROM branches'); console.table(branches); await conn.end(); })()"

# List all users
node scripts/list-all-users.js

# Test Super Admin login
node scripts/test-super-admin-login.js

# Assign users to branches
node scripts/assign-users-to-branch.js
```

---

**Still having issues?** Check that:
1. MySQL is running
2. Database exists
3. Tables are created
4. Server is on port 3000
5. Frontend is on port 5173
