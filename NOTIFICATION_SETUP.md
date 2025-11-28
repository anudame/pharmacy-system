# Notification Setup Guide

This guide will help you configure email and Telegram notifications for low stock alerts.

## 📧 Email Setup (Gmail)

### Step 1: Enable 2-Factor Authentication
1. Go to your Google Account: https://myaccount.google.com/
2. Click on "Security" in the left menu
3. Enable "2-Step Verification"

### Step 2: Generate App Password
1. Go to: https://myaccount.google.com/apppasswords
2. Select "Mail" and "Other (Custom name)"
3. Enter "Pharmacy System" as the name
4. Click "Generate"
5. Copy the 16-character password (remove spaces)

### Step 3: Update .env File
```env
SMTP_HOST=smtp.gmail.com
SMTP_PORT=587
SMTP_USER=youremail@gmail.com
SMTP_PASSWORD=abcd efgh ijkl mnop  # Paste the app password here
ALERT_EMAIL=manager@pharmacy.com    # Where to send alerts
```

## 📱 Telegram Setup

### Step 1: Create a Telegram Bot
1. Open Telegram and search for `@BotFather`
2. Send `/newbot` command
3. Follow instructions to name your bot
4. Copy the **Bot Token** (looks like: `123456789:ABCdefGHIjklMNOpqrsTUVwxyz`)

### Step 2: Get Your Chat ID
1. Search for `@userinfobot` in Telegram
2. Start a chat with it
3. It will send you your **Chat ID** (a number like: `123456789`)

**OR** for group notifications:
1. Add your bot to a Telegram group
2. Send a message in the group
3. Visit: `https://api.telegram.org/bot<YOUR_BOT_TOKEN>/getUpdates`
4. Look for `"chat":{"id":-123456789}` in the response

### Step 3: Update .env File
```env
TELEGRAM_BOT_TOKEN=123456789:ABCdefGHIjklMNOpqrsTUVwxyz
TELEGRAM_CHAT_ID=123456789
```

## 🗄️ Database Setup

Run the migration to create the alerts table:

```bash
mysql -u root -p pharmacy_db < database/add-stock-alerts.sql
```

## 📦 Install Dependencies

```bash
npm install nodemailer axios
```

## 🚀 Activate Monitoring

The stock monitoring will start automatically when you run the server. It checks:
- **Low Stock**: Every 60 minutes, alerts if stock <= reorder level
- **Expiring Stock**: Medicines expiring within 90 days

## 🧪 Test Notifications

Create a test script to verify your setup:

```bash
node -e "require('./src/services/notification.service').sendTelegram('Test message from Pharmacy System 🏥')"
```

## ⚙️ Configuration

Edit `src/services/stock-monitor.service.js` to change:
- Check interval (default: 60 minutes)
- Expiry warning period (default: 90 days)
- Alert cooldown periods

## 📝 Notes

- Notifications won't be sent if credentials are not configured (system will log and continue)
- Duplicate alerts are prevented (24 hours for low stock, 7 days for expiry)
- All alerts are logged in the `stock_alerts` table

## 🔒 Security

- Never commit your `.env` file to version control
- Keep your bot token and app password secret
- Use environment variables in production
