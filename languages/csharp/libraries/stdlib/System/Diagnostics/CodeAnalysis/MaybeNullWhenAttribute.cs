using System.Diagnostics.CodeAnalysis;

/// <summary>Specifies that when a method returns `System.Diagnostics.CodeAnalysis.MaybeNullWhenAttribute.ReturnValue`, the parameter may be `null` even if the corresponding type disallows it.</summary>
public class MaybeNullWhenAttribute : Attribute {

  /// <summary>Gets the return value condition.</summary>
  /// <returns>The return value condition. If the method returns this value, the associated parameter may be `null`.</returns>
  public bool ReturnValue { get; }

  /// <summary>Initializes the attribute with the specified return value condition.</summary>
  /// <param name="returnValue">The return value condition. If the method returns this value, the associated parameter may be `null`.</param>
  public MaybeNullWhenAttribute(bool returnValue);
}
