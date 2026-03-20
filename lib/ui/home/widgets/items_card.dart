import 'package:flutter/material.dart';
import 'package:localcredential/theme/lc_theme.dart';

enum ItemsType { wifi, passkey }

class ItemsCard extends StatelessWidget {
  const ItemsCard({
    super.key,
    required this.type,
    required this.title,
    required this.itemNumber,
  });

  final ItemsType type;
  final String title;
  final int itemNumber;

  IconData get icon {
    switch (type) {
      case ItemsType.wifi:
        return Icons.wifi;
      case ItemsType.passkey:
        return Icons.key;
    }
  }

  Color get backgroundColor {
    switch (type) {
      case ItemsType.wifi:
        return LcColors.success;
      case ItemsType.passkey:
        return LcColors.primary;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(LcSpacings.m),
      decoration: BoxDecoration(
        color: LcColors.surface,
        borderRadius: BorderRadius.circular(LcSpacings.radius),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: LcSpacings.l,
                backgroundColor: backgroundColor,
                child: Icon(icon, color: LcColors.white, size: 28),
              ),
              Spacer(),
              Text(
                "$itemNumber items",
                style: LcTextStyles.label.copyWith(
                  color: LcColors.textSecondary,
                ),
              ),
            ],
          ),
          SizedBox(height: LcSpacings.m),
          Text(
            title,
            style: LcTextStyles.body.copyWith(
              color: LcColors.textPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
