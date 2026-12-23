using System;

/// <summary>Provides information about the current registration for notification of the next full garbage collection.</summary>
public enum GCNotificationStatus {

  /// <summary>The notification was successful and the registration was not canceled.</summary>
  Succeeded,

  /// <summary>The notification failed for any reason.</summary>
  Failed,

  /// <summary>The current registration was canceled by the user.</summary>
  Canceled,

  /// <summary>The time specified by the `millisecondsTimeout` parameter for either `System.GC.WaitForFullGCApproach(System.Int32)` or `System.GC.WaitForFullGCComplete(System.Int32)` has elapsed.</summary>
  Timeout,

  /// <summary>This value can result when there's no current registration for a garbage collection notification, or a full GC has happened but was done as a background GC (that is, a GC that runs mostly concurrently with user threads) instead of a full blocking GC. Background GC is enabled by default; disabling it improves the prediction accuracy but incurs larger GC pauses.</summary>
  NotApplicable,
}
