import 'package:flutter/material.dart';
import '../../../data/passkey_data.dart';
import '../widgets/passkey_tile.dart';

class PasskeyScreen extends StatefulWidget {
  const PasskeyScreen({super.key});

  @override
  State<PasskeyScreen> createState() => _PasskeyScreenState();
}

class _PasskeyScreenState extends State<PasskeyScreen> {
  void _onTap() {}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Expanded(
        child: ListView.builder(
          itemCount: dummyPasskeys.length,
          itemBuilder: (context, index) {
            final passkey = dummyPasskeys[index];

            return PasskeyTile(passkey: passkey, onTap: () {});
          },
        ),
      ),
    );
  }
}
