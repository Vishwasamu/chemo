import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:chemverse/core/constants/app_colors.dart';
import 'package:chemverse/data/models/element_model.dart';
import 'package:chemverse/features/periodic_table/controllers/periodic_table_provider.dart';

class PeriodicTableScreen extends StatefulWidget {
  const PeriodicTableScreen({
    super.key,
  }); // 🔥 Key? key වෙනුවට super.key ලෙස වෙනස් කරන ලදී

  @override
  State<PeriodicTableScreen> createState() => _PeriodicTableScreenState();
}

class _PeriodicTableScreenState extends State<PeriodicTableScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<PeriodicTableProvider>(context, listen: false).loadElements();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text(
          "Interactive Periodic Table",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: AppColors.appBarBackground,
        elevation: 0,
      ),
      body: Consumer<PeriodicTableProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.primaryCyan),
            );
          }

          if (provider.elements.isEmpty) {
            return const Center(
              child: Text(
                "මූලද්‍රව්‍ය සොයාගත නොහැකි විය.",
                style: TextStyle(color: Colors.white54),
              ),
            );
          }

          return Column(
            children: [
              // 1. Search Bar
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: TextField(
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: "මූලද්‍රව්‍යයේ නම, සංකේතය හෝ ක්‍රමාංකය සොයන්න...",
                    hintStyle: const TextStyle(color: Colors.white38),
                    prefixIcon: const Icon(
                      Icons.search,
                      color: AppColors.primaryCyan,
                    ),
                    filled: true,
                    fillColor: AppColors.cardBackground,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  onChanged: (value) => provider.searchElements(value),
                ),
              ),

              // 2. Category Tabs
              SizedBox(
                height: 45,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  children: [
                    _buildCategoryTab(provider, "All"),
                    _buildCategoryTab(provider, "Non-metal"),
                    _buildCategoryTab(provider, "Alkali Metal"),
                    _buildCategoryTab(provider, "Alkaline Earth Metal"),
                    _buildCategoryTab(provider, "Transition Metal"),
                    _buildCategoryTab(provider, "Noble Gas"),
                    _buildCategoryTab(provider, "Metalloid"),
                    _buildCategoryTab(provider, "Halogen"),
                    _buildCategoryTab(provider, "Post-transition Metal"),
                    _buildCategoryTab(provider, "Lanthanide"),
                    _buildCategoryTab(provider, "Actinide"),
                  ],
                ),
              ),
              const SizedBox(height: 15),

              // 3. Main Periodic Table Layout (Zoomable via InteractiveViewer)
              Expanded(
                child: InteractiveViewer(
                  boundaryMargin: const EdgeInsets.all(20.0),
                  minScale: 0.4,
                  maxScale: 2.0,
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: SingleChildScrollView(
                      scrollDirection: Axis.vertical,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // ප්‍රධාන ආවර්තිතා වගුව (පේළි 7 සහ තීරු 18)
                            _buildMainGrid(provider.elements),
                            const SizedBox(height: 25),
                            // පහළින්ම ඇති Lanthanides සහ Actinides පේළි 2
                            _buildFBlockSeries(provider.elements),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  // Grid Layout එක සකසන ශ්‍රිතය
  Widget _buildMainGrid(List<ElementModel> elements) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: List.generate(7, (periodIndex) {
        final currentPeriod = periodIndex + 1;

        return Row(
          children: List.generate(18, (groupIndex) {
            final currentGroup = groupIndex + 1;

            // Lanthanides සහ Actinides ප්‍රධාන වගුවෙන් මඟහැරීම (ඒවා පහළ පේළි 2ට අයත් වේ)
            if (currentPeriod == 6 && currentGroup == 3) {
              return _buildPlaceholderCard(
                "57-71",
                "La-Lu",
                Colors.teal.withValues(
                  alpha: 0.2,
                ), // 🔥 withValues සහ සඟල වරහන් {} යොදන ලදී
              );
            }
            if (currentPeriod == 7 && currentGroup == 3) {
              return _buildPlaceholderCard(
                "89-103",
                "Ac-Lr",
                Colors.pink.withValues(
                  alpha: 0.2,
                ), // 🔥 withValues සහ සඟල වරහන් {} යොදන ලදී
              );
            }

            // වත්මන් Period සහ Group එකට ගැළපෙන මූලද්‍රව්‍යය සෙවීම
            ElementModel? match;
            try {
              match = elements.firstWhere(
                (e) => e.period == currentPeriod && e.group == currentGroup,
              );
            } catch (_) {
              match = null;
            }

            // හිස් අවකාශයන් සඳහා හිස් Box එකක් ලබාදීම
            if (match == null) {
              return const SizedBox(width: 54, height: 64);
            }

            return _buildGridElementCard(match);
          }),
        );
      }),
    );
  }

  // Lanthanides (58-71) සහ Actinides (90-103) වෙනම පේළි 2ක් ලෙස පෙන්වීම
  Widget _buildFBlockSeries(List<ElementModel> elements) {
    final lanthanides =
        elements
            .where((e) => e.atomicNumber >= 58 && e.atomicNumber <= 71)
            .toList()
          ..sort((a, b) => a.atomicNumber.compareTo(b.atomicNumber));

    final actinides =
        elements
            .where((e) => e.atomicNumber >= 90 && e.atomicNumber <= 103)
            .toList()
          ..sort((a, b) => a.atomicNumber.compareTo(b.atomicNumber));

    return Padding(
      padding: const EdgeInsets.only(
        left: 108.0,
      ), // ප්‍රධාන වගුවේ Group 4 එකට කෙලින්ම පහළින් සිටීමට
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: lanthanides.map((e) => _buildGridElementCard(e)).toList(),
          ),
          const SizedBox(height: 4),
          Row(
            children: actinides.map((e) => _buildGridElementCard(e)).toList(),
          ),
        ],
      ),
    );
  }

  // නිවැරදි වර්ණ සහිත කුඩා මූලද්‍රව්‍ය කාඩ්පත
  Widget _buildGridElementCard(ElementModel element) {
    final color = AppColors.fromHex(element.hexColor);
    return GestureDetector(
      onTap: () => _showElementDetailDialog(element),
      child: Container(
        width: 50,
        height: 60,
        margin: const EdgeInsets.all(2),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(
            color: color.withValues(alpha: 0.6),
            width: 1.5,
          ), // 🔥 withValues යොදන ලදී
        ),
        child: Padding(
          padding: const EdgeInsets.all(4.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                element.atomicNumber.toString(),
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 8,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Center(
                child: Text(
                  element.symbol,
                  style: TextStyle(
                    color: color,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Center(
                child: Text(
                  element.name,
                  style: const TextStyle(
                    color: Colors.white60,
                    fontSize: 7,
                    fontWeight: FontWeight.w500,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Lanthanides/Actinides ප්‍රධාන වගුවේ තිබූ ස්ථානය නිරූපණය කරන සලකුණ
  Widget _buildPlaceholderCard(String text, String symbol, Color color) {
    return Container(
      width: 50,
      height: 60,
      margin: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: Colors.white24, width: 1),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            text,
            style: const TextStyle(color: Colors.white38, fontSize: 8),
          ),
          Text(
            symbol,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryTab(
    PeriodicTableProvider provider,
    String categoryName,
  ) {
    final isSelected = provider.selectedCategory == categoryName;
    return GestureDetector(
      onTap: () => provider.filterByCategory(categoryName),
      child: Container(
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primaryCyan : AppColors.cardBackground,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white12),
        ),
        child: Center(
          child: Text(
            categoryName,
            style: TextStyle(
              color: isSelected ? Colors.black : Colors.white,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              fontSize: 13,
            ),
          ),
        ),
      ),
    );
  }

  void _showElementDetailDialog(ElementModel element) {
    final color = AppColors.fromHex(element.hexColor);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.cardBackground,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "${element.name} (${element.symbol})",
              style: TextStyle(color: color, fontWeight: FontWeight.bold),
            ),
            Text(
              "#${element.atomicNumber}",
              style: const TextStyle(color: Colors.white38),
            ),
          ],
        ),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildDetailRow("Category:", element.category),
              _buildDetailRow("Atomic Mass:", "${element.atomicMass} u"),
              _buildDetailRow("Electron Config:", element.electronConfig),
              _buildDetailRow("Period:", element.period.toString()),
              _buildDetailRow("Group:", element.group.toString()),
              _buildDetailRow(
                "Melting Point:",
                element.meltingPoint != null
                    ? "${element.meltingPoint} K"
                    : "N/A",
              ),
              _buildDetailRow(
                "Boiling Point:",
                element.boilingPoint != null
                    ? "${element.boilingPoint} K"
                    : "N/A",
              ),
              const Divider(color: Colors.white12, height: 20),
              const Text(
                "Summary:",
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                element.summary,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            child: const Text(
              "Close",
              style: TextStyle(color: AppColors.primaryCyan),
            ),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 13,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
