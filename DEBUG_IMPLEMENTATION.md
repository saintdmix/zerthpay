# Debug Logging Implementation for PayZerth

## Overview
This implementation provides comprehensive logging for both **BillPay Data Purchase** and **Crypto Transfer** operations to help trace and debug issues.

## Files Created/Modified

### 1. Logging Utilities
- **`lib/utils/billpay_logger.dart`** - Comprehensive logging for data purchase operations
- **`lib/utils/crypto_logger.dart`** - Comprehensive logging for crypto transfer operations

### 2. Enhanced Providers
- **`lib/userProviders/dataProvider.dart`** - Enhanced with detailed logging
- **`lib/views/categories/cryptoCustody/provider/cryptoProv.dart`** - Enhanced with detailed logging

### 3. Enhanced UI Screens
- **`lib/views/categories/bill_pay/dataScreen.dart`** - Added user interaction logging
- **`lib/views/categories/cryptoCustody/crypto_currency/views/send/Sendcryptoscreen.dart`** - Added user interaction logging

### 4. Debug Screens
- **`lib/views/debug_logs_screen.dart`** - Main debug screen with tabs for both log types
- **`lib/views/crypto_debug_screen.dart`** - Standalone crypto debug screen
- **`lib/widgets/debug_fab.dart`** - Debug floating action button (debug mode only)

## Features Implemented

### BillPay Data Purchase Logging
- **Network Loading**: Logs when networks are being fetched
- **Network Selection**: Logs when user selects a network
- **Bundle Loading**: Logs when bundles are being fetched for selected network
- **Bundle Selection**: Logs when user selects a data bundle
- **Purchase Attempt**: Logs all purchase attempts with full context
- **API Requests/Responses**: Logs all HTTP requests and responses
- **Validation Errors**: Logs form validation failures
- **Success/Failure**: Logs transaction outcomes

### Crypto Transfer Logging
- **Account Initialization**: Logs custody account creation, balance fetching, currency loading
- **Transfer Validation**: Logs input validation, balance checks
- **Transfer Attempts**: Logs all transfer attempts with full context
- **API Requests/Responses**: Logs all HTTP requests and responses
- **Balance Checks**: Logs balance verification before transfers
- **Success/Failure**: Logs transaction outcomes

### Debug Interface Features
- **Tabbed Interface**: Separate tabs for BillPay and Crypto logs
- **Real-time Refresh**: Refresh logs without restarting app
- **Configurable Lines**: View last 50, 100, 200, or 500 log entries
- **Copy to Clipboard**: Copy logs for sharing or analysis
- **Clear Logs**: Clear current log display
- **Test Logging**: Generate test log entries
- **File Paths**: View actual log file locations on device

## How to Use

### 1. Access Debug Screen
```dart
// Option 1: Use the debug FAB (only visible in debug mode)
// The red bug icon will appear in bottom-right corner

// Option 2: Navigate programmatically
Get.to(() => const DebugLogsScreen());

// Option 3: Add to your drawer or menu
ListTile(
  leading: Icon(Icons.bug_report),
  title: Text('Debug Logs'),
  onTap: () => Get.to(() => const DebugLogsScreen()),
)
```

### 2. Add Debug FAB to Any Screen
```dart
// Wrap your screen with debug FAB
class MyScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: YourContent(),
    ).withDebugFAB(); // This adds the debug button
  }
}
```

### 3. View Logs
1. Open the debug screen
2. Select the appropriate tab (BillPay Data or Crypto Transfer)
3. Use refresh button to get latest logs
4. Use filter dropdown to change number of lines shown
5. Copy logs to clipboard for analysis

## Log File Locations
Logs are automatically saved to device storage:
- **Android**: `/storage/emulated/0/Android/data/com.yourapp/files/Documents/logs/`
- **iOS**: App Documents directory under `logs/`

Files are named by date:
- `billpay_2024-01-15.log`
- `crypto_2024-01-15.log`

## Troubleshooting Common Issues

### Data Purchase Issues
1. Check BillPay tab in debug screen
2. Look for:
   - Network loading failures
   - Bundle loading failures
   - API response errors
   - Validation failures
   - Balance issues

### Crypto Transfer Issues
1. Check Crypto Transfer tab in debug screen
2. Look for:
   - Account initialization failures
   - Balance check failures
   - API authentication issues
   - Transfer validation errors
   - Network connectivity issues

## Log Levels
- **INFO**: Normal operations, successful actions
- **WARNING**: Validation errors, non-critical issues
- **ERROR**: API failures, exceptions, critical errors
- **DEBUG**: Detailed debugging information

## Example Log Entry
```
[2024-01-15 14:30:25.123] INFO: Crypto Transfer Step: Starting transfer process - Data: {
  "step": "Starting transfer process",
  "step_data": {
    "currency": "BTC",
    "amount": "0.001",
    "recipient_id": "user123",
    "has_token": true
  },
  "timestamp": "2024-01-15T14:30:25.123Z"
}
```

## Performance Considerations
- Logs are written asynchronously to avoid blocking UI
- Log files are rotated daily to prevent excessive storage usage
- Debug FAB only appears in debug builds
- Logging can be disabled in production by modifying the logger classes

## Security Notes
- Sensitive data (tokens, passwords) are logged as presence indicators only
- Full token values are never logged
- Personal information is masked in logs
- Log files are stored in app-private directories

## Next Steps
1. Test both data purchase and crypto transfer flows
2. Monitor logs during error scenarios
3. Use logs to identify root causes of issues
4. Share relevant log sections with development team for analysis