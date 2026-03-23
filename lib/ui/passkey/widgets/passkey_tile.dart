import 'package:flutter/material.dart';
import 'package:localcredential/model/credential.dart';
import 'package:localcredential/theme/lc_theme.dart';
import 'package:localcredential/ui/passkey/widgets/passkey_person_icon.dart';

class PasskeyTile extends StatelessWidget {
  const PasskeyTile({super.key, required this.credential, required this.onTap});

  final CredentialRecord credential;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: LcColors.surface,
        borderRadius: BorderRadius.circular(22),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(22),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              Container(
                width: 54,
                height: 54,
                decoration: BoxDecoration(
                  color: LcColors.iconGreen,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: PasskeyPersonIcon(
                    size: 24,
                    color: LcColors.white,
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      credential.title,
                      style: LcTextStyles.title.copyWith(fontSize: 19),
                    ),
                    const SizedBox(height: 2),
                    Text(credential.username ?? '', style: LcTextStyles.body),
                  ],
                ),
              ),
              Icon(Icons.chevron_right_rounded, size: 22, color: LcColors.iconMuted),
            ],
          ),
        ),
      ),
    );
  }
}
