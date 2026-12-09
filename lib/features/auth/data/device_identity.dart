import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:uuid/uuid.dart';

/// How this installation identifies itself when opening a session. The backend
/// uses the id for per-device rate limits and lists the name with the session.
class DeviceIdentity {
  const DeviceIdentity({required this.id, required this.name});

  /// Stable per installation (survives sign-out, not reinstall). Matches the
  /// backend's pattern `[A-Za-z0-9._:-]{8,128}`.
  final String id;

  /// e.g. `realme RMX3241`, at most 100 characters.
  final String name;
}

abstract interface class DeviceIdentitySource {
  Future<DeviceIdentity> load();
}

class AndroidDeviceIdentitySource implements DeviceIdentitySource {
  AndroidDeviceIdentitySource({FlutterSecureStorage? storage, DeviceInfoPlugin? deviceInfo})
    : _storage = storage ?? const FlutterSecureStorage(),
      _deviceInfo = deviceInfo ?? DeviceInfoPlugin();

  static const _key = 'dispatchpay.device.v1';
  final FlutterSecureStorage _storage;
  final DeviceInfoPlugin _deviceInfo;
  DeviceIdentity? _cached;

  @override
  Future<DeviceIdentity> load() async {
    if (_cached != null) return _cached!;
    var id = await _storage.read(key: _key);
    if (id == null) {
      id = const Uuid().v4();
      await _storage.write(key: _key, value: id);
    }
    String name;
    try {
      final android = await _deviceInfo.androidInfo;
      name = '${android.brand} ${android.model}'.trim();
    } on Object {
      name = 'Android';
    }
    return _cached = DeviceIdentity(id: id, name: name.length > 100 ? name.substring(0, 100) : name);
  }
}

final deviceIdentitySourceProvider = Provider<DeviceIdentitySource>((ref) => AndroidDeviceIdentitySource());
