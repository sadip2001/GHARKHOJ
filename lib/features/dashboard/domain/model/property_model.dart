import 'package:flutter/material.dart';

class Property {
  final String imagePath;
  final String type;
  final String title;
  final String location;
  final String price;
  final String priceNote;
  final String beds;
  final String baths;
  final String extra;
  final IconData extraIcon;
  final bool verified;

  const Property({
    required this.imagePath,
    required this.type,
    required this.title,
    required this.location,
    required this.price,
    required this.priceNote,
    required this.beds,
    required this.baths,
    required this.extra,
    required this.extraIcon,
    this.verified = true,
  });
}