import 'package:flutter/material.dart';
import 'package:chemverse/core/constants/app_colors.dart';
import 'package:chemverse/data/models/element_model.dart';

class ElementDetailScreen extends StatelessWidget {
  const ElementDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Navigation Arguments හරහා එවන Element Model එක ලබා ගැනීම
    final element = ModalRoute.of(context)!.settings.arguments as ElementModel;
    final color = AppColors.fromHex(element.hexColor);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          element.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: AppColors.appBarBackground,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ප්‍රධාන විශාල ආකර්ෂණීය මූලද්‍රව්‍ය ලාංඡනය (Hero Look Banner)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: AppColors.cardBackground,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                  color: color.withValues(alpha: 0.3),
                  width: 1.5,
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        element.symbol,
                        style: TextStyle(
                          color: color,
                          fontSize: 56,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "Atomic Number: #${element.atomicNumber}",
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: color.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          element.category,
                          style: TextStyle(
                            color: color,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // ගුණාංග ලැයිස්තුව (Properties Card)
            const Text(
              "Chemical Properties",
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.cardBackground,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.white10),
              ),
              child: Column(
                children: [
                  _buildDetailRow("Atomic Mass:", "${element.atomicMass} u"),
                  const Divider(color: Colors.white10, height: 16),
                  _buildDetailRow(
                    "Electron Configuration:",
                    element.electronConfig,
                  ),
                  const Divider(color: Colors.white10, height: 16),
                  _buildDetailRow("Period:", element.period.toString()),
                  const Divider(color: Colors.white10, height: 16),
                  _buildDetailRow("Group:", element.group.toString()),
                  const Divider(color: Colors.white10, height: 16),
                  _buildDetailRow(
                    "Melting Point:",
                    element.meltingPoint != null
                        ? "${element.meltingPoint} K"
                        : "N/A",
                  ),
                  const Divider(color: Colors.white10, height: 16),
                  _buildDetailRow(
                    "Boiling Point:",
                    element.boilingPoint != null
                        ? "${element.boilingPoint} K"
                        : "N/A",
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // විස්තරය (Summary Card)
            const Text(
              "Summary & Overview",
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.cardBackground,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.white10),
              ),
              child: Text(
                element.summary,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  height: 1.5,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(color: AppColors.textSecondary, fontSize: 14),
        ),
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.right,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}
