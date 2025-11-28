# 📊 Bulk Import - Quick Start

## 🚀 5-Minute Setup

### Step 1: Access Bulk Import
Go to any of these pages:
- **Medicines** → Click "Download Template" / "Bulk Import"
- **Cosmetics** → Click "Download Template" / "Bulk Import"
- **Bulk Import Center** → All imports in one place

### Step 2: Download Template
Click "📥 Download Template" button for the data type you want to import.

### Step 3: Fill Your Data
Open the Excel file and fill in your data:
- Row 1 = Column headers (don't change)
- Row 2+ = Your data
- Follow the sample data format

### Step 4: Upload
Click "📤 Bulk Import" and select your filled Excel file.

### Step 5: Review Results
Check the import results:
- ✅ Success count
- ❌ Error count (with details)
- Fix errors and re-upload if needed

---

## 📋 Available Import Types

| Type | Required Fields | Optional Fields |
|------|----------------|-----------------|
| **Medicines** | generic_name | brand_name, category, form, strength, barcode, sku, prices, batch_number, quantity, expiry_date |
| **Stock** | batch_number, quantity, (barcode OR sku OR generic_name) | expiry_date, prices, warehouse_id, bin_location |
| **Customers** | name | phone, email, address, credit_limit |
| **Suppliers** | name | contact_person, phone, email, address, payment_terms |
| **Cosmetics** | product_name | brand, category, barcode, sku, prices, quantity, reorder_level |

---

## ✅ Best Practices

1. **Always use the template** - Ensures correct format
2. **Test with 5-10 rows first** - Verify format before bulk upload
3. **Use unique identifiers** - Barcodes, SKUs, emails should be unique
4. **Date format: YYYY-MM-DD** - Example: 2025-12-31
5. **Decimal format: Use dot** - Example: 5.50 (not 5,50)
6. **Remove empty rows** - Clean up your Excel file
7. **Max file size: 5MB** - Split larger files
8. **Batch size: 100-500 items** - Best performance

---

## 🔧 Common Issues & Solutions

### "Only Excel files are allowed"
- Save as .xlsx or .xls format (not CSV)

### "Excel file is empty"
- Ensure data starts from row 2
- Row 1 should have column headers

### "Required field missing"
- Check all required fields are filled
- Review template for required columns

### "Medicine not found" (Stock Import)
- Medicine must exist before adding stock
- Use exact barcode/SKU/name match

### "Duplicate barcode"
- Each barcode must be unique
- Check for duplicates in your file

---

## 🎯 Common Scenarios

### Initial System Setup
```
1. Import Suppliers
2. Import Customers
3. Import Medicines (with initial stock)
4. Import Cosmetics
```

### Monthly Stock Update
```
1. Download stock template
2. Add new batches for existing medicines
3. Upload to update inventory
```

### New Product Launch
```
1. Download medicines/cosmetics template
2. Add new products with details
3. Upload to add to catalog
```

---

## 🧪 Test the Feature

Run the test script:
```bash
node scripts/test-bulk-import-endpoints.js
```

This will:
- Test all template downloads
- Test all import endpoints
- Create sample test data
- Verify everything works

---

## 📞 Need Help?

1. Check error messages in import results
2. Verify Excel format matches template
3. Test with template file first
4. Review server logs for detailed errors

---

**Feature**: Complete Bulk Import System  
**Status**: ✅ Production Ready  
**Supported Formats**: Excel (.xlsx, .xls)  
**Max File Size**: 5MB  
**Entities**: Medicines, Stock, Customers, Suppliers, Cosmetics
