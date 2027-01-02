// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../models/app_config.dart';

part 'm00_platform_client.g.dart';

@RestApi()
abstract class M00PlatformClient {
  factory M00PlatformClient(Dio dio, {String? baseUrl}) = _M00PlatformClient;

  /// Returns the minimum supported and latest app builds of a platform; public, no sign-in or.
  ///  business needed.
  ///
  /// Returns the minimum supported and latest app builds of a platform; public, no sign-in or.
  ///  business needed. <code>platform</code> defaults to <code>android</code>; an unknown one gets Android's.
  @GET('/v1/app/config')
  Future<AppConfig> appConfigConfig({@Query('platform') String? platform});
}
