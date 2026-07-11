import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import '../view_models/scanner_view_model.dart';

class ScannerView extends StatelessWidget {
  const ScannerView({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ScannerViewModel(),
      child: Consumer<ScannerViewModel>(
        builder: (context, viewModel, _) {
          return Scaffold(
            backgroundColor: Colors.black,
            appBar: AppBar(
              title: const Text('AI CALORIE SCANNER', style: TextStyle(fontSize: 16, letterSpacing: 2)),
            ),
            body: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _buildImageArea(viewModel),
                  const SizedBox(height: 20),
                  _buildActionButtons(viewModel),
                  const SizedBox(height: 20),
                  _buildScanButton(viewModel),
                  if (viewModel.errorMessage != null) _buildError(viewModel.errorMessage!),
                  if (viewModel.foodItems.isNotEmpty) _buildResults(viewModel),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildImageArea(ScannerViewModel viewModel) {
    return Container(
      height: 240,
      decoration: BoxDecoration(
        color: const Color(0xFF121212),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white10),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: viewModel.selectedImage != null
            ? Image.file(viewModel.selectedImage!, fit: BoxFit.cover)
            : const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.camera_alt_outlined, size: 48, color: Colors.white24),
                    SizedBox(height: 12),
                    Text('UPLOAD FOOD PHOTO', style: TextStyle(color: Colors.white24, fontSize: 12, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
      ),
    );
  }

  Widget _buildActionButtons(ScannerViewModel viewModel) {
    return Row(
      children: [
        Expanded(child: _buildSourceBtn(Icons.camera_alt, 'CAMERA', () => _pickImage(viewModel, ImageSource.camera))),
        const SizedBox(width: 16),
        Expanded(child: _buildSourceBtn(Icons.photo_library, 'GALLERY', () => _pickImage(viewModel, ImageSource.gallery))),
      ],
    );
  }

  Widget _buildSourceBtn(IconData icon, String label, VoidCallback onTap) {
    return ElevatedButton.icon(
      onPressed: onTap,
      icon: Icon(icon, size: 18),
      label: Text(label),
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF1A1A1A),
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  Future<void> _pickImage(ScannerViewModel viewModel, ImageSource source) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: source);
    if (pickedFile != null) {
      viewModel.setImage(File(pickedFile.path));
    }
  }

  Widget _buildScanButton(ScannerViewModel viewModel) {
    return SizedBox(
      height: 56,
      child: ElevatedButton(
        onPressed: viewModel.selectedImage != null && !viewModel.isLoading ? viewModel.analyzeFood : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.red,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        child: viewModel.isLoading
            ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
            : const Text('ANALYZE WITH AI', style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.5)),
      ),
    );
  }

  Widget _buildError(String message) {
    return Container(
      margin: const EdgeInsets.only(top: 20),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.red.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.red.withValues(alpha: 0.3))),
      child: Text(message, style: const TextStyle(color: Colors.red, fontSize: 12)),
    );
  }

  Widget _buildResults(ScannerViewModel viewModel) {
    return Container(
      margin: const EdgeInsets.only(top: 20),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(color: const Color(0xFF121212), borderRadius: BorderRadius.circular(24)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('NUTRITIONAL BREAKDOWN', style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold, letterSpacing: 1)),
          const Divider(height: 30, color: Colors.white10),
          ...viewModel.foodItems.asMap().entries.map((entry) {
            int idx = entry.key;
            var item = entry.value;
            return Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Row(
                children: [
                  Expanded(child: Text(item['name'], style: const TextStyle(color: Colors.white70, fontSize: 13))),
                  Row(
                    children: [
                      _buildMiniBtn(Icons.remove, () => viewModel.editCalorie(idx, -10)),
                      const SizedBox(width: 12),
                      Text('${item['calories']} kcal', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
                      const SizedBox(width: 12),
                      _buildMiniBtn(Icons.add, () => viewModel.editCalorie(idx, 10)),
                    ],
                  )
                ],
              ),
            );
          }),
          const Divider(height: 30, color: Colors.white10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('TOTAL CALORIES', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
              Text('${viewModel.totalCalories} kcal', style: TextStyle(color: Colors.red, fontSize: 20, fontWeight: FontWeight.bold)),
            ],
          ),
          if (viewModel.aiReview.isNotEmpty) ...[
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.red.withValues(alpha: 0.05), borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.red.withValues(alpha: 0.2))),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('AI NUTRITIONIST NOTE', style: TextStyle(color: Colors.red, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1)),
                  const SizedBox(height: 8),
                  Text(viewModel.aiReview, style: const TextStyle(color: Colors.white70, fontSize: 12, height: 1.5)),
                ],
              ),
            ),
          ],
          const SizedBox(height: 24),
          const Text('QUICK ADD SIDES', style: TextStyle(color: Colors.white38, fontSize: 10, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildSideBtn(viewModel, '1 Cup Rice', 220),
              _buildSideBtn(viewModel, '1 Roti', 180),
              _buildSideBtn(viewModel, '1 Naan', 260),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildMiniBtn(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(4)),
        child: Icon(icon, color: Colors.white, size: 14),
      ),
    );
  }

  Widget _buildSideBtn(ScannerViewModel viewModel, String label, int cal) {
    return GestureDetector(
      onTap: () => viewModel.addSideDish(label, cal),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.05), borderRadius: BorderRadius.circular(8)),
        child: Text(label, style: const TextStyle(color: Colors.white70, fontSize: 10, fontWeight: FontWeight.bold)),
      ),
    );
  }
}
