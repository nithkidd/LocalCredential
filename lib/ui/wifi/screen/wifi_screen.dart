import 'package:flutter/material.dart';
import '../../../data/wifi_data.dart';
import '../widgets/wifi_tile.dart';
class WifiScreen extends StatefulWidget {
  const WifiScreen({super.key});

  @override
  State<WifiScreen> createState() => _WifiScreenState();
}

class _WifiScreenState extends State<WifiScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Expanded(
        child: ListView.builder(
          itemCount: dummyWifi.length,
          itemBuilder: (context, index) {
            final wifi = dummyWifi[index];

            return WifiTile(wifi: wifi, onTap: () {});
          },
        ),
      ),
    );
  }
}