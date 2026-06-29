import 'package:flutter/material.dart';
import 'package:eventer_app/core/constants/app_colors.dart';
import 'package:eventer_app/core/constants/app_text_styles.dart';
import 'package:eventer_app/core/locale/app_localizations_x.dart';

import 'views/filter_action_bar.dart';
import 'views/filter_category_row.dart';
import 'views/filter_date_section.dart';
import 'views/filter_location_row.dart';
import 'views/filter_models.dart';
import 'views/filter_price_section.dart';

export 'views/filter_models.dart' show FilterResult, FilterCategoryOption;

/// Filter bottom sheet — Figma node 704:8095 "Filter".
///
/// Shown as a [DraggableScrollableSheet] modal.
///
/// Structure (each section is its own sub-view in `views/`):
///   • [FilterCategoryRow]  — horizontal scrollable category circles
///   • [FilterDateSection]  — Today/Tomorrow/This week chips + calendar row
///   • [FilterLocationRow]  — tappable location tile
///   • [FilterPriceSection] — histogram + range slider
///   • [FilterActionBar]    — RESET + APPLY buttons
///
/// Call [FilterScreen.show] to present it and await a [FilterResult].
///
/// ```dart
/// final result = await FilterScreen.show(context);
/// if (result != null) { /* apply filters */ }
/// ```
class FilterScreen extends StatefulWidget {
  const FilterScreen({super.key});

  @override
  State<FilterScreen> createState() => _FilterScreenState();

  /// Convenience helper — presents the sheet and returns [FilterResult] on apply.
  static Future<FilterResult?> show(BuildContext context) {
    return showModalBottomSheet<FilterResult>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const FilterScreen(),
    );
  }
}

class _FilterScreenState extends State<FilterScreen> {
  // ── Filter state ───────────────────────────────────────────────────────────
  final Set<String> _selectedCategories = {'Sports'};
  String _selectedDate = 'Tomorrow';
  RangeValues _priceRange = const RangeValues(20, 120);
  String _location = 'New York, USA';

  // dateOptions is computed in build() so it reacts to locale changes.

  // ── Handlers ───────────────────────────────────────────────────────────────

  void _toggleCategory(String label) {
    setState(() {
      if (_selectedCategories.contains(label)) {
        _selectedCategories.remove(label);
      } else {
        _selectedCategories.add(label);
      }
    });
  }

  void _reset() {
    setState(() {
      _selectedCategories
        ..clear()
        ..add('Sports');
      _selectedDate = 'Tomorrow';
      _priceRange = const RangeValues(20, 120);
      _location = 'New York, USA';
    });
  }

  void _apply() {
    Navigator.pop(
      context,
      FilterResult(
        categories: _selectedCategories.toList(),
        date: _selectedDate,
        location: _location,
        minPrice: _priceRange.start,
        maxPrice: _priceRange.end,
      ),
    );
  }

  // ── Build ──────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final dateOptions = [
      context.l10n.today,
      context.l10n.tomorrow,
      context.l10n.thisWeek,
    ];
    return DraggableScrollableSheet(
      initialChildSize: 0.88,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      builder: (_, scrollController) => _SheetContent(
        scrollController: scrollController,
        selectedCategories: _selectedCategories,
        selectedDate: _selectedDate,
        priceRange: _priceRange,
        location: _location,
        dateOptions: dateOptions,
        onCategoryToggle: _toggleCategory,
        onDateSelect: (d) => setState(() => _selectedDate = d),
        onPriceChanged: (v) => setState(() => _priceRange = v),
        onReset: _reset,
        onApply: _apply,
      ),
    );
  }
}

// ── Sheet layout ──────────────────────────────────────────────────────────────

/// Stateless inner widget so the DraggableScrollableSheet builder rebuilds
/// cheaply without re-creating any state.
class _SheetContent extends StatelessWidget {
  const _SheetContent({
    required this.scrollController,
    required this.selectedCategories,
    required this.selectedDate,
    required this.priceRange,
    required this.location,
    required this.dateOptions,
    required this.onCategoryToggle,
    required this.onDateSelect,
    required this.onPriceChanged,
    required this.onReset,
    required this.onApply,
  });

  final ScrollController scrollController;
  final Set<String> selectedCategories;
  final String selectedDate;
  final RangeValues priceRange;
  final String location;
  final List<String> dateOptions;
  final ValueChanged<String> onCategoryToggle;
  final ValueChanged<String> onDateSelect;
  final ValueChanged<RangeValues> onPriceChanged;
  final VoidCallback onReset;
  final VoidCallback onApply;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: Column(
        children: [
          // ── Drag handle ──────────────────────────────────────────────
          const SizedBox(height: 12),
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.borderLight,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 8),

          // ── Scrollable body ──────────────────────────────────────────
          Expanded(
            child: SingleChildScrollView(
              controller: scrollController,
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title
                  Text(context.l10n.filterTitle, style: AppTextStyles.h1),
                  const SizedBox(height: 24),

                  // 1. Category circles
                  FilterCategoryRow(
                    categories: kFilterCategories,
                    selected: selectedCategories,
                    onToggle: onCategoryToggle,
                  ),
                  const SizedBox(height: 28),

                  // 2. Time & Date
                  FilterDateSection(
                    options: dateOptions,
                    selected: selectedDate,
                    onSelect: onDateSelect,
                  ),
                  const SizedBox(height: 28),

                  // 3. Location
                  FilterLocationRow(location: location),
                  const SizedBox(height: 28),

                  // 4. Price range
                  FilterPriceSection(
                    range: priceRange,
                    onChanged: onPriceChanged,
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),

          // ── RESET / APPLY bar (fixed at bottom) ──────────────────────
          FilterActionBar(onReset: onReset, onApply: onApply),
        ],
      ),
    );
  }
}
