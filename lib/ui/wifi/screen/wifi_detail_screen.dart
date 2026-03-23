import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:localcredential/model/credential.dart';
import 'package:localcredential/theme/lc_theme.dart';
import 'package:localcredential/ui/credential/view_model/credentials_view_model.dart';
import 'package:localcredential/ui/shared/widgets/screen_top_bar.dart';
import 'package:provider/provider.dart';
import 'package:qr_flutter/qr_flutter.dart';

class WifiDetailScreen extends StatefulWidget {
  const WifiDetailScreen({super.key, required this.credential});

  final CredentialRecord credential;

  static Route<void> route(CredentialRecord credential) {
    return PageRouteBuilder<void>(
      transitionDuration: const Duration(milliseconds: 320),
      reverseTransitionDuration: const Duration(milliseconds: 260),
      pageBuilder: (context, animation, secondaryAnimation) {
        return WifiDetailScreen(credential: credential);
      },
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final slideAnimation =
            Tween<Offset>(begin: const Offset(1, 0), end: Offset.zero).animate(
              CurvedAnimation(
                parent: animation,
                curve: Curves.easeOutCubic,
                reverseCurve: Curves.easeInCubic,
              ),
            );

        final fadeAnimation = Tween<double>(begin: 0.92, end: 1).animate(
          CurvedAnimation(
            parent: animation,
            curve: Curves.easeOut,
            reverseCurve: Curves.easeIn,
          ),
        );

        return SlideTransition(
          position: slideAnimation,
          child: FadeTransition(opacity: fadeAnimation, child: child),
        );
      },
    );
  }

  @override
  State<WifiDetailScreen> createState() => _WifiDetailScreenState();
}

class _WifiDetailScreenState extends State<WifiDetailScreen> {
  String? _password;
  bool _isPasswordVisible = false;
  bool _isLoadingPassword = false;
  bool _isDeleting = false;

  Future<String?> _ensurePasswordLoaded() async {
    if (_password != null) {
      return _password;
    }

    setState(() {
      _isLoadingPassword = true;
    });

    try {
      final password = await context.read<CredentialsViewModel>().revealSecret(
        widget.credential.id,
      );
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
          const SnackBar(content: Text('Unable to load network password')),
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

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Password copied')));
  }

  Future<void> _copyNetworkDetails(CredentialRecord credential) async {
    final password = await _ensurePasswordLoaded();
    if (!mounted || password == null) {
      return;
    }

    final details = [
      'WiFi Network',
      'Name: ${credential.title}',
      'Password: $password',
      'Type: ${_formatWifiType(credential.securityType)}',
    ].join('\n');

    await Clipboard.setData(ClipboardData(text: details));
    if (!mounted) {
      return;
    }

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('WiFi details copied')));
  }

  Future<void> _showQrSheet(CredentialRecord credential) async {
    final password = await _ensurePasswordLoaded();
    if (!mounted || password == null) {
      return;
    }

    final qrData = _buildWifiQrPayload(
      ssid: credential.title,
      password: password,
      securityType: credential.securityType,
    );

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return SafeArea(
          child: FractionallySizedBox(
            heightFactor: 0.9,
            child: Container(
              margin: const EdgeInsets.all(LcSpacings.m),
              padding: const EdgeInsets.fromLTRB(
                LcSpacings.m,
                LcSpacings.m,
                LcSpacings.m,
                LcSpacings.xl,
              ),
              decoration: BoxDecoration(
                color: LcColors.surface,
                borderRadius: BorderRadius.circular(34),
              ),
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: SurfaceCircleIconButton(
                      icon: Icons.close,
                      onTap: () => Navigator.of(context).pop(),
                    ),
                  ),
                  const SizedBox(height: LcSpacings.xl),
                  Text(
                    'Scan the QR Code to join',
                    textAlign: TextAlign.center,
                    style: LcTextStyles.heading.copyWith(fontSize: 34),
                  ),
                  const SizedBox(height: LcSpacings.m),
                  Text(
                    '"${credential.title}"',
                    textAlign: TextAlign.center,
                    style: LcTextStyles.heading.copyWith(fontSize: 34),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.all(LcSpacings.s),
                    decoration: BoxDecoration(
                      color: LcColors.white,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: QrImageView(
                      data: qrData,
                      size: 300,
                      version: QrVersions.auto,
                      backgroundColor: Colors.white,
                      eyeStyle: const QrEyeStyle(
                        eyeShape: QrEyeShape.square,
                        color: Colors.black,
                      ),
                      dataModuleStyle: const QrDataModuleStyle(
                        dataModuleShape: QrDataModuleShape.square,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  const Spacer(),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Future<void> _forgetNetwork(CredentialRecord credential) async {
    if (_isDeleting) {
      return;
    }

    final shouldDelete = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: LcColors.surface,
          title: Text('Forget This Network', style: LcTextStyles.title),
          content: Text(
            'Remove "${credential.title}" from your saved WiFi credentials?',
            style: LcTextStyles.body,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: Text('Cancel', style: LcTextStyles.bodyPrimary),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: Text(
                'Forget',
                style: LcTextStyles.bodyPrimary.copyWith(
                  color: LcColors.iconRed,
                ),
              ),
            ),
          ],
        );
      },
    );

    if (shouldDelete != true || !mounted) {
      return;
    }

    setState(() {
      _isDeleting = true;
    });

    try {
      final messenger = ScaffoldMessenger.of(context);
      await context.read<CredentialsViewModel>().deleteCredential(
        credential.id,
      );
      if (!mounted) {
        return;
      }

      Navigator.of(context).pop();
      messenger.showSnackBar(
        const SnackBar(content: Text('WiFi network removed')),
      );
    } catch (_) {
      if (!mounted) {
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Unable to remove WiFi network')),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isDeleting = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<CredentialsViewModel>();
    final credential =
        viewModel.credentials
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
              ScreenTopBar(
                title: '',
                leading: SurfaceCircleIconButton(
                  icon: Icons.arrow_back_ios_new_rounded,
                  onTap: () => Navigator.of(context).pop(),
                ),
                trailing: SurfaceCircleIconButton(
                  icon: Icons.ios_share_rounded,
                  onTap: () => _copyNetworkDetails(credential),
                ),
              ),
              const SizedBox(height: LcSpacings.xl),
              _WifiSummaryCard(
                credential: credential,
                password: _password,
                isPasswordVisible: _isPasswordVisible,
                isLoadingPassword: _isLoadingPassword,
                onTogglePasswordVisibility: _togglePasswordVisibility,
                onCopyPassword: _copyPassword,
              ),
              const SizedBox(height: LcSpacings.l),
              _ActionCardButton(
                label: 'Show Network QR Code',
                foregroundColor: LcColors.iconBlue,
                onTap: () => _showQrSheet(credential),
              ),
              const SizedBox(height: LcSpacings.l),
              _ActionCardButton(
                label: _isDeleting
                    ? 'Forgetting Network...'
                    : 'Forget This Network',
                foregroundColor: LcColors.iconRed,
                onTap: _isDeleting ? null : () => _forgetNetwork(credential),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _WifiSummaryCard extends StatelessWidget {
  const _WifiSummaryCard({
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
          Container(
            width: 92,
            height: 92,
            decoration: BoxDecoration(
              color: LcColors.surfaceLight,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Icon(
              Icons.wifi_rounded,
              size: 42,
              color: LcColors.textSecondary,
            ),
          ),
          const SizedBox(height: LcSpacings.l),
          Text(
            credential.title,
            textAlign: TextAlign.center,
            style: LcTextStyles.heading.copyWith(fontSize: 34),
          ),
          const SizedBox(height: LcSpacings.xl),
          _WifiDetailRow(label: 'Name', value: credential.title),
          _WifiPasswordRow(
            password: password,
            isVisible: isPasswordVisible,
            isLoading: isLoadingPassword,
            onToggleVisibility: onTogglePasswordVisibility,
            onCopy: onCopyPassword,
          ),
          _WifiDetailRow(
            label: 'Type',
            value: _formatWifiType(credential.securityType),
          ),
        ],
      ),
    );
  }
}

class _WifiPasswordRow extends StatelessWidget {
  const _WifiPasswordRow({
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

    return '********';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 18),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: LcColors.border.withValues(alpha: 0.65)),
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

class _WifiDetailRow extends StatelessWidget {
  const _WifiDetailRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 18),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: LcColors.border.withValues(alpha: 0.65)),
        ),
      ),
      child: Row(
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
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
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

class _ActionCardButton extends StatelessWidget {
  const _ActionCardButton({
    required this.label,
    required this.foregroundColor,
    required this.onTap,
  });

  final String label;
  final Color foregroundColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: LcColors.surface,
      borderRadius: BorderRadius.circular(LcSpacings.radiusXLarge),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(LcSpacings.radiusXLarge),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(
            horizontal: LcSpacings.l,
            vertical: 24,
          ),
          child: Text(
            label,
            style: LcTextStyles.title.copyWith(
              color: onTap == null
                  ? foregroundColor.withValues(alpha: 0.55)
                  : foregroundColor,
              fontSize: 18,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
      ),
    );
  }
}

String _formatWifiType(String? value) {
  final securityType = value?.trim();
  if (securityType == null || securityType.isEmpty) {
    return 'WPA2 Personal';
  }

  return switch (securityType.toUpperCase()) {
    'WPA2' => 'WPA2 Personal',
    'NONE' => 'Open Network',
    _ => securityType,
  };
}

String _buildWifiQrPayload({
  required String ssid,
  required String password,
  required String? securityType,
}) {
  final authType = _mapWifiQrAuthType(securityType);
  final escapedSsid = _escapeWifiQrValue(ssid);
  final escapedPassword = _escapeWifiQrValue(password);

  return 'WIFI:T:$authType;S:$escapedSsid;P:$escapedPassword;;';
}

String _mapWifiQrAuthType(String? securityType) {
  final normalized = securityType?.trim().toUpperCase();
  if (normalized == null || normalized.isEmpty || normalized == 'NONE') {
    return 'nopass';
  }

  if (normalized == 'WEP') {
    return 'WEP';
  }

  return 'WPA';
}

String _escapeWifiQrValue(String value) {
  return value
      .replaceAll(r'\', r'\\')
      .replaceAll(';', r'\;')
      .replaceAll(',', r'\,')
      .replaceAll(':', r'\:')
      .replaceAll('"', r'\"');
}
