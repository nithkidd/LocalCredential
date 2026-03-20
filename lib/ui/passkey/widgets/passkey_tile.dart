import 'package:flutter/material.dart';
import 'package:localcredential/model/passkey.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:localcredential/theme/lc_theme.dart';
class PasskeyTile extends StatelessWidget {
  const PasskeyTile({super.key, required this.passkey, required this.onTap});

  final Passkey passkey;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: CircleAvatar(
        child: passkey.icon is IconData
            ? Icon(passkey.icon as IconData, size: 18, color: LcColors.white,)
            : FaIcon(passkey.icon as FaIconData, size: 18, color: LcColors.white,
              ),
      ),
      title: Text(
        passkey.title,
        style: LcTextStyles.body.copyWith(color: LcColors.white),
      ),
      subtitle: Text(
        passkey.username, style: LcTextStyles.label),
    );
  }
}
