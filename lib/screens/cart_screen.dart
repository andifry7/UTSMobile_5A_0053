import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../widgets/app_images.dart';
import '../widgets/pesanan_shell.dart';
import 'payment_success_screen.dart';

/// Layar 3: Tampilan keranjang terisi ("Pesanan") dengan 3 item pesanan statis.
class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  static const List<_CartItemData> _items = [
    _CartItemData(
      name: 'Bakso Urat',
      price: 'Rp. 15000',
      imageType: FoodImageType.baksoUrat,
    ),
    _CartItemData(
      name: 'Soto Betawi',
      price: 'Rp. 22000',
      imageType: FoodImageType.sotoBetawi,
    ),
    _CartItemData(
      name: 'Es Kelapa Muda',
      price: 'Rp. 8000',
      imageType: FoodImageType.esKelapaMuda,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return PesananShell(
      totalLabel: 'Rp. 44000',
      onPayPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const PaymentSuccessScreen(),
          ),
        );
      },
      headerBody: ListView.separated(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
        itemCount: _items.length,
        separatorBuilder: (_, _) => const SizedBox(height: 14),
        itemBuilder: (_, index) => _CartItemCard(item: _items[index]),
      ),
    );
  }
}

class _CartItemData {
  const _CartItemData({
    required this.name,
    required this.price,
    required this.imageType,
  });

  final String name;
  final String price;
  final FoodImageType imageType;
}

class _CartItemCard extends StatelessWidget {
  const _CartItemCard({required this.item});

  final _CartItemData item;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          FoodImage(
            type: item.imageType,
            size: 62,
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      item.price,
                      style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const _QuantityStepperPill(),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _QuantityStepperPill extends StatelessWidget {
  const _QuantityStepperPill();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFB),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.borderLight),
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            '-',
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(width: 12),
          Text(
            '1',
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(width: 12),
          Text(
            '+',
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
