import 'package:flutter/material.dart';
import 'package:localcredential/model/credential.dart';
import 'package:localcredential/theme/lc_theme.dart';
import 'package:localcredential/ui/credential/view_model/credentials_view_model.dart';
import 'package:localcredential/ui/passkey/screen/passkey_detail_screen.dart';
import 'package:localcredential/ui/passkey/widgets/passkey_tile.dart';
import 'package:localcredential/ui/shared/widgets/screen_top_bar.dart';
import 'package:localcredential/ui/wifi/screen/wifi_detail_screen.dart';
import 'package:localcredential/ui/wifi/widgets/wifi_tile.dart';
import 'package:provider/provider.dart';

class AllCredentialsScreen extends StatelessWidget {
  const AllCredentialsScreen({super.key});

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
                title: 'All',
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
                    itemCount: viewModel.credentials.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: LcSpacings.s),
                    itemBuilder: (context, index) {
                      final credential = viewModel.credentials[index];

                      return switch (credential.type) {
                        CredentialType.wifi => WifiTile(
                          credential: credential,
                          onTap: () => Navigator.of(
                            context,
                          ).push(WifiDetailScreen.route(credential)),
                        ),
                        _ => PasskeyTile(
                          credential: credential,
                          onTap: () => Navigator.of(
                            context,
                          ).push(PasskeyDetailScreen.route(credential)),
                        ),
                      };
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
