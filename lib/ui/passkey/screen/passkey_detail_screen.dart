import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:localcredential/model/credential.dart';
import 'package:localcredential/theme/lc_theme.dart';
import 'package:localcredential/ui/credential/view_model/credentials_view_model.dart';
import 'package:localcredential/ui/home/widgets/credential_form.dart';
import 'package:localcredential/ui/passkey/widgets/passkey_person_icon.dart';
import 'package:localcredential/ui/shared/widgets/screen_top_bar.dart';
import 'package:provider/provider.dart';

class PasskeyDetailScreen extends StatefulWidget {
  const PasskeyDetailScreen({
    super.key,
    required this.credential,
  });

  final CredentialRecord credential;

  static Route<void> route(CredentialRecord credential) {
    return PageRouteBuilder<void>(
      transitionDuration: const Duration(milliseconds: 320),
      reverseTransitionDuration: const Duration(milliseconds: 260),
      pageBuilder: (context, animation, secondaryAnimation) {
        return PasskeyDetailScreen(credential: credential);
      },
      transitionsBuilder: (
        context,
        animation,
        secondaryAnimation,
        child,
      ) {
        final slideAnimation = Tween<Offset>(
          begin: const Offset(1, 0),
          end: Offset.zero,
        ).animate(
          CurvedAnimation(
            parent: animation,
            curve: Curves.easeOutCubic,
            reverseCurve: Curves.easeInCubic,
          ),
        );

        final fadeAnimation = Tween<double>(
          begin: 0.92,
          end: 1,
        ).animate(
          CurvedAnimation(
            parent: animation,
            curve: Curves.easeOut,
            reverseCurve: Curves.easeIn,
          ),
        );

        return SlideTransition(
          position: slideAnimation,
          child: FadeTransition(
            opacity: fadeAnimation,
            child: child,
          ),
        );
      },
    );
  }

  @override
  State<PasskeyDetailScreen> createState() => _PasskeyDetailScreenState();
}

class _PasskeyDetailScreenState extends State<PasskeyDetailScreen> {
  String? _password;
  bool _isPasswordVisible = false;
  bool _isLoadingPassword = false;

  Future<String?> _ensurePasswordLoaded() async {
    if (_password != null) {
      return _password;
    }

    setState(() {
      _isLoadingPassword = true;
    });

    try {
      final password = await context
          .read<CredentialsViewModel>()
          .revealSecret(widget.credential.id);
      if (!mounted) {
        return password;
      }

      setState(() {
        _password = password;
      });
      return password;
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Unable to load password')),
        );
      }
      return null;
    } finally {
      if (mounted) {
        setState(() {
          _isLoadingPassword = false;
        });
      }
    }
  }

  Future<void> _togglePasswordVisibility() async {
    if (_isPasswordVisible) {
      setState(() {
        _isPasswordVisible = false;
      });
      return;
    }

    final password = await _ensurePasswordLoaded();
    if (!mounted || password == null) {
      return;
    }

    setState(() {
      _isPasswordVisible = true;
    });
  }

  Future<void> _copyPassword() async {
    final password = await _ensurePasswordLoaded();
    if (!mounted || password == null) {
      return;
    }

    await Clipboard.setData(ClipboardData(text: password));
    if (!mounted) {
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Password copied')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<CredentialsViewModel>();
    final credential = viewModel.credentials
            .where((item) => item.id == widget.credential.id)
            .firstOrNull ??
        widget.credential;

    return Scaffold(
      backgroundColor: LcColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(LcSpacings.m),
          child: Column(
            children: [
              _TopBar(credential: credential),
              const SizedBox(height: LcSpacings.xl),
              _IdentityCard(
                credential: credential,
                password: _password,
                isPasswordVisible: _isPasswordVisible,
                isLoadingPassword: _isLoadingPassword,
                onTogglePasswordVisibility: _togglePasswordVisibility,
                onCopyPassword: _copyPassword,
              ),
              const SizedBox(height: LcSpacings.l),
              const _PasskeyInfoCard(),
            ],
          ),
        ),
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar({required this.credential});

  final CredentialRecord credential;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SurfaceCircleIconButton(
          icon: Icons.arrow_back_ios_new_rounded,
          onTap: () => Navigator.of(context).pop(),
        ),
        const Spacer(),
        SurfaceCircleIconButton(
          icon: Icons.ios_share_rounded,
          onTap: () async {
            final shareText = [
              credential.title,
              if (credential.username?.isNotEmpty ?? false) credential.username,
              if (credential.websiteUrl?.isNotEmpty ?? false) credential.websiteUrl,
            ].join('\n');

            await Clipboard.setData(ClipboardData(text: shareText));

            if (context.mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Credential copied')),
              );
            }
          },
        ),
        const SizedBox(width: LcSpacings.s),
        SurfacePillButton(
          label: 'Edit',
          onTap: () async {
            await Navigator.of(context).push(
              CredentialForm.route(initialCredential: credential),
            );
          },
        ),
      ],
    );
  }
}

class _IdentityCard extends StatelessWidget {
  const _IdentityCard({
    required this.credential,
    required this.password,
    required this.isPasswordVisible,
    required this.isLoadingPassword,
    required this.onTogglePasswordVisibility,
    required this.onCopyPassword,
  });

  final CredentialRecord credential;
  final String? password;
  final bool isPasswordVisible;
  final bool isLoadingPassword;
  final VoidCallback onTogglePasswordVisibility;
  final VoidCallback onCopyPassword;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(LcSpacings.l),
      decoration: BoxDecoration(
        color: LcColors.surface,
        borderRadius: BorderRadius.circular(LcSpacings.radiusXLarge),
      ),
      child: Column(
        children: [
          _LogoBadge(title: credential.title),
          const SizedBox(height: LcSpacings.l),
          Text(
            credential.title,
            style: LcTextStyles.heading.copyWith(fontSize: 34),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: LcSpacings.xl),
          _DetailRow(
            label: 'User Name',
            value: credential.username ?? '-',
          ),
          _PasswordDetailRow(
            password: password,
            isVisible: isPasswordVisible,
            isLoading: isLoadingPassword,
            onToggleVisibility: onTogglePasswordVisibility,
            onCopy: onCopyPassword,
          ),
          _DetailRow(
            label: 'Passkey',
            value: 'Created ${_formatDate(credential.createdAt)}',
          ),
          _DetailRow(
            label: 'Website',
            value: _formatWebsite(credential.websiteUrl),
          ),
          _DetailRow(
            label: 'Modified',
            value: _formatDate(credential.updatedAt),
          ),
          _DetailRow(
            label: 'Notes',
            value: credential.notes?.trim().isNotEmpty == true
                ? credential.notes!.trim()
                : '-',
            showDivider: false,
            multiline: true,
          ),
        ],
      ),
    );
  }
}

class _PasswordDetailRow extends StatelessWidget {
  const _PasswordDetailRow({
    required this.password,
    required this.isVisible,
    required this.isLoading,
    required this.onToggleVisibility,
    required this.onCopy,
  });

  final String? password;
  final bool isVisible;
  final bool isLoading;
  final VoidCallback onToggleVisibility;
  final VoidCallback onCopy;

  String get _displayValue {
    if (isLoading) {
      return 'Loading...';
    }

    if (isVisible) {
      return password ?? '-';
    }

    if (password == null) {
      return 'Hidden';
    }

    return '••••••••';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 18),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: LcColors.border.withValues(alpha: 0.65),
          ),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 4,
            child: Text(
              'Password',
              style: LcTextStyles.bodyPrimary.copyWith(fontSize: 18),
            ),
          ),
          const SizedBox(width: LcSpacings.m),
          Expanded(
            flex: 6,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Flexible(
                  child: Text(
                    _displayValue,
                    textAlign: TextAlign.end,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: LcTextStyles.body.copyWith(
                      color: LcColors.textSecondary,
                      fontSize: 18,
                    ),
                  ),
                ),
                const SizedBox(width: 6),
                IconButton(
                  onPressed: isLoading ? null : onToggleVisibility,
                  visualDensity: VisualDensity.compact,
                  icon: Icon(
                    isVisible
                        ? Icons.visibility_off_rounded
                        : Icons.visibility_rounded,
                    color: LcColors.textMuted,
                    size: 20,
                  ),
                ),
                IconButton(
                  onPressed: isLoading ? null : onCopy,
                  visualDensity: VisualDensity.compact,
                  icon: Icon(
                    Icons.copy_rounded,
                    color: LcColors.textMuted,
                    size: 18,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PasskeyInfoCard extends StatelessWidget {
  const _PasskeyInfoCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(LcSpacings.l),
      decoration: BoxDecoration(
        color: LcColors.surface,
        borderRadius: BorderRadius.circular(LcSpacings.radiusXLarge),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Passkey', style: LcTextStyles.title),
          const SizedBox(height: LcSpacings.l),
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: LcColors.iconGreen,
              shape: BoxShape.circle,
            ),
            child: const Center(
              child: PasskeyPersonIcon(
                size: 28,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: LcSpacings.l),
          Text(
            'This passkey can be used to sign in securely without typing a password on supported devices.',
            style: LcTextStyles.body.copyWith(
              color: LcColors.textSecondary,
              fontSize: 18,
              height: 1.45,
            ),
          ),
          const SizedBox(height: LcSpacings.l),
          Divider(
            height: 1,
            thickness: 1,
            color: LcColors.border.withValues(alpha: 0.45),
          ),
          const SizedBox(height: LcSpacings.m),
          Text(
            'Learn More...',
            style: LcTextStyles.bodyPrimary.copyWith(
              color: LcColors.iconBlue,
              fontSize: 18,
            ),
          ),
        ],
      ),
    );
  }
}

class _LogoBadge extends StatelessWidget {
  const _LogoBadge({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    final letter = title.trim().isEmpty ? '?' : title.trim()[0].toUpperCase();

    return Container(
      width: 84,
      height: 84,
      decoration: BoxDecoration(
        color: LcColors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      alignment: Alignment.center,
      child: Text(
        letter,
        style: LcTextStyles.heading.copyWith(
          color: LcColors.black,
          fontSize: 42,
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({
    required this.label,
    required this.value,
    this.showDivider = true,
    this.multiline = false,
  });

  final String label;
  final String value;
  final bool showDivider;
  final bool multiline;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 18),
      decoration: BoxDecoration(
        border: showDivider
            ? Border(
                bottom: BorderSide(
                  color: LcColors.border.withValues(alpha: 0.65),
                ),
              )
            : null,
      ),
      child: Row(
        crossAxisAlignment:
            multiline ? CrossAxisAlignment.start : CrossAxisAlignment.center,
        children: [
          Expanded(
            flex: 4,
            child: Text(
              label,
              style: LcTextStyles.bodyPrimary.copyWith(fontSize: 18),
            ),
          ),
          const SizedBox(width: LcSpacings.m),
          Expanded(
            flex: 6,
            child: Text(
              value,
              textAlign: TextAlign.end,
              maxLines: multiline ? null : 1,
              overflow: multiline ? TextOverflow.visible : TextOverflow.ellipsis,
              style: LcTextStyles.body.copyWith(
                color: LcColors.textSecondary,
                fontSize: 18,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

String _formatWebsite(String? websiteUrl) {
  if (websiteUrl == null || websiteUrl.trim().isEmpty) {
    return '-';
  }

  final uri = Uri.tryParse(websiteUrl.trim());
  final host = uri?.host;
  if (host == null || host.isEmpty) {
    return websiteUrl.trim();
  }

  return host.startsWith('www.') ? host.substring(4) : host;
}

String _formatDate(DateTime date) {
  const months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];

  return '${date.day} ${months[date.month - 1]} ${date.year}';
}
