import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter/services.dart' show ServicesBinding;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../errors/app_failure.dart';

/// Whether the phone has any network at all, as the platform reports it
/// (true when it has). Replaced in tests.
final networkChangesProvider = Provider<Stream<bool>>((ref) {
  try {
    ServicesBinding.instance;
  } on Object {
    // No Flutter binding (plain Dart tests): no platform to ask.
    return const Stream.empty();
  }
  return Connectivity().onConnectivityChanged.map((kinds) => kinds.any((k) => k != ConnectivityResult.none));
});

/// Whether the server can be reached right now. Offline when the phone has
/// no network, or when a request could not connect even though it has; back
/// online as soon as any response arrives or the network comes back.
class ConnectionStatus extends Notifier<bool> {
  @override
  bool build() {
    // No plugin (tests, unsupported platforms): judge by requests alone.
    try {
      final subscription = ref
          .watch(networkChangesProvider)
          .listen((hasNetwork) => state = hasNetwork, onError: (Object _) {});
      ref.onDispose(subscription.cancel);
    } on Object {
      // Without a binding the plugin can't even be asked.
    }
    return true;
  }

  void reachable() {
    if (!state) state = true;
  }

  void unreachable() {
    if (state) state = false;
  }
}

/// True while the server can be reached.
final connectionStatusProvider = NotifierProvider<ConnectionStatus, bool>(ConnectionStatus.new);

/// Tells [onReachable] about every response from the server, and
/// [onUnreachable] about every request that could not connect.
class ReachabilityInterceptor extends Interceptor {
  ReachabilityInterceptor({required this.onReachable, required this.onUnreachable});

  final void Function() onReachable;
  final void Function() onUnreachable;

  @override
  void onResponse(Response<dynamic> response, ResponseInterceptorHandler handler) {
    onReachable();
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (err.response != null) {
      onReachable();
    } else if (AppFailure.from(err).kind == FailureKind.network) {
      onUnreachable();
    }
    handler.next(err);
  }
}
