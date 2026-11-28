import 'package:flutter/material.dart';

class WasteSummaryLine {
  final String id;
  final String name;
  final String shortName;
  final String category;
  final double estimatedKg;
  final double actualKg;
  final int pricePerKg;
  final int points;
  final IconData icon;
  final Color iconBgColor;
  final Color iconColor;

  const WasteSummaryLine({
    required this.id,
    required this.name,
    required this.shortName,
    required this.category,
    required this.estimatedKg,
    required this.actualKg,
    required this.pricePerKg,
    required this.points,
    required this.icon,
    required this.iconBgColor,
    required this.iconColor,
  });

  int get estimatedSubtotal => (estimatedKg * pricePerKg).round();
  int get actualSubtotal => (actualKg * pricePerKg).round();
  double get deltaKg => double.parse((actualKg - estimatedKg).toStringAsFixed(1));
}
