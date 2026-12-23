using System.Runtime.CompilerServices;

/// <summary>Indicates that the instance's storage is sequentially replicated `System.Runtime.CompilerServices.InlineArrayAttribute.Length` times.</summary>
public class InlineArrayAttribute : Attribute {

  /// <summary>Gets the number of sequential fields to replicate in the inline array type.</summary>
  /// <returns>The number of sequential fields to replicate in the inline array type.</returns>
  public int Length { get; }

  /// <summary>Creates a new `System.Runtime.CompilerServices.InlineArrayAttribute` instance with the specified length.</summary>
  /// <param name="length">The number of sequential fields to replicate in the inline array type.</param>
  public InlineArrayAttribute(int length);
}
