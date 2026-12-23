using Microsoft.Extensions.Diagnostics.Tracing;

/// <summary>Represents scopes used by `Microsoft.Extensions.Diagnostics.Tracing.TracingRule` to distinguish between activity sources created directly via `System.Diagnostics.ActivitySource` constructors (`Microsoft.Extensions.Diagnostics.Tracing.ActivitySourceScopes.Global`) and those created via dependency injection with `System.Diagnostics.ActivitySourceFactory.Create(System.Diagnostics.ActivitySourceOptions)` (`Microsoft.Extensions.Diagnostics.Tracing.ActivitySourceScopes.Local`).</summary>
public enum ActivitySourceScopes {

  /// <summary>No scope is specified. This field should not be used.</summary>
  None,

  /// <summary>Indicates `System.Diagnostics.ActivitySource` instances created via constructors.</summary>
  Global,

  /// <summary>Indicates `System.Diagnostics.ActivitySource` instances created via `System.Diagnostics.ActivitySourceFactory`.</summary>
  Local,
}
