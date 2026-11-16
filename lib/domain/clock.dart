import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The single source of "now" for domain code; tests override it.
final clockProvider = Provider<DateTime Function()>((ref) => DateTime.now);
