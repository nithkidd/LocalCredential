import 'package:flutter/material.dart';
import 'package:localcredential/model/credential.dart';
import 'package:localcredential/theme/lc_theme.dart';
import 'package:localcredential/ui/passkey/screen/passkey_detail_screen.dart';
import 'package:localcredential/ui/credential/view_model/credentials_view_model.dart';
import 'package:localcredential/ui/shared/widgets/screen_top_bar.dart';
import 'package:provider/provider.dart';
import '../widgets/passkey_tile.dart';

class PasskeyScreen extends StatefulWidget {
  const PasskeyScreen({super.key});

  @override
  State<PasskeyScreen> createState() => _PasskeyScreenState();
}

class _PasskeyScreenState extends State<PasskeyScreen> {
  Future<void> _onTap(
    BuildContext context,
    CredentialRecord credential,
  ) async {
    await Navigator.of(context).push(PasskeyDetailScreen.route(credential));
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<CredentialsViewModel>();

    return Scaffold(
      backgroundColor: LcColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(LcSpacings.m),
          child: Column(
            children: [
              ScreenTopBar(
                title: 'Passkeys',
                leading: SurfaceCircleIconButton(
                  icon: Icons.arrow_back_ios_new_rounded,
                  onTap: () => Navigator.of(context).pop(),
                ),
              ),
              const SizedBox(height: LcSpacings.l),
              Expanded(
                child: switch (viewModel.status) {
                  CredentialsStatus.loading => const Center(
                    child: CircularProgressIndicator(),
                  ),
                  CredentialsStatus.error => Center(
                    child: Text(
                      viewModel.errorMessage ?? 'Failed to load credentials',
                    ),
                  ),
                  _ => ListView.separated(
                    itemCount: viewModel.passkeyRecords.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: LcSpacings.s),
                    itemBuilder: (context, index) {
                      final credential = viewModel.passkeyRecords[index];

                      return PasskeyTile(
                        credential: credential,
                        onTap: () => _onTap(context, credential),
                      );
                    },
                  ),
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
