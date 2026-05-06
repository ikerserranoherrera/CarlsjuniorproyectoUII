import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class ActionButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final bool isPrimary;
  final bool isLoading;

  const ActionButton({
    Key? key,
    required this.text,
    required this.onPressed,
    this.isPrimary = true,
    this.isLoading = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: isPrimary ? AppTheme.secondaryColor : Colors.grey.shade800,
          foregroundColor: isPrimary ? AppTheme.primaryColor : AppTheme.textColor,
        ),
        child: isLoading
            ? const CircularProgressIndicator(color: AppTheme.primaryColor)
            : Text(text),
      ),
    );
  }
}
