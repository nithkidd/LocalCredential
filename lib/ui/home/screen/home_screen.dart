import 'package:flutter/material.dart';
import 'package:localcredential/data/items_data.dart';
import 'package:localcredential/theme/lc_theme.dart';
import 'package:localcredential/ui/credential/screen/all_credentials_screen.dart';
import 'package:localcredential/ui/credential/view_model/credentials_view_model.dart';
import 'package:localcredential/ui/home/widgets/credential_form.dart';
import 'package:localcredential/ui/shared/widgets/screen_top_bar.dart';
import 'package:localcredential/ui/wifi/screen/wifi_screen.dart';
import 'package:provider/provider.dart';
import '../widgets/items_card.dart';
import '../../passkey/screen/passkey_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Route<void> _buildSlideRoute(Widget screen) {
    return PageRouteBuilder<void>(
      transitionDuration: const Duration(milliseconds: 320),
      reverseTransitionDuration: const Duration(milliseconds: 260),
      pageBuilder: (context, animation, secondaryAnimation) => screen,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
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

  Future<void> _onClick(ItemData item) async {
    Widget screen;

    switch (item.type) {
      case ItemsType.all:
        screen = const AllCredentialsScreen();
        break;
      case ItemsType.passkey:
        screen = const PasskeyScreen();
        break;
      case ItemsType.wifi:
        screen = const WifiScreen();
        break;
    }

    await Navigator.of(context).push(_buildSlideRoute(screen));
  }

  Future<void> _onFormClick() async {
    await Navigator.of(context).push(CredentialForm.route());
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
                title: 'LocalCredential',
                trailing: SurfaceCircleIconButton(
                  icon: Icons.add_rounded,
                  onTap: () => _onFormClick(),
                ),
              ),
              const SizedBox(height: LcSpacings.l),
              Expanded(
                child: GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: LcSpacings.m,
                    mainAxisSpacing: LcSpacings.m,
                    childAspectRatio: 1.02,
                  ),
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    final item = items[index];

                    return GestureDetector(
                      onTap: () => _onClick(item),
                      child: ItemsCard(
                        type: item.type,
                        title: item.title,
                        itemNumber: switch (item.type) {
                          ItemsType.all => viewModel.credentials.length,
                          ItemsType.passkey => viewModel.passkeyRecords.length,
                          ItemsType.wifi => viewModel.wifiRecords.length,
                        },
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
