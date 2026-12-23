import 'dart:html';

/// Use `DeprecatedStorageQuota` from `dart:html` as a class type.
class DeprecatedStorageQuota {

  /// Declared by `dart:html`. Use `void queryUsageAndQuota(StorageUsageCallback usageCallback, [ StorageErrorCallback? errorCallback ]);` on `DeprecatedStorageQuota`.
  void queryUsageAndQuota(StorageUsageCallback usageCallback, [ StorageErrorCallback? errorCallback ]);

  /// Declared by `dart:html`. Use `void requestQuota(int newQuotaInBytes, [ StorageQuotaCallback? quotaCallback, StorageErrorCallback? errorCallback ]);` on `DeprecatedStorageQuota`.
  void requestQuota(int newQuotaInBytes, [ StorageQuotaCallback? quotaCallback, StorageErrorCallback? errorCallback ]);

}
