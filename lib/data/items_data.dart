import 'dart:ui';

import 'package:localcredential/theme/lc_theme.dart';
import 'package:localcredential/ui/home/widgets/items_card.dart';

class ItemData {
  final ItemsType type;
  final String title;
  final int count;
  final Color backgroundColor;
  final Color iconColor;

  ItemData({required this.type, required this.title, required this.count, required this.backgroundColor, required this.iconColor});
}

final List<ItemData> items = [
  ItemData(type: ItemsType.all, title: "All", iconColor: LcColors.white, backgroundColor: LcColors.iconBlue, count: 1),
  ItemData(type: ItemsType.passkey, title: "Passkeys",iconColor: LcColors.white, backgroundColor: LcColors.success, count: 1),
  ItemData(type: ItemsType.wifi, title: "WiFi", iconColor: LcColors.white, backgroundColor: LcColors.primary, count: 1),
];
