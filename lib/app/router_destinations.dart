import 'package:flutter/material.dart';

class Destination {
  const Destination({required this.labelKey, required this.icon});

  final String labelKey;
  final IconData icon;
}

const destinations = <Destination>[
  Destination(labelKey: 'home', icon: Icons.home_outlined),
  Destination(labelKey: 'plan', icon: Icons.calendar_month_outlined),
  Destination(labelKey: 'add', icon: Icons.plus_one),
  Destination(labelKey: 'records', icon: Icons.bar_chart),
  Destination(labelKey: 'more', icon: Icons.menu_outlined),
];

class Routes {
  Routes._();
  static const String dashboard = '/dashboard';
  static const String pendingConfirmations = 'review';
  static const String nestedPendingConfirmations = '/dashboard/review';
  static const String plan = '/plan';
  static const String register = '/register';
  static const String registerCigarette = 'cigarette';
  static const String nestedRegisterCigarette = '/register/cigarette';
  static const String registerCraving = 'craving';
  static const String nestedRegisterCraving = '/register/craving';
  static const String records = '/records';
  static const String more = '/more';
  static const String onboarding = '/onboarding';
}
