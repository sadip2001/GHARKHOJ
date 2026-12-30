import 'package:flutter/material.dart';
import 'package:gharkhoj/features/dashboard/domain/model/property_model.dart';

const List<Property> dummyProperties = [
  Property(
    imagePath: 'assets/images/property_1.jpg',
    type: 'Apartment',
    title: 'Spacious 2BHK Furnished Apartment',
    location: 'Mahadevsthan, Koteshwor, Kathmandu',
    price: 'Rs. 25,000',
    priceNote: 'Negotiable',
    beds: '2 Beds',
    baths: '1 Bath',
    extra: 'Balcony',
    extraIcon: Icons.balcony_outlined,
  ),
  Property(
    imagePath: 'assets/images/property_two.jpg',
    type: 'House',
    title: 'Modern 4BHK House with Garden',
    location: 'Budhanilkantha, Kathmandu',
    price: 'Rs. 55,000',
    priceNote: 'Fixed Price',
    beds: '4 Beds',
    baths: '3 Bath',
    extra: 'Parking',
    extraIcon: Icons.local_parking_rounded,
  ),
  Property(
    imagePath: 'assets/images/property_three.jpg',
    type: 'Room',
    title: 'Single Room Near Ring Road',
    location: 'Kalanki, Kathmandu',
    price: 'Rs. 8,000',
    priceNote: 'Negotiable',
    beds: '1 Bed',
    baths: '1 Bath',
    extra: 'Wi-Fi',
    extraIcon: Icons.wifi_rounded,
    verified: false,
  ),
];