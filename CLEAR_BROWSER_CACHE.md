# Clear Browser Cache - Instructions

## Why Clear Cache?

The Excel template download may show an old version due to browser caching. Clearing the cache ensures you get the latest template with all 14 fields.

---

## Method 1: Hard Refresh (Quickest)

### On the Medicines Page:
1. Press **Ctrl + Shift + R** (Windows/Linux)
2. Or **Ctrl + F5**
3. Or **Shift + F5**
4. Then click "Download Template"

---

## Method 2: Clear Browser Cache (Recommended)

### Google Chrome / Microsoft Edge
1. Press **Ctrl + Shift + Delete**
2. Select **"Cached images and files"**
3. Time range: **"Last hour"** or **"All time"**
4. Click **"Clear data"**
5. Refresh the page (F5)

### Mozilla Firefox
1. Press **Ctrl + Shift + Delete**
2. Select **"Cache"**
3. Time range: **"Everything"**
4. Click **"Clear Now"**
5. Refresh the page (F5)

---

## Method 3: Direct API Access (Bypass Cache)

### Access Template Directly:
1. Make sure you're logged into the application
2. Open a new browser tab
3. Paste this URL:
   ```
   http://localhost:3000/api/bulk-import/template/medicines
   ```
4. Press Enter
5. The file will download directly from the server

---

## Method 4: Use Pre-Generated Template

### Use the Test Template:
The file `test_medicines_template.xlsx` in your project root folder has all 14 columns and is ready to use.

**Location:** `C:\Users\Anu\Desktop\bonsa\test_medicines_template.xlsx`

**Columns included:**
1. generic_name
2. brand_name
3. category
4. form
5. strength
6. purchase_price
7. selling_price
8. reorder_level
9. max_stock_level
10. batch_number
11. quantity
12. expiry_date
13. barcode
14. sku

---

## Verify Template is Correct

After downloading, open the Excel file and check:
- ✅ Should have **14 columns**
- ✅ Should have **2 example rows** (Paracetamol and Amoxicillin)
- ✅ Should include **batch_number**, **quantity**, **expiry_date**

If you see only 9 columns, the cache wasn't cleared properly. Try Method 3 or 4.

---

## For Cosmetics Template

Same steps apply for cosmetics template:
- URL: `http://localhost:3000/api/cosmetics/template`
- Should have **11 columns**
- Includes batch_number, quantity, expiry_date

---

## Still Having Issues?

1. **Restart the browser completely**
2. **Try a different browser** (Chrome, Firefox, Edge)
3. **Use incognito/private mode**
4. **Use the pre-generated template** from project folder

---

## Developer Note

If the template still doesn't work after all these steps, the backend server may need to be restarted:

```bash
# Stop all node processes
Stop-Process -Name node -Force

# Restart servers
npm run server
cd client && npm run dev
```
