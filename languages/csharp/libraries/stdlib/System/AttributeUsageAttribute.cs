using System;

/// <summary>Specifies the usage of another attribute class. This class cannot be inherited.</summary>
public class AttributeUsageAttribute : Attribute {

  /// <summary>Gets or sets a Boolean value indicating whether more than one instance of the indicated attribute can be specified for a single program element.</summary>
  /// <returns>`true` if more than one instance is allowed to be specified; otherwise, `false`. The default is `false`.</returns>
  public bool AllowMultiple { get; set; }

  /// <summary>Gets or sets a `System.Boolean` value that determines whether the indicated attribute is inherited by derived classes and overriding members.</summary>
  /// <returns>`true` if the attribute can be inherited by derived classes and overriding members; otherwise, `false`. The default is `true`.</returns>
  public bool Inherited { get; set; }

  /// <summary>Gets a set of values identifying which program elements that the indicated attribute can be applied to.</summary>
  /// <returns>One or several `System.AttributeTargets` values. The default is `All`.</returns>
  public AttributeTargets ValidOn { get; }

  /// <summary>Initializes a new instance of the `System.AttributeUsageAttribute` class with the specified list of `System.AttributeTargets`, the `System.AttributeUsageAttribute.AllowMultiple` value, and the `System.AttributeUsageAttribute.Inherited` value.</summary>
  /// <param name="validOn">The set of values combined using a bitwise OR operation to indicate which program elements are valid.</param>
  public AttributeUsageAttribute(AttributeTargets validOn);
}
