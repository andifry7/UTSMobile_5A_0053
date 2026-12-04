import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../widgets/app_images.dart';
import 'cart_screen.dart';
import 'empty_cart_screen.dart';

/// Layar 1: Halaman utama / daftar menu Warung Mang Ujang.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const List<_MenuCardData> _menuItems = [
    _MenuCardData(
      title: 'Bakso Urat',
      subtitle: 'Rp. 15000',
      rating: '4.8',
      experience: 'Experience 6 years',
      imageType: FoodImageType.baksoUrat,
    ),
    _MenuCardData(
      title: 'Soto Betawi',
      subtitle: 'Specialist scaling',
      rating: '4.8',
      experience: 'Experience 2 years',
      imageType: FoodImageType.sotoBetawi,
    ),
    _MenuCardData(
      title: 'Soto Betawi',
      subtitle: 'Specialist scaling',
      rating: '4.8',
      experience: 'Experience 2 years',
      imageType: FoodImageType.esKelapaMuda,
    ),
  ];

  void _openCart(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const CartScreen()),
    );
  }

  void _openEmptyCart(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const EmptyCartScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topRight,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.softTopTint,
              AppColors.background,
              AppColors.background,
            ],
            stops: [0.0, 0.35, 1.0],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildTopBar(context),
                const SizedBox(height: 18),
                _buildBanner(context),
                const SizedBox(height: 10),
                _buildCarouselIndicator(),
                const SizedBox(height: 18),
                _buildSectionHeader(),
                const SizedBox(height: 12),
                for (final item in _menuItems) ...[
                  _MenuCard(
                    data: item,
                    onCartTap: () => _openCart(context),
                  ),
                  const SizedBox(height: 14),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context) {
    return Row(
      children: [
        const UserAvatarImage(size: 44),
        const Spacer(),
        _CircleActionButton(
          icon: Icons.notifications_none_rounded,
          onTap: () => _openEmptyCart(context),
        ),
        const SizedBox(width: 10),
        _CircleActionButton(
          icon: Icons.search_rounded,
          onTap: () => _openCart(context),
        ),
      ],
    );
  }

  Widget _buildBanner(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 14, 10, 12),
      decoration: BoxDecoration(
        color: AppColors.primaryTeal,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryTeal.withValues(alpha: 0.20),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Warung\nMang Ujang',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 14),
                GestureDetector(
                  onTap: () => _openCart(context),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'Order Now',
                      style: TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          const WarungStallImage(width: 122, height: 106),
        ],
      ),
    );
  }

  Widget _buildCarouselIndicator() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 24,
          height: 4,
          decoration: BoxDecoration(
            color: AppColors.primaryTeal,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 6),
        _dot(),
        const SizedBox(width: 6),
        _dot(),
      ],
    );
  }

  Widget _dot() {
    return Container(
      width: 5,
      height: 4,
      decoration: BoxDecoration(
        color: const Color(0xFFCFD8DC),
        borderRadius: BorderRadius.circular(2),
      ),
    );
  }

  Widget _buildSectionHeader() {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Available Menu',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 15,
            fontWeight: FontWeight.w700,
          ),
        ),
        Text(
          'See All',
          style: TextStyle(
            color: AppColors.textSecondary,
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

class _CircleActionButton extends StatelessWidget {
  const _CircleActionButton({
    required this.icon,
    required this.onTap,
  });

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      shape: const CircleBorder(),
      elevation: 1,
      shadowColor: Colors.black12,
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: SizedBox(
          width: 42,
          height: 42,
          child: Icon(
            icon,
            size: 20,
            color: AppColors.textPrimary,
          ),
        ),
      ),
    );
  }
}

class _MenuCardData {
  const _MenuCardData({
    required this.title,
    required this.subtitle,
    required this.rating,
    required this.experience,
    required this.imageType,
  });

  final String title;
  final String subtitle;
  final String rating;
  final String experience;
  final FoodImageType imageType;
}

class _MenuCard extends StatelessWidget {
  const _MenuCard({
    required this.data,
    required this.onCartTap,
  });

  final _MenuCardData data;
  final VoidCallback onCartTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FoodImage(
            type: data.imageType,
            size: 62,
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  data.title,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  data.subtitle,
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 11.5,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Icon(
                      Icons.star_rounded,
                      size: 15,
                      color: AppColors.starAmber,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      data.rating,
                      style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Flexible(
                      child: Text(
                        data.experience,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 11,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const Icon(
                Icons.more_vert_rounded,
                size: 18,
                color: AppColors.textPrimary,
              ),
              const SizedBox(height: 16),
              Material(
                color: AppColors.iconChipBg,
                shape: const CircleBorder(),
                child: InkWell(
                  customBorder: const CircleBorder(),
                  onTap: onCartTap,
                  child: const SizedBox(
                    width: 34,
                    height: 34,
                    child: Icon(
                      Icons.shopping_cart_outlined,
                      size: 17,
                      color: Color(0xFF64748B),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
