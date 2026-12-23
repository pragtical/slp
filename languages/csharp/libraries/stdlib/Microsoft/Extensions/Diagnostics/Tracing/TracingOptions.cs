using Microsoft.Extensions.Diagnostics.Tracing;

/// <summary>Represents options for configuring the tracing system.</summary>
public class TracingOptions {

  /// <summary>Gets a list of activity rules that identifies which activity sources, activities, and listeners are enabled.</summary>
  public List<TracingRule> Rules { get; }

  /// <summary>Call `new TracingOptions()`.</summary>
  public TracingOptions();
}
