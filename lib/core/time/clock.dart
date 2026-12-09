import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Current time as a UTC instant. Overridden in tests.
typedef Clock = DateTime Function();

DateTime systemUtcNow() => DateTime.now().toUtc();

final clockProvider = Provider<Clock>((ref) => systemUtcNow);
