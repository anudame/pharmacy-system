# Enhanced Inventory System - Quick Start Guide

## 🚀 Getting Started in 3 Steps

### Step 1: Apply Database Updates

Run the migration to add all new features:

```bash
npm run migrate:enhanced
```

**What this does:**
- ✅ Adds SKU and serial number tracking
- ✅ Creates purchase order tables
- ✅ Sets up warehouse management
- ✅ Enables advanced stock alerts
- ✅ Adds reporting tables
- ✅ Configures system settings

### Step 2: Configure Notifications (Optional)

Edit your `.env` file:

```env
# Stock monitoring interval (minutes)
STOCK_ALERT_INTERVAL=60

# Email for alerts
ALERT_EMAIL=manager@yourpharmacy.com

# Email settings (optional)
SMTP_HOST=smtp.gmail.com
SMTP_PORT=587
SMTP_USER=your-email@gmail.com
SMTP_PASSWORD=your-app-password

# Telegram (optional)
TELEGRAM_BOT_TOKEN=your-bot-token
TELEGRAM_CHAT_ID=your-chat-id
```

### Step 3: Start the System

```bash
npm run dev
```

You'll see:
```
Server running on port 3000
Enhanced stock monitoring active (interval: 60 minutes)
```

## 🎯 Key Features Overview

### 1. Enhanced Stock Alerts

**Automatic monitoring for:**
- 🔴 Low stock (below reorder level)
- 🟣 Overstock (above max level)
- 🟡 Expiring soon (7, 15, 30, 90 days)
- 🔴 Expired items

**View alerts:**
```
GET /api/stock-alerts
GET /api/stock-alerts?alertType=low_stock&priority=critical
```

### 2. Purchase Order Management

**Create a PO:**
```javascript
POST /api/purchase-orders
{
  "supplierId": 1,
  "orderDate": "2024-01-15",
  "items": [
    {
      "medicineId": 10,
      "quantity": 100,
      "unitPurchasePrice": 5.50,
      "unitSalePrice": 8.00
    }
  ]
}
```

**Receive goods:**
```javascript
POST /api/purchase-orders/receive
{
  "poId": 5,
  "items": [
    {
      "poLineId": 12,
      "medicineId": 10,
      "batchNumber": "BATCH-001",
      "expiryDate": "2026-01-15",
      "quantityReceived": 100,
      "purchasePrice": 5.50,
      "sellingPrice": 8.00
    }
  ]
}
```

### 3. Advanced Reporting

**Dashboard summary:**
```
GET /api/reports/dashboard
```

**Sales report:**
```
GET /api/reports/sales?fromDate=2024-01-01&toDate=2024-01-31
```

**Profit & Loss:**
```
GET /api/reports/profit-loss?fromDate=2024-01-01&toDate=2024-01-31
```

**Product performance:**
```
GET /api/reports/products
```

**Expiry report:**
```
GET /api/reports/expiry?daysAhead=90
```

**Inventory turnover:**
```
GET /api/reports/inventory-turnover
```

**Order tracking:**
```
GET /api/reports/orders?orderStatus=dispatched
```

**Stock movements:**
```
GET /api/reports/stock-movements?movementType=purchase
```

### 4. Warehouse Management

**Create warehouse:**
```javascript
POST /api/warehouses
{
  "warehouseName": "Main Warehouse",
  "warehouseCode": "WH-001",
  "location": "Building A",
  "capacity": 10000
}
```

**Add bin locations:**
```javascript
POST /api/warehouses/1/bins
{
  "binCode": "A1-R2-S3",
  "section": "A1",
  "aisle": "A",
  "rack": "R2",
  "shelf": "S3",
  "capacity": 100
}
```

**View warehouse inventory:**
```
GET /api/warehouses/1/inventory
```

### 5. Order Status Tracking

**Sales invoices now include:**
- `order_status`: order_made, processing, ready_for_dispatch, dispatched, delivered
- `sales_person_id`: Who created the order
- `dispatch_date`: When shipped
- `carrier_name`: Shipping carrier
- `tracking_id`: Tracking number
- `estimated_delivery`: Expected delivery date

## 📊 New Database Tables

### Core Tables Added:
- `purchase_orders` - PO management
- `purchase_order_lines` - PO line items
- `goods_receipts` - GRN records
- `grn_lines` - GRN line items
- `po_attachments` - Document uploads
- `warehouses` - Warehouse locations
- `warehouse_bins` - Bin locations
- `serial_numbers` - Serial tracking
- `stock_movements` - Movement audit trail
- `order_status_history` - Order tracking
- `daily_sales_summary` - Sales aggregation
- `product_performance` - Product metrics
- `system_settings` - Configuration

### Enhanced Tables:
- `medicines` - Added SKU, serial tracking, position codes
- `batch_stock` - Added warehouse and bin location
- `sales_invoices` - Added order tracking fields
- `stock_alerts` - Added overstock, priorities, actions
- `suppliers` - Added performance metrics

## 🔧 System Settings

Configure via `system_settings` table:

| Setting | Default | Description |
|---------|---------|-------------|
| `inventory_method` | FIFO | FIFO, LIFO, or WEIGHTED_AVERAGE |
| `expiry_alert_days_critical` | 7 | Critical alert threshold |
| `expiry_alert_days_warning` | 30 | Warning alert threshold |
| `expiry_alert_days_info` | 90 | Info alert threshold |
| `auto_approve_po_limit` | 10000 | Auto-approve POs below this amount |
| `enable_serial_tracking` | false | Enable serial number tracking |
| `enable_barcode_scanning` | true | Enable barcode/QR scanning |
| `enable_multi_warehouse` | false | Enable multi-warehouse |

## 📱 Testing the Features

### Test Stock Alerts

1. Add a medicine with low stock
2. Wait for alert interval or trigger manually:
```
POST /api/stock-alerts/check
```
3. View alerts:
```
GET /api/stock-alerts
```

### Test Purchase Orders

1. Create a supplier (if not exists)
2. Create a PO
3. Approve the PO
4. Receive goods (create GRN)
5. Verify stock updated

### Test Reports

1. Make some sales
2. Check dashboard:
```
GET /api/reports/dashboard
```
3. Generate sales report:
```
GET /api/reports/sales
```

## 🎨 Frontend Integration

### Example: Display Dashboard

```javascript
import axios from 'axios';

async function loadDashboard() {
  const response = await axios.get('/api/reports/dashboard');
  const data = response.data;
  
  console.log('Today Sales:', data.today.total_sales);
  console.log('Month Sales:', data.month.total_sales);
  console.log('Low Stock Items:', data.lowStockCount);
  console.log('Expiring Items:', data.expiringCount);
  console.log('Pending Orders:', data.pendingOrdersCount);
}
```

### Example: Display Stock Alerts

```javascript
async function loadAlerts() {
  const response = await axios.get('/api/stock-alerts', {
    params: {
      alertType: 'low_stock',
      priority: 'critical',
      status: 'pending'
    }
  });
  
  response.data.forEach(alert => {
    console.log(`${alert.generic_name}: ${alert.current_stock} units`);
  });
}
```

### Example: Create Purchase Order

```javascript
async function createPO() {
  const po = {
    supplierId: 1,
    orderDate: new Date().toISOString().split('T')[0],
    expectedDeliveryDate: new Date(Date.now() + 7*24*60*60*1000).toISOString().split('T')[0],
    items: [
      {
        medicineId: 10,
        quantity: 100,
        unitPurchasePrice: 5.50,
        unitSalePrice: 8.00
      }
    ],
    paymentTerms: 'Net 30'
  };
  
  const response = await axios.post('/api/purchase-orders', po);
  console.log('PO Created:', response.data.poNumber);
}
```

## 🔍 Monitoring & Logs

The system logs important events:

```
🚀 Starting enhanced stock monitoring (interval: 60 minutes)...
🔍 Running stock checks...
✅ Stock checks completed: { lowStock: {...}, overstock: {...}, expiring: {...} }
```

Check server console for:
- Alert notifications sent
- Stock movements recorded
- PO status changes
- GRN creations

## 📚 Full Documentation

For complete details, see:
- `ENHANCED_INVENTORY_GUIDE.md` - Complete feature documentation
- `database/enhanced-inventory-system.sql` - Database schema
- API route files in `src/routes/`

## ⚡ Performance Tips

1. **Indexes**: All critical fields are indexed for fast queries
2. **Caching**: Consider caching dashboard data
3. **Batch Operations**: Use transactions for bulk updates
4. **Alert Intervals**: Adjust based on inventory size (30-120 minutes)
5. **Report Filters**: Always use date ranges to limit data

## 🆘 Common Issues

**Migration fails:**
- Check database connection in `.env`
- Ensure MySQL is running
- Verify user has ALTER TABLE permissions

**Alerts not working:**
- Check `STOCK_ALERT_INTERVAL` in `.env`
- Verify email/Telegram configuration
- Check server logs for errors

**Reports empty:**
- Ensure sales data exists
- Check date filters
- Verify branch/category filters

## 🎉 You're Ready!

Your pharmacy management system now has enterprise-level inventory management capabilities. Start by:

1. ✅ Running the migration
2. ✅ Creating a test purchase order
3. ✅ Checking the dashboard
4. ✅ Reviewing stock alerts

For questions, check the full guide or review the API documentation.

---

**Happy Managing! 🚀**
