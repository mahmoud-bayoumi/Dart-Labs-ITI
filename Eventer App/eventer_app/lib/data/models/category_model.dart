import 'package:flutter/material.dart';

/// Plain data model for an event category.
class CategoryModel {
  const CategoryModel({
    required this.id,
    required this.name,
    required this.iconData,
    required this.color,
    this.isSelected = false,
  });

  final String id;
  final String name;
  final IconData iconData;
  final Color color;
  final bool isSelected;

  CategoryModel copyWith({bool? isSelected}) => CategoryModel(
        id: id,
        name: name,
        iconData: iconData,
        color: color,
        isSelected: isSelected ?? this.isSelected,
      );
}
