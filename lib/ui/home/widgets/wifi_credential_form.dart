import 'package:flutter/material.dart';
import 'package:localcredential/theme/lc_theme.dart';

class WifiCredentialForm extends StatelessWidget {
  const WifiCredentialForm({
    super.key,
    required this.titleController,
    required this.passwordController,
    required this.selectedSecurityType,
    required this.selectedPrivateWifiAddress,
    required this.onTapSecurity,
    required this.onTapPrivateWifiAddress,
  });

  final TextEditingController titleController;
  final TextEditingController passwordController;
  final String selectedSecurityType;
  final String selectedPrivateWifiAddress;
  final VoidCallback onTapSecurity;
  final VoidCallback onTapPrivateWifiAddress;

  @override
  Widget build(BuildContext context) {
    final isPasswordRequired = selectedSecurityType != 'None';

    return Column(
      children: [
        Container(
          width: 96,
          height: 96,
          decoration: BoxDecoration(
            color: LcColors.iconCyan,
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.wifi_rounded,
            size: 56,
            color: LcColors.white,
          ),
        ),
        const SizedBox(height: LcSpacings.l),
        Text('Save Wi-Fi Network', style: LcTextStyles.heading),
        const SizedBox(height: LcSpacings.l),
        _CredentialLineField(
          label: 'Name',
          controller: titleController,
          hintText: 'Network Name',
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Network name is required';
            }
            return null;
          },
        ),
        _SelectionLineField(
          label: 'Security',
          value: selectedSecurityType,
          onTap: onTapSecurity,
        ),
        _SelectionLineField(
          label: 'Private Wi-Fi Address',
          value: selectedPrivateWifiAddress,
          onTap: onTapPrivateWifiAddress,
        ),
        _CredentialLineField(
          label: 'Password',
          controller: passwordController,
          hintText: isPasswordRequired ? 'Password' : 'Optional',
          obscureText: true,
          validator: (value) {
            if (isPasswordRequired && (value == null || value.trim().isEmpty)) {
              return 'Password is required';
            }
            return null;
          },
        ),
      ],
    );
  }
}

class _CredentialLineField extends StatelessWidget {
  const _CredentialLineField({
    required this.label,
    required this.controller,
    required this.hintText,
    this.obscureText = false,
    this.validator,
  });

  final String label;
  final TextEditingController controller;
  final String hintText;
  final bool obscureText;
  final String? Function(String?)? validator;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: LcSpacings.s),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: LcColors.border.withValues(alpha: 0.3)),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: LcTextStyles.body),
          const SizedBox(height: 8),
          TextFormField(
            controller: controller,
            obscureText: obscureText,
            validator: validator,
            decoration: InputDecoration(
              hintText: hintText,
              border: InputBorder.none,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
              errorBorder: InputBorder.none,
              focusedErrorBorder: InputBorder.none,
              isDense: true,
            ),
          ),
        ],
      ),
    );
  }
}

class _SelectionLineField extends StatelessWidget {
  const _SelectionLineField({
    required this.label,
    required this.value,
    required this.onTap,
  });

  final String label;
  final String value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: LcSpacings.s),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: LcColors.border.withValues(alpha: 0.3)),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: LcTextStyles.body),
          const SizedBox(height: 8),
          InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(LcSpacings.radius),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      value,
                      style: LcTextStyles.bodyPrimary,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Icon(
                    Icons.chevron_right_rounded,
                    color: LcColors.textMuted,
                    size: 20,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
