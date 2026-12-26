import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:shelf_guard_app/core/app_colors.dart';
import '../../controllers/scan_controller.dart';
import '../widgets/custom_action_button.dart';
import '../widgets/metric_card.dart';
import '../widgets/result_status_card.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<ScanController>();

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: AppBar(
        title: const Text('ShelfGuard AI', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: AppColors.primaryGreen,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Sustainability Impact Header
            Row(
              children: [
                MetricCard(
                  title: 'Produce Saved',
                  value: '${controller.itemsSavedCount} Items',
                  icon: Icons.eco_outlined,
                ),
                const SizedBox(width: 12),
                MetricCard(
                  title: 'CO₂ Footprint Reduced',
                  value: '${controller.totalCo2Saved.toStringAsFixed(2)} kg',
                  icon: Icons.cloud_done_outlined,
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Q10 Storage Temperature Toggle
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.cardWhite,
                borderRadius: BorderRadius.circular(12),
              ),
              child: SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Cold Chain Storage (4°C Fridge)', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                subtitle: Text(
                  controller.isColdStorage ? 'Active: Q10 slows spoilage rate' : 'Off: Ambient room temp (25°C)',
                  style: const TextStyle(fontSize: 12, color: AppColors.textMuted),
                ),
                activeColor: AppColors.primaryGreen,
                value: controller.isColdStorage,
                onChanged: controller.toggleStorageMode,
              ),
            ),
            const SizedBox(height: 16),

            // Image Preview Box
            Container(
              height: 240,
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppColors.cardWhite,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: controller.selectedImage != null
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.file(controller.selectedImage!, fit: BoxFit.cover),
                    )
                  : const Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.document_scanner_outlined, size: 54, color: AppColors.textMuted),
                        SizedBox(height: 8),
                        Text('Capture or upload produce to inspect freshness', style: TextStyle(color: AppColors.textMuted)),
                      ],
                    ),
            ),
            const SizedBox(height: 16),

            // Scan Buttons
            Row(
              children: [
                CustomActionButton(
                  label: 'Camera Scan',
                  icon: Icons.camera_alt_outlined,
                  onPressed: () => controller.pickAndAnalyzeImage(ImageSource.camera),
                ),
                const SizedBox(width: 12),
                CustomActionButton(
                  label: 'Gallery',
                  icon: Icons.photo_library_outlined,
                  isOutlined: true,
                  onPressed: () => controller.pickAndAnalyzeImage(ImageSource.gallery),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // AI & Food Science Output
            if (controller.isLoading)
              const Center(child: CircularProgressIndicator(color: AppColors.primaryGreen))
            else if (controller.currentResult != null)
              ResultStatusCard(
                result: controller.currentResult!,
                isColdStorage: controller.isColdStorage,
              ),
          ],
        ),
      ),
    );
  }
}
