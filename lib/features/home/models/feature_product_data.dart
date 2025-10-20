import 'package:flutter/material.dart';

class FeatureProductData {
  const FeatureProductData({
    required this.name,
    required this.price,
    required this.imagePath,
    required this.backgroundColor,
  });

  final String name;
  final String price;
  final String imagePath;
  final Color backgroundColor;
}
