import 'dart:html';

/// Use `Geolocation` from `dart:html` as a class type.
class Geolocation {

  /// Declared by `dart:html`. Use `Future<Geoposition> getCurrentPosition({ bool? enableHighAccuracy, Duration? timeout, Duration? maximumAge, });` on `Geolocation`.
  Future<Geoposition> getCurrentPosition({ bool? enableHighAccuracy, Duration? timeout, Duration? maximumAge, });

  /// Declared by `dart:html`. Use `Stream<Geoposition> watchPosition({ bool? enableHighAccuracy, Duration? timeout, Duration? maximumAge, });` on `Geolocation`.
  Stream<Geoposition> watchPosition({ bool? enableHighAccuracy, Duration? timeout, Duration? maximumAge, });

}
