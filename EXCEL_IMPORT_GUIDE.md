# Excel Bulk Import Guide

## 📊 Overview

Quickly add multiple medicines and stock batches by uploading Excel files. Perfect for initial setup or bulk updates.

## 🚀 Features

1. **Bulk Medicine Import** - Add multiple medicines at once
2. **Bulk Stock Import** - Add stock to existing medicines
3. **Excel Templates** - Download pre-formatted templates
4. **Error Reporting** - See which rows failed and why
5. **Automatic Category/Form Creation** - Creates categories and forms if they don't exist

## 📋 API Endpoints

### 1. Download Medicine Template
```
GET /api/bulk-import/template/medicines
```

Downloads an Excel template with sample data and all required columns.

### 2. Upload Medicines
```
POST /api/bulk-import/medicines
Content-Type: multipart/form-data
Body: file (Excel file)
```

### 3. Download Stock Template
```
GET /api/bulk-import/template/stock
```

### 4. Upload Stock
```
POST /api/bulk-import/stock
Content-Type: multipart/form-data
Body: file (Excel file)
```

## 📝 Medicine Template Format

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

## 📝 Stock Template Format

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

**Note:** For stock import, you must provide at least ONE of: barcode, sku, or generic_name to identify the medicine.

## 💻 Usage Examples

### Using cURL

**Download Template:**
```bash
curl -H "Authorization: Bearer YOUR_TOKEN" \
  http://localhost:3000/api/bulk-import/template/medicines \
  -o medicines_template.xlsx
```

**Upload Medicines:**
```bash
curl -X POST \
  -H "Authorization: Bearer YOUR_TOKEN" \
  -F "file=@medicines.xlsx" \
  http://localhost:3000/api/bulk-import/medicines
```

**Upload Stock:**
```bash
curl -X POST \
  -H "Authorization: Bearer YOUR_TOKEN" \
  -F "file=@stock.xlsx" \
  http://localhost:3000/api/bulk-import/stock
```

### Using JavaScript/Axios

```javascript
// Download template
const downloadTemplate = async () => {
  const response = await axios.get('/api/bulk-import/template/medicines', {
    responseType: 'blob'
  });
  
  const url = window.URL.createObjectURL(new Blob([response.data]));
  const link = document.createElement('a');
  link.href = url;
  link.setAttribute('download', 'medicines_template.xlsx');
  document.body.appendChild(link);
  link.click();
};

// Upload file
const uploadMedicines = async (file) => {
  const formData = new FormData();
  formData.append('file', file);
  
  const response = await axios.post('/api/bulk-import/medicines', formData, {
    headers: {
      'Content-Type': 'multipart/form-data'
    }
  });
  
  console.log(response.data);
  // {
  //   success: true,
  //   message: "Import completed: 95 successful, 5 failed",
  //   successCount: 95,
  //   errorCount: 5,
  //   errors: [...]
  // }
};
```

### Vue Component Example

```vue
<template>
  <div class="bulk-import">
    <h2>Bulk Import Medicines</h2>
    
    <!-- Download Template -->
    <button @click="downloadTemplate">
      📥 Download Template
    </button>
    
    <!-- Upload File -->
    <input 
      type="file" 
      accept=".xlsx,.xls" 
      @change="handleFileSelect"
      ref="fileInput"
    />
    
    <button @click="uploadFile" :disabled="!selectedFile">
      📤 Upload Medicines
    </button>
    
    <!-- Results -->
    <div v-if="result" class="result">
      <h3>{{ result.message }}</h3>
      <p>✅ Success: {{ result.successCount }}</p>
      <p>❌ Failed: {{ result.errorCount }}</p>
      
      <div v-if="result.errors && result.errors.length > 0">
        <h4>Errors:</h4>
        <ul>
          <li v-for="error in result.errors" :key="error.row">
            Row {{ error.row }}: {{ error.error }}
          </li>
        </ul>
      </div>
    </div>
  </div>
</template>

<script>
import axios from 'axios';

export default {
  data() {
    return {
      selectedFile: null,
      result: null
    };
  },
  methods: {
    async downloadTemplate() {
      try {
        const response = await axios.get('/api/bulk-import/template/medicines', {
          responseType: 'blob'
        });
        
        const url = window.URL.createObjectURL(new Blob([response.data]));
        const link = document.createElement('a');
        link.href = url;
        link.setAttribute('download', 'medicines_template.xlsx');
        document.body.appendChild(link);
        link.click();
        link.remove();
      } catch (error) {
        alert('Error downloading template: ' + error.message);
      }
    },
    
    handleFileSelect(event) {
      this.selectedFile = event.target.files[0];
    },
    
    async uploadFile() {
      if (!this.selectedFile) return;
      
      const formData = new FormData();
      formData.append('file', this.selectedFile);
      
      try {
        const response = await axios.post('/api/bulk-import/medicines', formData, {
          headers: {
            'Content-Type': 'multipart/form-data'
          }
        });
        
        this.result = response.data;
        this.selectedFile = null;
        this.$refs.fileInput.value = '';
        
        if (response.data.successCount > 0) {
          alert(`Successfully imported ${response.data.successCount} medicines!`);
        }
      } catch (error) {
        alert('Error uploading file: ' + error.message);
      }
    }
  }
};
</script>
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
    },
    {
      "row": 25,
      "error": "Generic name is required"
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

1. **Download Template First**: Always start with the template to ensure correct format
2. **Test with Small File**: Upload 5-10 items first to verify format
3. **Check Errors**: Review error messages and fix issues in Excel
4. **Unique Identifiers**: Use unique barcodes and SKUs
5. **Date Format**: Use YYYY-MM-DD format for dates (2025-12-31)
6. **Decimal Numbers**: Use dot (.) for decimals (5.50, not 5,50)
7. **No Empty Rows**: Remove empty rows from Excel file

## 🔧 Troubleshooting

### "Only Excel files are allowed"
- Ensure file extension is .xlsx or .xls
- Save file as Excel format, not CSV

### "Excel file is empty"
- Check that sheet has data rows (not just headers)
- Ensure data starts from row 2 (row 1 is headers)

### "Medicine not found" (Stock Import)
- Verify medicine exists in database
- Check barcode/SKU/name matches exactly
- Use barcode or SKU for best results

### "Duplicate barcode"
- Each barcode must be unique
- Check for duplicates in your Excel file
- Remove or change duplicate barcodes

### File size limit exceeded
- Maximum file size: 5MB
- Split large files into smaller batches
- Remove unnecessary columns/data

## 📈 Performance Tips

- **Batch Size**: Upload 100-500 items at a time for best performance
- **Network**: Use stable internet connection for large files
- **Validation**: Pre-validate data in Excel before uploading
- **Timing**: Upload during off-peak hours for large imports

## 🎯 Common Use Cases

### Initial Setup
1. Download medicine template
2. Fill in your complete medicine list
3. Upload all at once

### Monthly Stock Update
1. Download stock template
2. Add new batches for existing medicines
3. Upload to update inventory

### Supplier Delivery
1. Use stock template
2. Add all items from delivery note
3. Upload to record receipt

## 📞 Support

For issues:
1. Check error messages in response
2. Verify Excel format matches template
3. Test with template file first
4. Review server logs for detailed errors

---

**Feature Added**: Excel Bulk Import  
**Version**: 2.0.0  
**Status**: Production Ready ✅
