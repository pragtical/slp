import 'dart:html';

/// Use `Navigator` from `dart:html` as a class type.
class Navigator extends NavigatorConcurrentHardware implements NavigatorCookies, NavigatorID, NavigatorLanguage, NavigatorOnLine, NavigatorAutomationInformation {

  /// Declared by `dart:html`. Use `String appCodeName;` on `Navigator`.
  String appCodeName;

  /// Declared by `dart:html`. Use `String appName;` on `Navigator`.
  String appName;

  /// Declared by `dart:html`. Use `String appVersion;` on `Navigator`.
  String appVersion;

  /// Declared by `dart:html`. Use `_BudgetService? budget;` on `Navigator`.
  _BudgetService? budget;

  /// Declared by `dart:html`. Use `void cancelKeyboardLock();` on `Navigator`.
  void cancelKeyboardLock();

  /// Declared by `dart:html`. Use `_Clipboard? clipboard;` on `Navigator`.
  _Clipboard? clipboard;

  /// Declared by `dart:html`. Use `NetworkInformation? connection;` on `Navigator`.
  NetworkInformation? connection;

  /// Declared by `dart:html`. Use `bool? cookieEnabled;` on `Navigator`.
  bool? cookieEnabled;

  /// Declared by `dart:html`. Use `CredentialsContainer? credentials;` on `Navigator`.
  CredentialsContainer? credentials;

  /// Declared by `dart:html`. Use `bool? dartEnabled;` on `Navigator`.
  bool? dartEnabled;

  /// Declared by `dart:html`. Use `num? deviceMemory;` on `Navigator`.
  num? deviceMemory;

  /// Declared by `dart:html`. Use `String? doNotTrack;` on `Navigator`.
  String? doNotTrack;

  /// Declared by `dart:html`. Use `Geolocation geolocation;` on `Navigator`.
  Geolocation geolocation;

  /// Declared by `dart:html`. Use `Future getBattery();` on `Navigator`.
  Future getBattery();

  /// Declared by `dart:html`. Use `List<Gamepad?> getGamepads();` on `Navigator`.
  List<Gamepad?> getGamepads();

  /// Declared by `dart:html`. Use `Future<RelatedApplication> getInstalledRelatedApps();` on `Navigator`.
  Future<RelatedApplication> getInstalledRelatedApps();

  /// Gets a stream (video and or audio) from the local computer.
  ///
  /// Use MediaStream.supported to check if this is supported by the current platform. The arguments `audio` and `video` default to `false` (stream does not use audio or video, respectively).
  Future<MediaStream> getUserMedia({ dynamic audio = false, dynamic video = false, });

  /// Declared by `dart:html`. Use `Future getVRDisplays();` on `Navigator`.
  Future getVRDisplays();

  /// Declared by `dart:html`. Use `String language;` on `Navigator`.
  String language;

  /// Declared by `dart:html`. Use `List<String>? languages;` on `Navigator`.
  List<String>? languages;

  /// Declared by `dart:html`. Use `int? maxTouchPoints;` on `Navigator`.
  int? maxTouchPoints;

  /// Declared by `dart:html`. Use `MediaCapabilities? mediaCapabilities;` on `Navigator`.
  MediaCapabilities? mediaCapabilities;

  /// Declared by `dart:html`. Use `MediaDevices? mediaDevices;` on `Navigator`.
  MediaDevices? mediaDevices;

  /// Declared by `dart:html`. Use `MediaSession? mediaSession;` on `Navigator`.
  MediaSession? mediaSession;

  /// Declared by `dart:html`. Use `MimeTypeArray? mimeTypes;` on `Navigator`.
  MimeTypeArray? mimeTypes;

  /// Declared by `dart:html`. Use `_NFC? nfc;` on `Navigator`.
  _NFC? nfc;

  /// Declared by `dart:html`. Use `bool? onLine;` on `Navigator`.
  bool? onLine;

  /// Declared by `dart:html`. Use `Permissions? permissions;` on `Navigator`.
  Permissions? permissions;

  /// Declared by `dart:html`. Use `DeprecatedStorageQuota? persistentStorage;` on `Navigator`.
  DeprecatedStorageQuota? persistentStorage;

  /// Declared by `dart:html`. Use `String? platform;` on `Navigator`.
  String? platform;

  /// Declared by `dart:html`. Use `Presentation? presentation;` on `Navigator`.
  Presentation? presentation;

  /// Declared by `dart:html`. Use `String product;` on `Navigator`.
  String product;

  /// Declared by `dart:html`. Use `String? productSub;` on `Navigator`.
  String? productSub;

  /// Declared by `dart:html`. Use `void registerProtocolHandler(String scheme, String url, String title);` on `Navigator`.
  void registerProtocolHandler(String scheme, String url, String title);

  /// Declared by `dart:html`. Use `Future requestKeyboardLock([ List<String>? keyCodes ]);` on `Navigator`.
  Future requestKeyboardLock([ List<String>? keyCodes ]);

  /// Declared by `dart:html`. Use `Future requestMediaKeySystemAccess(String keySystem, List<Map> supportedConfigurations);` on `Navigator`.
  Future requestMediaKeySystemAccess(String keySystem, List<Map> supportedConfigurations);

  /// Declared by `dart:html`. Use `Future requestMidiAccess([ Map? options ]);` on `Navigator`.
  Future requestMidiAccess([ Map? options ]);

  /// Declared by `dart:html`. Use `bool sendBeacon(String url, Object? data);` on `Navigator`.
  bool sendBeacon(String url, Object? data);

  /// Declared by `dart:html`. Use `ServiceWorkerContainer? serviceWorker;` on `Navigator`.
  ServiceWorkerContainer? serviceWorker;

  /// Declared by `dart:html`. Use `Future share([ Map? data ]);` on `Navigator`.
  Future share([ Map? data ]);

  /// Declared by `dart:html`. Use `StorageManager? storage;` on `Navigator`.
  StorageManager? storage;

  /// Declared by `dart:html`. Use `DeprecatedStorageQuota? temporaryStorage;` on `Navigator`.
  DeprecatedStorageQuota? temporaryStorage;

  /// Declared by `dart:html`. Use `String userAgent;` on `Navigator`.
  String userAgent;

  /// Declared by `dart:html`. Use `String vendor;` on `Navigator`.
  String vendor;

  /// Declared by `dart:html`. Use `String vendorSub;` on `Navigator`.
  String vendorSub;

  /// Declared by `dart:html`. Use `VR? vr;` on `Navigator`.
  VR? vr;

  /// Declared by `dart:html`. Use `bool? webdriver;` on `Navigator`.
  bool? webdriver;

}
