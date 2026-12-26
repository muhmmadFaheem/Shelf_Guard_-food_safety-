import 'package:flutter/material.dart';
import 'package:shelf_guard_app/core/app_colors.dart';

class CustomActionButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onPressed;
  final bool isOutlined;

  const CustomActionButton({
    super.key,
    required this.label,
    required this.icon,
    required this.onPressed,
    this.isOutlined = false,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: Icon(icon, size: 20),
        label: Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
        style: ElevatedButton.styleFrom(
          backgroundColor: isOutlined ? AppColors.cardWhite : AppColors.primaryGreen,
          foregroundColor: isOutlined ? AppColors.primaryGreen : Colors.white,
          side: isOutlined ? const BorderSide(color: AppColors.primaryGreen) : BorderSide.none,
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          elevation: isOutlined ? 0 : 2,
        ),
      ),
    );
  }
}
