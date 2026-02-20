import 'package:geocoding/geocoding.dart';
import 'package:morpheme_extension/morpheme_extension.dart';

abstract class GeocodingUtil {
  static Future<String?> getAddressFromLatLong(
    double latitude,
    double longitude,
  ) async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(
        latitude,
        longitude,
      );
      Placemark? place = placemarks.firstOrNull;
      return [
        place?.street,
        place?.subLocality,
        place?.locality,
        place?.postalCode,
        place?.country,
      ].where((element) => element.isNotNullOrEmpty).join(', ');
    } catch (e) {
      return null;
    }
  }
}
