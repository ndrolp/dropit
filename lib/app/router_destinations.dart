import 'package:flutter/material.dart';

class Destination {
  const Destination({required this.label, required this.icon});

  final String label;
  final IconData icon;
}

const destinations = <Destination>[
  Destination(label: 'Inicio', icon: Icons.home_outlined),
  Destination(label: 'Plan', icon: Icons.calendar_month_outlined),
  Destination(label: 'Añadir', icon: Icons.plus_one),
  Destination(label: 'Registro', icon: Icons.bar_chart),
  Destination(label: 'Más', icon: Icons.menu_outlined),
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
