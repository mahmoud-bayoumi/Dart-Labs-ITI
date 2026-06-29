import 'package:flutter/material.dart';

/// Shared data model for a filter category option.
class FilterCategoryOption {
  const FilterCategoryOption({
    required this.label,
    required this.icon,
    required this.color,
  });

  final String label;
  final IconData icon;
  final Color color;
}

/// The default category list — matches Figma filter screen exactly.
const kFilterCategories = [
  FilterCategoryOption(
    label: 'Sports',
    icon: Icons.sports_basketball_rounded,
    color: Color(0xFFFF4C60),
  ),
  FilterCategoryOption(
    label: 'Music',
    icon: Icons.music_note_rounded,
    color: Color(0xFF5669FF),
  ),
  FilterCategoryOption(
    label: 'Art',
    icon: Icons.palette_rounded,
    color: Color(0xFF9747FF),
  ),
  FilterCategoryOption(
    label: 'Food',
    icon: Icons.restaurant_menu_rounded,
    color: Color(0xFF1DC56B),
  ),
  FilterCategoryOption(
    label: 'Tech',
    icon: Icons.computer_rounded,
    color: Color(0xFF29B6F6),
  ),
  FilterCategoryOption(
    label: 'Movie',
    icon: Icons.movie_outlined,
    color: Color(0xFFFF8C42),
  ),
];

/// Result returned when the user taps APPLY.
class FilterResult {
  const FilterResult({
    required this.categories,
    required this.date,
    required this.location,
    required this.minPrice,
    required this.maxPrice,
  });

  final List<String> categories;
  final String date;
  final String location;
  final double minPrice;
  final double maxPrice;

  @override
  String toString() =>
      'FilterResult(categories: $categories, date: $date, '
      'location: $location, price: \$$minPrice–\$$maxPrice)';
}
