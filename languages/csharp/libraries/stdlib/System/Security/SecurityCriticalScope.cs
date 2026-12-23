using System.Security;

/// <summary>Specifies the scope of a `System.Security.SecurityCriticalAttribute`.</summary>
public enum SecurityCriticalScope {

  /// <summary>The attribute applies only to the immediate target.</summary>
  Explicit,

  /// <summary>The attribute applies to all code that follows it.</summary>
  Everything,
}
