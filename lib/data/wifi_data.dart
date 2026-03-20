import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../model/wifi.dart';

final List<Wifi> dummyWifi = [
  Wifi(
    name: "Home WiFi",
    password: "home12345",
    type: "WPA2",
    icon: Icons.wifi,
  ),
  Wifi(
    name: "Office Network",
    password: "office_secure_2024",
    type: "WPA3",
    icon: Icons.business,
  ),
  Wifi(
    name: "Coffee Shop",
    password: "freewifi",
    type: "Open",
    icon: Icons.local_cafe,
  ),
  Wifi(
    name: "Airport WiFi",
    password: "airport123",
    type: "Open",
    icon: Icons.flight,
  ),
  Wifi(
    name: "Mobile Hotspot",
    password: "iphone_hotspot",
    type: "WPA2",
    icon: FontAwesomeIcons.mobileScreen,
  ),
];
