// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'conversion_view.freezed.dart';
part 'conversion_view.g.dart';

@Freezed()
abstract class ConversionView with _$ConversionView {
  const factory ConversionView({
    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? factor,
    String? unit,
  }) = _ConversionView;
  
  factory ConversionView.fromJson(Map<String, Object?> json) => _$ConversionViewFromJson(json);
}
