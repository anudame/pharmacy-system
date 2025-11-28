# Complete Bulk Import Guide

## 📊 Overview

Import large amounts of data quickly using Excel files. Perfect for initial system setup or regular bulk updates.

## 🎯 Supported Import Types

1. **Medicines** - Medicine catalog with batch stock
2. **Stock** - Add stock to existing medicines
3. **Customers** - Customer/patient records
4. **Suppliers** - Supplier information
5. **Cosmetics** - Cosmetic products

## 📋 API Endpoints

### Medicines
```
GET  /api/bulk-import/template/medicines  - Download template
POST /api/bulk-import/medicines           - Upload medicines
```

### Stock
```
GET  /api/bulk-import/template/stock      - Download template
POST /api/bulk-import/stock               - Upload stock
```

### Customers
```
GET  /api/bulk-import/template/customers  - Download template
POST /api/bulk-import/customers           - Upload customers
```

### Suppliers
```
GET  /api/bulk-import/template/suppliers  - Download template
POST /api/bulk-import/suppliers           - Upload suppliers
```

### Cosmetics
```
GET  /api/bulk-import/template/cosmetics  - Download template
POST /api/bulk-import/cosmetics           - Upload cosmetics
```

## 📝 Template Formats

### 1. Medicines Template

| Column | Required | Description | Example |
|--------|----------|-------------|---------|
| generic_name | ✅ Yes | Generic medicine name | Paracetamol |
| brand_name | No | Brand name | Tylenol |
| category | No | Category name | Analgesic |
| form | No | Medicine form | Tablet |
| strength | No | Dosage strength | 500mg |
| barcode | No | Barcode number | 1234567890 |
| sku | No | Stock keeping unit | MED-001 |
| purchase_price | No | Purchase price | 5.00 |
| selling_price | No | Selling price | 8.00 |
| reorder_level | No | Reorder threshold | 10 |
| max_stock_level | No | Maximum stock | 1000 |
| batch_number | No | Initial batch number | BATCH-001 |
| quantity | No | Initial quantity | 100 |
| expiry_date | No | Expiry date | 2025-12-31 |

### 2. Stock Template

| Column | Required | Description | Example |
|--------|----------|-------------|---------|
| barcode | One of these | Medicine barcode | 1234567890 |
| sku | One of these | Medicine SKU | MED-001 |
| generic_name | One of these | Medicine name | Paracetamol |
| batch_number | ✅ Yes | Batch number | BATCH-002 |
| quantity | ✅ Yes | Quantity to add | 50 |
| expiry_date | No | Expiry date | 2025-12-31 |
| purchase_price | No | Purchase price | 5.00 |
| selling_price | No | Selling price | 8.00 |
| position_code | No | Storage position | A1-R2-S3 |
| warehouse_id | No | Warehouse ID | 1 |
| bin_location | No | Bin location | BIN-001 |

### 3. Customers Template

| Column | Required | Description | Example |
|--------|----------|-------------|---------|
| name | ✅ Yes | Customer name | John Doe |
| phone | No | Phone number | 1234567890 |
| email | No | Email address | john@example.com |
| address | No | Full address | 123 Main St, City |
| credit_limit | No | Credit limit | 5000 |

### 4. Suppliers Template

| Column | Required | Description | Example |
|--------|----------|-------------|---------|
| name | ✅ Yes | Supplier name | ABC Pharmaceuticals |
| contact_person | No | Contact person | Mr. Kumar |
| phone | No | Phone number | 1234567890 |
| email | No | Email address | abc@pharma.com |
| address | No | Full address | 123 Industrial Area |
| payment_terms | No | Payment terms | Net 30 |

### 5. Cosmetics Template

| Column | Required | Description | Example |
|--------|----------|-------------|---------|
| product_name | ✅ Yes | Product name | Face Cream |
| brand | No | Brand name | Beauty Brand |
| category | No | Category name | Skincare |
| barcode | No | Barcode | COS001 |
| sku | No | SKU | SKU-COS-001 |
| purchase_price | No | Purchase price | 150 |
| selling_price | No | Selling price | 250 |
| quantity | No | Initial quantity | 50 |
| reorder_level | No | Reorder level | 10 |

## 💻 Usage Examples

### Using cURL

```bash
# Download template
curl -H "Authorization: Bearer YOUR_TOKEN" \
  http://localhost:3000/api/bulk-import/template/medicines \
  -o medicines_template.xlsx

# Upload file
curl -X POST \
  -H "Authorization: Bearer YOUR_TOKEN" \
  -F "file=@medicines.xlsx" \
  http://localhost:3000/api/bulk-import/medicines
```

### Using JavaScript/Axios

```javascript
// Download template
const downloadTemplate = async (type) => {
  const response = await axios.get(`/api/bulk-import/template/${type}`, {
    responseType: 'blob'
  });
  
  const url = window.URL.createObjectURL(new Blob([response.data]));
  const link = document.createElement('a');
  link.href = url;
  link.setAttribute('download', `${type}_template.xlsx`);
  document.body.appendChild(link);
  link.click();
  link.remove();
};

// Upload file
const uploadFile = async (type, file) => {
  const formData = new FormData();
  formData.append('file', file);
  
  const response = await axios.post(`/api/bulk-import/${type}`, formData, {
    headers: { 'Content-Type': 'multipart/form-data' }
  });
  
  return response.data;
};
```

## 📊 Response Format

### Success Response
```json
{
  "success": true,
  "message": "Import completed: 95 successful, 5 failed",
  "successCount": 95,
  "errorCount": 5,
  "errors": [
    {
      "row": 10,
      "data": "Aspirin",
      "error": "Duplicate barcode"
    }
  ]
}
```

### Error Response
```json
{
  "error": "No file uploaded"
}
```

## ✅ Best Practices

1. **Always Download Template First** - Ensures correct format
2. **Test with Small Files** - Upload 5-10 items first
3. **Check Error Messages** - Review and fix issues
4. **Use Unique Identifiers** - Unique barcodes, SKUs, emails
5. **Date Format** - Use YYYY-MM-DD (2025-12-31)
6. **Decimal Numbers** - Use dot (.) not comma (5.50)
7. **Remove Empty Rows** - Clean up Excel file
8. **Batch Size** - Upload 100-500 items at a time

## 🔧 Troubleshooting

### "Only Excel files are allowed"
- Ensure file extension is .xlsx or .xls
- Save as Excel format, not CSV

### "Excel file is empty"
- Check that sheet has data rows
- Ensure data starts from row 2

### "Required field missing"
- Check all required fields are filled
- Review template for required columns

### File size limit exceeded
- Maximum file size: 5MB
- Split large files into smaller batches

## 🎯 Common Use Cases

### Initial System Setup
1. Download all templates
2. Fill in your complete data
3. Upload in this order:
   - Suppliers
   - Customers
   - Medicines (with initial stock)
   - Cosmetics

### Monthly Stock Update
1. Download stock template
2. Add new batches
3. Upload to update inventory

### Supplier Delivery
1. Use stock template
2. Add all items from delivery note
3. Upload to record receipt

### New Product Launch
1. Use medicines or cosmetics template
2. Add new products with details
3. Upload to add to catalog

## 📈 Performance Tips

- Upload during off-peak hours
- Use stable internet connection
- Pre-validate data in Excel
- Split very large files (>1000 rows)
- Remove unnecessary columns

## 🚀 Quick Start

1. **Go to the relevant page** (Medicines, Cosmetics, etc.)
2. **Click "Download Template"** button
3. **Fill in your data** in Excel
4. **Click "Bulk Import"** and select your file
5. **Review results** - check success/error counts
6. **Fix errors** if any and re-upload failed rows

---

**Feature**: Complete Bulk Import System  
**Version**: 2.0.0  
**Status**: Production Ready ✅
