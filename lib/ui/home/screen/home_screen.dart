import 'package:flutter/material.dart';
import 'package:localcredential/data/items_data.dart';
import 'package:localcredential/theme/lc_theme.dart';
import 'package:localcredential/ui/wifi/screen/wifi_screen.dart';
import '../widgets/items_card.dart';
import '../../passkey/screen/passkey_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Future<void> _onClick(ItemData item) async {
    Widget screen;

    switch (item.type) {
      case ItemsType.passkey:
        screen = const PasskeyScreen();
        break;
      case ItemsType.wifi:
        screen = const WifiScreen();
        break;
    }

    await Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (context) => screen));
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: GridView.builder(
            padding: EdgeInsets.all(LcSpacings.m),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: LcSpacings.m,
              mainAxisSpacing: LcSpacings.m,
              childAspectRatio: 1.2,
            ),
            itemCount: items.length,
            itemBuilder: (context, index) {
              final item = items[index];

              return GestureDetector(
                onTap: () => _onClick(item),
                child: ItemsCard(
                  type: item.type,
                  title: item.title,
                  itemNumber: item.count,
                ),
              );
            },
          ),
        ),
        FloatingActionButton(
          onPressed: () {},
          child: Icon(Icons.add, color: LcColors.white),
        ),
      ],
    );
  }
}
