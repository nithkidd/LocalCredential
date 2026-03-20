import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../model/passkey.dart';

final List<Passkey> dummyPasskeys = [
  Passkey(
    title: "Google",
    username: "nith@gmail.com",
    icon: FontAwesomeIcons.google,
    createdDateTime: DateTime.now().subtract(const Duration(days: 10)),
    modifiedDateTime: DateTime.now(),
    websiteUrl: Uri.parse("https://accounts.google.com"),
    notes: "Main email account",
  ),
  Passkey(
    title: "Facebook",
    username: "nith.kidd",
    icon: FontAwesomeIcons.facebook,
    createdDateTime: DateTime.now().subtract(const Duration(days: 20)),
    modifiedDateTime: DateTime.now().subtract(const Duration(days: 2)),
    websiteUrl: Uri.parse("https://facebook.com"),
    notes: null,
  ),
  Passkey(
    title: "GitHub",
    username: "nithkidd",
    icon: FontAwesomeIcons.github,
    createdDateTime: DateTime.now().subtract(const Duration(days: 5)),
    modifiedDateTime: DateTime.now(),
    websiteUrl: Uri.parse("https://github.com"),
    notes: "Work repos",
  ),
];
