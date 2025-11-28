# Branch Hierarchy System Guide

## Overview
The pharmacy management system now supports a hierarchical branch structure where a main branch has full control and access to all sub-branch data.

## Setup

### 1. Apply Database Changes
```bash
node scripts/add-branch-hierarchy.js
```

This creates:
- Branch hierarchy tables (parent-child relationships)
- Branch permissions system
- Activity logging for monitoring

## Features

### Main Branch Capabilities

**Full Data Access:**
- View consolidated sales reports from all sub-branches
- Monitor inventory across all branches
- Access user lists from all branches
- View activity logs from all branches

**Control & Management:**
- Create and manage sub-branches
- Set permissions for each sub-branch
- View branch performance comparisons
- Generate consolidated reports

**API Endpoints:**
- `GET /branches/hierarchy/all` - Get all branches with hierarchy
- `GET /branches/:id/sub-branches` - Get sub-branches with permissions
- `GET /branches/:id/consolidated-report` - Combined reports from all branches
- `GET /branches/:id/activity` - Activity logs
- `PUT /branches/:id/permissions` - Update sub-branch permissions

### Sub-Branch Capabilities

**User Management:**
- Create users for their own branch
- Manage (activate/deactivate) their branch users
- Reset passwords for their branch users
- Cannot create Admin users
- Cannot manage users from other branches

**Data Access:**
- View only their own branch data
- Manage their own inventory
- Process sales for their branch
- Generate reports for their branch

## Branch Structure

```
Main Branch (branch_id: 1, is_main: true)
├── Sub Branch 1 (parent_branch_id: 1)
│   ├── User 1
│   ├── User 2
│   └── User 3
├── Sub Branch 2 (parent_branch_id: 1)
│   ├── User 4
│   └── User 5
└── Sub Branch 3 (parent_branch_id: 1)
    └── User 6
```

## Permissions System

Main branch can control what sub-branches can do:

```javascript
{
  can_view_sales: true,      // View sales data
  can_view_inventory: true,  // View inventory
  can_manage_users: false,   // Create/manage users
  can_manage_stock: false,   // Add/modify stock
  can_view_reports: true     // Generate reports
}
```

## Dashboard Features

### For Main Branch Users:
1. **Branch Performance Overview Table**
   - Shows all sub-branches
   - Displays transactions, sales, tax, discount per branch
   - Highlights main branch

2. **Consolidated Stats Cards**
   - Total sales from all branches
   - Combined transactions
   - Aggregated tax and discounts

3. **Branch Comparison**
   - Side-by-side performance metrics
   - Identify top-performing branches

### For Sub-Branch Users:
- Standard dashboard showing only their branch data
- Cannot see other branch information
- Full control over their branch operations

## User Management

### Main Branch (Admin):
- Can create users for any branch
- Can view all users across all branches
- Can manage any user
- Full system access

### Sub-Branch Manager:
- Can create users only for their branch
- Users automatically assigned to their branch
- Cannot create Admin users
- Can only manage their branch users

## Security Features

1. **Branch Isolation**
   - Sub-branches cannot access other branch data
   - API endpoints verify branch ownership
   - Database queries filtered by branch_id

2. **Role-Based Access**
   - Admin: Full access to all branches
   - Branch Manager: Access to their branch only
   - Staff: Limited to their assigned tasks

3. **Activity Logging**
   - All actions logged with user, branch, timestamp
   - IP address tracking
   - Audit trail for compliance

## Usage Examples

### Creating a Sub-Branch
```javascript
POST /branches
{
  "branchName": "Downtown Branch",
  "location": "123 Main St",
  "phone": "555-0123",
  "managerName": "John Doe",
  "password": "secure123",
  "parentBranchId": 1  // Main branch ID
}
```

### Getting Consolidated Report
```javascript
GET /branches/1/consolidated-report?startDate=2024-01-01&endDate=2024-12-31
```

Response:
```json
{
  "sales": [
    {
      "branch_id": 1,
      "branch_name": "Main Branch",
      "total_transactions": 150,
      "total_sales": 45000.00,
      "total_tax": 6750.00,
      "total_discount": 2250.00
    },
    {
      "branch_id": 2,
      "branch_name": "Downtown Branch",
      "total_transactions": 89,
      "total_sales": 28000.00,
      "total_tax": 4200.00,
      "total_discount": 1400.00
    }
  ]
}
```

### Creating User in Sub-Branch
```javascript
POST /users
{
  "username": "cashier1",
  "password": "pass123",
  "fullName": "Jane Smith",
  "roleId": 3,  // Cashier role
  "branchId": 2  // Ignored if user is not Admin, uses their branch
}
```

## Best Practices

1. **Main Branch Setup**
   - Always set up main branch first
   - Assign at least one Admin user to main branch
   - Configure branch permissions before activating sub-branches

2. **Sub-Branch Creation**
   - Create branch first
   - Assign manager
   - Set appropriate permissions
   - Create initial users

3. **Data Management**
   - Main branch monitors all data
   - Sub-branches manage day-to-day operations
   - Regular consolidated reports for oversight

4. **Security**
   - Use strong passwords for branch accounts
   - Regularly review activity logs
   - Update permissions as needed
   - Deactivate unused accounts

## Troubleshooting

**Issue:** Sub-branch cannot create users
- **Solution:** Check if user has appropriate role and branch assignment

**Issue:** Main branch not seeing sub-branch data
- **Solution:** Verify `is_main` flag is set to true for main branch

**Issue:** Consolidated report shows no data
- **Solution:** Ensure sub-branches have `parent_branch_id` set correctly

## Summary

The branch hierarchy system provides:
- ✅ Full main branch control over sub-branches
- ✅ Consolidated reporting and monitoring
- ✅ Branch-level user management
- ✅ Granular permissions system
- ✅ Activity logging and audit trails
- ✅ Secure data isolation between branches
- ✅ Scalable multi-location pharmacy management
