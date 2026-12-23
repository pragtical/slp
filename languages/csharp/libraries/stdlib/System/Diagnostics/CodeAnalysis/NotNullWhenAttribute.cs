using System.Diagnostics.CodeAnalysis;

/// <summary>Specifies that when a method returns `System.Diagnostics.CodeAnalysis.NotNullWhenAttribute.ReturnValue`, the parameter will not be `null` even if the corresponding type allows it.</summary>
public class NotNullWhenAttribute : Attribute {

  /// <summary>Gets the return value condition.</summary>
  /// <returns>The return value condition. If the method returns this value, the associated parameter will not be `null`.</returns>
  public bool ReturnValue { get; }

  /// <summary>Initializes the attribute with the specified return value condition.</summary>
  /// <param name="returnValue">The return value condition. If the method returns this value, the associated parameter will not be `null`.</param>
  public NotNullWhenAttribute(bool returnValue);
}
