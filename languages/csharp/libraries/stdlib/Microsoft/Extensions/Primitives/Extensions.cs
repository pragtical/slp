using Microsoft.Extensions.Primitives;

/// <summary>Provides extensions methods for the `Microsoft.Extensions.Primitives` namespace.</summary>
public class Extensions {

  /// <summary>Adds the given `Microsoft.Extensions.Primitives.StringSegment` to the `System.Text.StringBuilder`.</summary>
  /// <param name="builder">The `System.Text.StringBuilder` to add to.</param>
  /// <param name="segment">The `Microsoft.Extensions.Primitives.StringSegment` to add.</param>
  /// <returns>The original `System.Text.StringBuilder`.</returns>
  public static StringBuilder Append(StringBuilder builder, StringSegment segment);
}
