import 'package:flutter/material.dart';
import 'package:localcredential/theme/lc_theme.dart';
import 'package:localcredential/ui/passkey/widgets/passkey_person_icon.dart';

class PasskeyCredentialForm extends StatelessWidget {
  const PasskeyCredentialForm({
    super.key,
    required this.titleController,
    required this.usernameController,
    required this.passwordController,
    required this.websiteController,
    required this.notesController,
  });

  final TextEditingController titleController;
  final TextEditingController usernameController;
  final TextEditingController passwordController;
  final TextEditingController websiteController;
  final TextEditingController notesController;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 96,
          height: 96,
          decoration: BoxDecoration(
            color: LcColors.iconGreen,
            shape: BoxShape.circle,
          ),
          child: Center(
            child: PasskeyPersonIcon(
              size: 56,
              color: LcColors.white,
            ),
          ),
        ),
        const SizedBox(height: LcSpacings.l),
        Text('Save Passkey', style: LcTextStyles.heading),
        const SizedBox(height: LcSpacings.l),
        _CredentialLineField(
          label: 'Title',
          controller: titleController,
          hintText: 'Passkey Title',
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Title is required';
            }
            return null;
          },
        ),
        _CredentialLineField(
          label: 'User Name',
          controller: usernameController,
          hintText: 'user',
        ),
        _CredentialLineField(
          label: 'Password',
          controller: passwordController,
          hintText: 'Password',
          obscureText: true,
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Password is required';
            }
            return null;
          },
        ),
        _CredentialLineField(
          label: 'Website',
          controller: websiteController,
          hintText: 'example.com',
        ),
        const SizedBox(height: LcSpacings.m),
        TextFormField(
          controller: notesController,
          maxLines: 5,
          decoration: const InputDecoration(
            hintText: 'Notes',
            border: InputBorder.none,
          ),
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
