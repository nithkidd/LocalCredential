import 'package:flutter/material.dart';
import 'package:localcredential/model/wifi.dart';
import 'package:localcredential/theme/lc_theme.dart';

class WifiTile extends StatelessWidget {
  const WifiTile({super.key, required this.wifi, required this.onTap});

  final Wifi wifi;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: CircleAvatar(
        backgroundColor: LcColors.success,
        child: Icon(Icons.wifi, color: LcColors.white, )
      ),
      title: Text(wifi.name, style: LcTextStyles.body.copyWith(color: LcColors.white)),
      subtitle: Text(wifi.type!, style: LcTextStyles.label),
    );
  }
}
