import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:qrpay/userProviders/pinProvider.dart';

class PinInputFieldWidget extends StatelessWidget {
  final Function(String) onChanged;
  final String? value;

  const PinInputFieldWidget({
    super.key,
    required this.onChanged,
    this.value,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onChanged: onChanged,
      keyboardType: TextInputType.number,
      obscureText: true,
      maxLength: 4,
      inputFormatters: [
        FilteringTextInputFormatter.digitsOnly,
        LengthLimitingTextInputFormatter(4),
      ],
      decoration: InputDecoration(
        hintText: 'Enter 4-digit PIN',
        counterText: '',
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Theme.of(context).primaryColor),
        ),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'PIN is required';
        }
        if (value.length != 4) {
          return 'PIN must be 4 digits';
        }
        return null;
      },
    );
  }
}

// screens/change_pin_screen.dart

class ResetPinPage extends StatelessWidget {
  ResetPinPage({super.key});

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => PinProvider(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Change PIN'),
          elevation: 0,
        ),
        body: _buildBody(context),
      ),
    );
  }

  Widget _buildBody(BuildContext context) {
    return Consumer<PinProvider>(
      builder: (context, pinProvider, child) {
        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 20),
                _buildInputSection(context, pinProvider),
                const SizedBox(height: 40),
                _buildSubmitButton(context, pinProvider),
                if (pinProvider.errorMessage != null) ...[
                  const SizedBox(height: 16),
                  _buildErrorMessage(pinProvider.errorMessage!),
                ],
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildInputSection(BuildContext context, PinProvider pinProvider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildInputField(
          context,
          'Old PIN',
          (value) => pinProvider.setOldPin(value),
        ),
        const SizedBox(height: 20),
        _buildInputField(
          context,
          'New PIN',
          (value) => pinProvider.setNewPin(value),
        ),
        const SizedBox(height: 20),
        _buildInputField(
          context,
          'Confirm PIN',
          (value) => pinProvider.setConfirmPin(value),
        ),
      ],
    );
  }

  Widget _buildInputField(
    BuildContext context,
    String label,
    Function(String) onChanged,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        PinInputFieldWidget(onChanged: onChanged),
      ],
    );
  }

  Widget _buildSubmitButton(BuildContext context, PinProvider pinProvider) {
    return SizedBox(
      height: 50,
      child: ElevatedButton(
        onPressed: pinProvider.isLoading
            ? null
            : () => _handleSubmit(context, pinProvider),
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        child: pinProvider.isLoading
            ? const SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              )
            : const Text(
                'Change PIN',
                style: TextStyle(fontSize: 16),
              ),
      ),
    );
  }

  Widget _buildErrorMessage(String message) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.red.shade50,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.red.shade200),
      ),
      child: Row(
        children: [
          Icon(Icons.error_outline, color: Colors.red.shade600),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              message,
              style: TextStyle(color: Colors.red.shade600),
            ),
          ),
        ],
      ),
    );
  }

  void _handleSubmit(BuildContext context, PinProvider pinProvider) async {
    if (_formKey.currentState!.validate()) {
      final success = await pinProvider.changePinProcess();
      
      if (success && context.mounted) {
        _showSuccessDialog(context);
      }
    }
  }

  void _showSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: Colors.green.shade100,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.check,
                  color: Colors.green.shade600,
                  size: 30,
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Success!',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'PIN successfully updated!',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).pop(); // Close dialog
                    Navigator.of(context).pop(); // Go back to previous screen
                  },
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text('Continue'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
