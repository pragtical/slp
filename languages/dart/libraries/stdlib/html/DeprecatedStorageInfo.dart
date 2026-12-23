import 'dart:html';

/// Use `DeprecatedStorageInfo` from `dart:html` as a class type.
class DeprecatedStorageInfo {

  /// Declared by `dart:html`. Use `static const int PERSISTENT;` on `DeprecatedStorageInfo`.
  static const int PERSISTENT;

  /// Declared by `dart:html`. Use `static const int TEMPORARY;` on `DeprecatedStorageInfo`.
  static const int TEMPORARY;

  /// Declared by `dart:html`. Use `void queryUsageAndQuota(int storageType, [ StorageUsageCallback? usageCallback, StorageErrorCallback? errorCallback ]);` on `DeprecatedStorageInfo`.
  void queryUsageAndQuota(int storageType, [ StorageUsageCallback? usageCallback, StorageErrorCallback? errorCallback ]);

  /// Declared by `dart:html`. Use `void requestQuota(int storageType, int newQuotaInBytes, [ StorageQuotaCallback? quotaCallback, StorageErrorCallback? errorCallback, ]);` on `DeprecatedStorageInfo`.
  void requestQuota(int storageType, int newQuotaInBytes, [ StorageQuotaCallback? quotaCallback, StorageErrorCallback? errorCallback, ]);

}
