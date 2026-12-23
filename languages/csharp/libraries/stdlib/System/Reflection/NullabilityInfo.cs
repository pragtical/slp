using System.Reflection;

/// <summary>Represents nullability information.</summary>
public class NullabilityInfo {

  /// <summary>Gets the nullability information for the element type of the array.</summary>
  /// <returns>If the member type is an array, the `System.Reflection.NullabilityInfo` of the elements of the array; otherwise, `null`.</returns>
  public NullabilityInfo ElementType { get; }

  /// <summary>Gets the nullability information for each type parameter.</summary>
  /// <returns>If the member type is a generic type, the nullability information for each type parameter.</returns>
  public NullabilityInfo[] GenericTypeArguments { get; }

  /// <summary>Gets the nullability read state of the member.</summary>
  public NullabilityState ReadState { get; }

  /// <summary>Gets the type of the member or generic parameter to which this instance belongs.</summary>
  public Type Type { get; }

  /// <summary>Gets the nullability write state of the member.</summary>
  public NullabilityState WriteState { get; }
}
