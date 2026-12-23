using System.ComponentModel;

/// <summary>Specifies the default property for a component.</summary>
public class DefaultPropertyAttribute : Attribute {

  /// <summary>Specifies the default value for the `System.ComponentModel.DefaultPropertyAttribute`, which is `null`. This `static` field is read-only.</summary>
  public static DefaultPropertyAttribute Default;

  /// <summary>Gets the name of the default property for the component this attribute is bound to.</summary>
  /// <returns>The name of the default property for the component this attribute is bound to. The default value is `null`.</returns>
  public string Name { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.DefaultPropertyAttribute` class.</summary>
  /// <param name="name">The name of the default property for the component this attribute is bound to.</param>
  public DefaultPropertyAttribute(string name);

  /// <summary>Returns whether the value of the given object is equal to the current `System.ComponentModel.DefaultPropertyAttribute`.</summary>
  /// <param name="obj">The object to test the value equality of.</param>
  /// <returns>`true` if the value of the given object is equal to that of the current; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();
}
