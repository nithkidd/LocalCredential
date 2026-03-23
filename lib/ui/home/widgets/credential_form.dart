import 'package:flutter/material.dart';
import 'package:localcredential/model/credential.dart';
import 'package:localcredential/theme/lc_theme.dart';
import 'package:localcredential/ui/credential/view_model/credentials_view_model.dart';
import 'package:localcredential/ui/home/widgets/passkey_credential_form.dart';
import 'package:localcredential/ui/home/widgets/wifi_credential_form.dart';
import 'package:localcredential/ui/passkey/widgets/passkey_person_icon.dart';
import 'package:localcredential/ui/shared/widgets/screen_top_bar.dart';
import 'package:provider/provider.dart';

class CredentialForm extends StatefulWidget {
  const CredentialForm({
    super.key,
    this.initialCredential,
  });

  final CredentialRecord? initialCredential;

  static Route<void> route({
    CredentialRecord? initialCredential,
  }) {
    return PageRouteBuilder<void>(
      transitionDuration: const Duration(milliseconds: 320),
      reverseTransitionDuration: const Duration(milliseconds: 260),
      pageBuilder: (context, animation, secondaryAnimation) {
        return CredentialForm(initialCredential: initialCredential);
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
  State<CredentialForm> createState() => _CredentialFormState();
}

class _CredentialFormState extends State<CredentialForm> {
  static const List<String> _wifiSecurityOptions = [
    'None',
    'WEP',
    'WPA',
    'WPA2/WPA3',
    'WPA3',
    'WPA Enterprise',
    'WPA2 Enterprise',
    'WPA3 Enterprise',
  ];

  static const List<String> _privateWifiAddressOptions = [
    'Off',
    'Fixed',
    'Rotating',
  ];

  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _websiteController = TextEditingController();
  final _notesController = TextEditingController();

  _CredentialFormType _selectedType = _CredentialFormType.passkey;
  String _selectedSecurityType = 'WPA2/WPA3';
  String _selectedPrivateWifiAddress = 'Off';
  bool _isSaving = false;
  bool _isLoadingExistingSecret = false;

  bool get _isWifi => _selectedType == _CredentialFormType.wifi;
  bool get _isEditing => widget.initialCredential != null;

  @override
  void initState() {
    super.initState();
    _prefillInitialCredential();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _usernameController.dispose();
    _passwordController.dispose();
    _websiteController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _prefillInitialCredential() {
    final credential = widget.initialCredential;
    if (credential == null) {
      return;
    }

    _selectedType = credential.type == CredentialType.wifi
        ? _CredentialFormType.wifi
        : _CredentialFormType.passkey;
    _titleController.text = credential.title;
    _usernameController.text = credential.username ?? '';
    _websiteController.text = credential.websiteUrl ?? '';
    _notesController.text = credential.notes ?? '';
    _selectedSecurityType = credential.securityType ?? _selectedSecurityType;
    _selectedPrivateWifiAddress =
        credential.privateWifiAddress ?? _selectedPrivateWifiAddress;

    _loadExistingSecret(credential.id);
  }

  Future<void> _loadExistingSecret(String credentialId) async {
    setState(() {
      _isLoadingExistingSecret = true;
    });

    try {
      final secret = await context
          .read<CredentialsViewModel>()
          .revealSecret(credentialId);
      if (!mounted) {
        return;
      }

      _passwordController.text = secret;
    } catch (_) {
      if (!mounted) {
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Unable to load credential secret')),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isLoadingExistingSecret = false;
        });
      }
    }
  }

  Future<void> _onSave() async {
    if (_isSaving ||
        _isLoadingExistingSecret ||
        !_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isSaving = true;
    });

    try {
      await context.read<CredentialsViewModel>().createCredential(
        existingCredential: widget.initialCredential,
        type: _isWifi ? CredentialType.wifi : CredentialType.website,
        title: _titleController.text,
        username: _isWifi ? null : _usernameController.text,
        websiteUrl: _isWifi ? null : _websiteController.text,
        securityType: _isWifi ? _selectedSecurityType : null,
        privateWifiAddress: _isWifi ? _selectedPrivateWifiAddress : null,
        secret: _passwordController.text,
        notes: _isWifi ? null : _notesController.text,
      );

      if (!mounted) {
        return;
      }

      Navigator.pop(context);
    } catch (_) {
      if (!mounted) {
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Unable to save credential')),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isSaving = false;
        });
      }
    }
  }

  Future<void> _showWifiSelectionSheet({
    required String title,
    required List<String> options,
    required String selectedValue,
    required ValueChanged<String> onSelected,
  }) async {
    final value = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return SafeArea(
          child: FractionallySizedBox(
            heightFactor: 0.78,
            child: Container(
              margin: const EdgeInsets.all(LcSpacings.m),
              decoration: BoxDecoration(
                color: LcColors.surface,
                borderRadius: BorderRadius.circular(28),
              ),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      LcSpacings.l,
                      LcSpacings.l,
                      LcSpacings.l,
                      LcSpacings.m,
                    ),
                    child: Text(title, style: LcTextStyles.title),
                  ),
                  Expanded(
                    child: ListView.separated(
                      padding: EdgeInsets.zero,
                      itemCount: options.length,
                      itemBuilder: (context, index) {
                        return ListTile(
                          title: Text(
                            options[index],
                            style: LcTextStyles.bodyPrimary,
                          ),
                          trailing: options[index] == selectedValue
                              ? Icon(
                                  Icons.check_rounded,
                                  color: LcColors.iconBlue,
                                )
                              : null,
                          onTap: () => Navigator.of(context).pop(options[index]),
                        );
                      },
                      separatorBuilder: (context, index) {
                        return Divider(
                          height: 1,
                          thickness: 1,
                          color: LcColors.border.withValues(alpha: 0.5),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );

    if (value != null) {
      onSelected(value);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: LcColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.only(
            left: LcSpacings.m,
            right: LcSpacings.m,
            top: LcSpacings.m,
            bottom: MediaQuery.of(context).viewInsets.bottom + LcSpacings.m,
          ),
          child: Column(
            children: [
              _buildTopBar(),
              const SizedBox(height: LcSpacings.l),
              _buildFormCard(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    final isBusy = _isSaving || _isLoadingExistingSecret;

    return ScreenTopBar(
      title: _isEditing
          ? (_isWifi ? 'Edit WiFi' : 'Edit Passkey')
          : (_isWifi ? 'New WiFi' : 'New Passkey'),
      leading: SurfaceCircleIconButton(
        icon: Icons.close,
        onTap: () => Navigator.pop(context),
      ),
      trailing: Opacity(
        opacity: isBusy ? 0.65 : 1,
        child: IgnorePointer(
          ignoring: isBusy,
          child: SurfaceCircleIconButton(
            icon: isBusy ? Icons.hourglass_top_rounded : Icons.check,
            onTap: _onSave,
          ),
        ),
      ),
    );
  }

  Widget _buildFormCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(LcSpacings.l),
      decoration: BoxDecoration(
        color: LcColors.surface,
        borderRadius: BorderRadius.circular(LcSpacings.radiusLarge),
        border: Border.all(color: LcColors.border.withValues(alpha: 0.2)),
      ),
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            if (!_isEditing) ...[
              _buildTypeSelector(),
              const SizedBox(height: LcSpacings.m),
            ],
            if (_isLoadingExistingSecret) ...[
              const Padding(
                padding: EdgeInsets.symmetric(vertical: LcSpacings.xl),
                child: CircularProgressIndicator(),
              ),
            ] else if (_isWifi)
              WifiCredentialForm(
                titleController: _titleController,
                passwordController: _passwordController,
                selectedSecurityType: _selectedSecurityType,
                selectedPrivateWifiAddress: _selectedPrivateWifiAddress,
                onTapSecurity: () => _showWifiSelectionSheet(
                  title: 'Security',
                  options: _wifiSecurityOptions,
                  selectedValue: _selectedSecurityType,
                  onSelected: (value) {
                    setState(() {
                      _selectedSecurityType = value;
                    });
                  },
                ),
                onTapPrivateWifiAddress: () => _showWifiSelectionSheet(
                  title: 'Private Wi-Fi Address',
                  options: _privateWifiAddressOptions,
                  selectedValue: _selectedPrivateWifiAddress,
                  onSelected: (value) {
                    setState(() {
                      _selectedPrivateWifiAddress = value;
                    });
                  },
                ),
              )
            else
              PasskeyCredentialForm(
                titleController: _titleController,
                usernameController: _usernameController,
                passwordController: _passwordController,
                websiteController: _websiteController,
                notesController: _notesController,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildTypeSelector() {
    return Row(
      children: [
        Expanded(
          child: _TypeOptionChip(
            label: 'Passkey',
            icon: Icons.key_rounded,
            iconWidget: PasskeyPersonIcon(
              size: 18,
              color: !_isWifi ? LcColors.black : LcColors.textPrimary,
            ),
            selected: !_isWifi,
            onTap: () {
              setState(() {
                _selectedType = _CredentialFormType.passkey;
              });
            },
          ),
        ),
        const SizedBox(width: LcSpacings.s),
        Expanded(
          child: _TypeOptionChip(
            label: 'WiFi',
            icon: Icons.wifi_rounded,
            selected: _isWifi,
            onTap: () {
              setState(() {
                _selectedType = _CredentialFormType.wifi;
              });
            },
          ),
        ),
      ],
    );
  }
}

enum _CredentialFormType { passkey, wifi }

class _TypeOptionChip extends StatelessWidget {
  const _TypeOptionChip({
    required this.label,
    required this.icon,
    this.iconWidget,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final Widget? iconWidget;
  final bool selected;
  final VoidCallback onTap;

  Color get _foregroundColor {
    return selected ? LcColors.black : LcColors.textPrimary;
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(LcSpacings.radius),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(
          horizontal: LcSpacings.m,
          vertical: LcSpacings.m,
        ),
        decoration: BoxDecoration(
          color: selected ? LcColors.primary : LcColors.background,
          borderRadius: BorderRadius.circular(LcSpacings.radius),
          border: Border.all(
            color: selected
                ? LcColors.primary
                : LcColors.border.withValues(alpha: 0.3),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            iconWidget ?? Icon(icon, size: 18, color: _foregroundColor),
            const SizedBox(width: 8),
            Text(
              label,
              style: LcTextStyles.body.copyWith(color: _foregroundColor),
            ),
          ],
        ),
      ),
    );
  }
}
