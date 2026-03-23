import 'package:flutter/material.dart';
import 'package:localcredential/theme/lc_theme.dart';
import 'package:localcredential/ui/passkey/widgets/passkey_person_icon.dart';

enum ItemsType { all, wifi, passkey }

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

  /// Solid category color like Apple's Passwords app.
  Color get iconBackground {
    switch (type) {
      case ItemsType.all:
        return LcColors.iconBlue;
      case ItemsType.wifi:
        return LcColors.iconCyan;
      case ItemsType.passkey:
        return LcColors.iconGreen;
    }
  }

  Color get iconColor {
    return LcColors.white;
  }

  Widget _buildIcon() {
    switch (type) {
      case ItemsType.all:
        return Icon(Icons.key_rounded, color: iconColor, size: 22);
      case ItemsType.wifi:
        return Icon(Icons.wifi_rounded, color: iconColor, size: 22);
      case ItemsType.passkey:
        return PasskeyPersonIcon(color: iconColor, size: 22);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(LcSpacings.m),
      decoration: BoxDecoration(
        color: LcColors.surface,
        borderRadius: BorderRadius.circular(20),

        // 👇 subtle Apple border
        border: Border.all(
          color: LcColors.border.withValues(alpha: 0.25),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: iconBackground,
                  shape: BoxShape.circle,
                ),
                child: Center(child: _buildIcon()),
              ),

              const Spacer(),

              Text("$itemNumber", style: LcTextStyles.tileCount),
            ],
          ),

          SizedBox(height: 14),

          Text(title, style: LcTextStyles.tileTitle),
        ],
      ),
    );
  }
}
