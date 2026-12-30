import 'package:flutter/material.dart';
import 'package:gharkhoj/app/theme/app_colors.dart';

class _Property {
  final String type;
  final String title;
  final String location;
  final String price;
  final String priceNote;
  final String beds;
  final String baths;
  final String extra;
  final IconData extraIcon;
  final String imagePath;
  final bool verified;

  const _Property({
    required this.type,
    required this.title,
    required this.location,
    required this.price,
    required this.priceNote,
    required this.beds,
    required this.baths,
    required this.extra,
    required this.extraIcon,
    required this.imagePath,
    this.verified = true,
  });
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const Color _verified = Color(0xFF15803D);

  int _selectedCity = 0;
  final Set<int> _favorites = {};

  final List<(String, String?)> _cities = const [
    ('All Nepal', null),
    ('Kathmandu', '1,240+'),
    ('Lalitpur', '850+'),
    ('Bhaktapur', '320+'),
    ('Pokhara', '510+'),
  ];

  final List<_Property> _properties = const [
    _Property(
      type: 'Apartment',
      title: 'Spacious 2BHK Furnished Apartment',
      location: 'Mahadevsthan, Koteshwor, Kathmandu',
      price: 'Rs. 25,000',
      priceNote: 'Negotiable',
      beds: '2 Beds',
      baths: '1 Bath',
      extra: 'Balcony',
      extraIcon: Icons.balcony_outlined,
      imagePath: 'assets/images/property_one.jpg',
    ),
    _Property(
      type: 'House',
      title: 'Modern 4BHK House with Garden',
      location: 'Budhanilkantha, Kathmandu',
      price: 'Rs. 55,000',
      priceNote: 'Fixed Price',
      beds: '4 Beds',
      baths: '3 Bath',
      extra: 'Parking',
      extraIcon: Icons.local_parking_rounded,
      imagePath: 'assets/images/property_two.jpg', 
    ),
    _Property(
      type: 'Room',
      title: 'Single Room Near Ring Road',
      location: 'Kalanki, Kathmandu',
      price: 'Rs. 8,000',
      priceNote: 'Negotiable',
      beds: '1 Bed',
      baths: '1 Bath',
      extra: 'Wi-Fi',
      extraIcon: Icons.wifi_rounded,
      imagePath: 'assets/images/property_three.jpg',
      verified: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        children: [
          _buildTopBar(),
          const SizedBox(height: 20),
          _buildGreeting(),
          const SizedBox(height: 16),
          _buildSearchRow(),
          const SizedBox(height: 16),
          _buildCityChips(),
          const SizedBox(height: 20),
          _buildCategories(),
          const SizedBox(height: 24),
          _buildSectionHeader(),
          const SizedBox(height: 12),
          for (int i = 0; i < _properties.length; i++) ...[
            _buildPropertyCard(i, _properties[i]),
            const SizedBox(height: 16),
          ],
        ],
      ),
    );
  }

  Widget _buildTopBar() {
    return Row(
      children: [
        RichText(
          text: const TextSpan(
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
            children: [
              TextSpan(
                text: 'Ghar',
                style: TextStyle(color: AppColors.textDark),
              ),
              TextSpan(
                text: 'Khoj',
                style: TextStyle(color: AppColors.primary),
              ),
            ],
          ),
        ),
        const Spacer(),
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.notifications_none_rounded),
          color: AppColors.textDark,
        ),
        const SizedBox(width: 4),
        const CircleAvatar(
          radius: 18,
          backgroundColor: AppColors.textDark,
          child: Icon(Icons.person, color: Colors.white, size: 20),
        ),
      ],
    );
  }

  Widget _buildGreeting() {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Namaste, Aarav 👋',
          style: TextStyle(color: AppColors.textMuted, fontSize: 14),
        ),
        SizedBox(height: 4),
        Text(
          'Find a Place to Call Home',
          style: TextStyle(
            color: AppColors.textDark,
            fontSize: 26,
            fontWeight: FontWeight.w800,
            height: 1.2,
          ),
        ),
      ],
    );
  }

 
  Widget _buildSearchRow() {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 52,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.border),
            ),
            child: const Row(
              children: [
                Icon(Icons.search, color: AppColors.primary),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Where do you want to live in Nepal?',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: AppColors.textMuted, fontSize: 14),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 10),
        Container(
          height: 52,
          width: 52,
          decoration: BoxDecoration(
            color: AppColors.textDark,
            borderRadius: BorderRadius.circular(14),
          ),
          child: const Icon(Icons.tune_rounded, color: Colors.white),
        ),
      ],
    );
  }


  Widget _buildCityChips() {
    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: _cities.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final (name, count) = _cities[index];
          final selected = index == _selectedCity;
          return GestureDetector(
            onTap: () => setState(() => _selectedCity = index),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: selected ? AppColors.primary : Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: selected ? AppColors.primary : AppColors.border,
                ),
              ),
              child: Row(
                children: [
                  Text(
                    name,
                    style: TextStyle(
                      color: selected ? Colors.white : AppColors.textDark,
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                  if (count != null) ...[
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        count,
                        style: const TextStyle(
                          color: AppColors.primary,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildCategories() {
    return Row(
      children: [
        _categoryCard(Icons.home_work_outlined, 'Houses', '412 avail.'),
        const SizedBox(width: 12),
        _categoryCard(Icons.apartment_rounded, 'Apartments', '684 avail.'),
        const SizedBox(width: 12),
        _categoryCard(Icons.bed_outlined, 'Rooms', '920 avail.'),
      ],
    );
  }

  Widget _categoryCard(IconData icon, String title, String subtitle) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          children: [
            Container(
              height: 44,
              width: 44,
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: AppColors.primary),
            ),
            const SizedBox(height: 10),
            Text(
              title,
              style: const TextStyle(
                color: AppColors.textDark,
                fontWeight: FontWeight.w700,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              subtitle,
              style: const TextStyle(color: AppColors.textMuted, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }


  Widget _buildSectionHeader() {
    return Row(
      children: [
        const Text(
          'Featured Properties',
          style: TextStyle(
            color: AppColors.textDark,
            fontSize: 18,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(width: 6),
        Container(
          height: 7,
          width: 7,
          decoration: const BoxDecoration(
            color: AppColors.primary,
            shape: BoxShape.circle,
          ),
        ),
        const Spacer(),
        TextButton(
          onPressed: () {},
          child: Text(
            'View All (${_properties.length})',
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
        ),
      ],
    );
  }

  Widget _buildPropertyCard(int index, _Property p) {
    final isFav = _favorites.contains(index);

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image area (placeholder until real images are added)
          Stack(
            children: [
              SizedBox(
  height: 190,
  width: double.infinity,
  child: Image.asset(
    p.imagePath,
    fit: BoxFit.cover,
    errorBuilder: (context, error, stackTrace) => Container(
      color: AppColors.field,
      child: const Icon(
        Icons.home_work_outlined,
        size: 64,
        color: AppColors.border,
      ),
    ),
  ),
),
              Positioned(
                top: 12,
                left: 12,
                child: Row(
                  children: [
                    _tag(p.type, Colors.white, AppColors.textDark),
                    if (p.verified) ...[
                      const SizedBox(width: 6),
                      _tag(
                        'Verified',
                        _verified,
                        Colors.white,
                        icon: Icons.verified_outlined,
                      ),
                    ],
                  ],
                ),
              ),
              Positioned(
                top: 10,
                right: 10,
                child: GestureDetector(
                  onTap: () => setState(() {
                    isFav ? _favorites.remove(index) : _favorites.add(index);
                  }),
                  child: Container(
                    height: 36,
                    width: 36,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      isFav
                          ? Icons.favorite_rounded
                          : Icons.favorite_border_rounded,
                      size: 20,
                      color: isFav ? Colors.red : AppColors.textDark,
                    ),
                  ),
                ),
              ),
            ],
          ),

          // Details
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      p.price,
                      style: const TextStyle(
                        color: AppColors.textDark,
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Padding(
                      padding: EdgeInsets.only(bottom: 2),
                      child: Text(
                        '/ month',
                        style: TextStyle(
                          color: AppColors.textMuted,
                          fontSize: 13,
                        ),
                      ),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        p.priceNote,
                        style: const TextStyle(
                          color: AppColors.primary,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  p.title,
                  style: const TextStyle(
                    color: AppColors.textDark,
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(
                      Icons.location_on_outlined,
                      size: 16,
                      color: AppColors.primary,
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        p.location,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: AppColors.textMuted,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.field,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _feature(Icons.bed_outlined, p.beds),
                      _feature(Icons.bathtub_outlined, p.baths),
                      _feature(p.extraIcon, p.extra),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _tag(String text, Color bg, Color fg, {IconData? icon}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          if (icon != null) ...[
            Icon(icon, size: 14, color: fg),
            const SizedBox(width: 4),
          ],
          Text(
            text,
            style: TextStyle(
              color: fg,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _feature(IconData icon, String label) {
    return Row(
      children: [
        Icon(icon, size: 18, color: AppColors.primary),
        const SizedBox(width: 6),
        Text(
          label,
          style: const TextStyle(color: AppColors.textMuted, fontSize: 13),
        ),
      ],
    );
  }
}