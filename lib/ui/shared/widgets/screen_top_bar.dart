import 'package:flutter/material.dart';
import 'package:localcredential/theme/lc_theme.dart';

class ScreenTopBar extends StatelessWidget {
  const ScreenTopBar({
    super.key,
    required this.title,
    this.leading,
    this.trailing,
  });

  final String title;
  final Widget? leading;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 64,
          height: 64,
          child: Align(
            alignment: Alignment.centerLeft,
            child: leading,
          ),
        ),
        Expanded(
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: LcTextStyles.title.copyWith(fontSize: 24),
          ),
        ),
        SizedBox(
          width: 64,
          height: 64,
          child: Align(
            alignment: Alignment.centerRight,
            child: trailing,
          ),
        ),
      ],
    );
  }
}

class SurfaceCircleIconButton extends StatelessWidget {
  const SurfaceCircleIconButton({
    super.key,
    required this.icon,
    required this.onTap,
  });

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: LcColors.surface,
      shape: const CircleBorder(),
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: SizedBox(
          width: 64,
          height: 64,
          child: Icon(icon, size: 28, color: LcColors.textPrimary),
        ),
      ),
    );
  }
}

class SurfacePillButton extends StatelessWidget {
  const SurfacePillButton({
    super.key,
    required this.label,
    required this.onTap,
  });

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: LcColors.surface,
      borderRadius: BorderRadius.circular(24),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 18),
          child: Text(
            label,
            style: LcTextStyles.bodyPrimary.copyWith(fontSize: 18),
          ),
        ),
      ),
    );
  }
}
