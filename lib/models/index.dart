export 'campigns_models.dart';
export 'creator_models.dart';
export 'donasi_models.dart';
export 'status_models.dart';
export 'transaksi_models.dart';
export 'users_models.dart';
import 'package:quiver/core.dart';

T? checkOptional<T>(Optional<T?>? optional, T? Function()? def) {
  // No value given, just take default value
  if (optional == null) return def?.call();

  // We have an input value
  if (optional.isPresent) return optional.value;

  // We have a null inside the optional
  return null;
}
