using System.ComponentModel.Design;

/// <summary>Specifies the context keyword for a class or member. This class cannot be inherited.</summary>
public class HelpKeywordAttribute : Attribute {

  /// <summary>Represents the default value for `System.ComponentModel.Design.HelpKeywordAttribute`. This field is read-only.</summary>
  public static HelpKeywordAttribute Default;

  /// <summary>Gets the Help keyword supplied by this attribute.</summary>
  /// <returns>The Help keyword supplied by this attribute.</returns>
  public string HelpKeyword { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.Design.HelpKeywordAttribute` class.</summary>
  public HelpKeywordAttribute();

  /// <summary>Initializes a new instance of the `System.ComponentModel.Design.HelpKeywordAttribute` class.</summary>
  /// <param name="keyword">The Help keyword value.</param>
  /// <exception cref="T:System.ArgumentNullException">`keyword` is `null`.</exception>
  public HelpKeywordAttribute(string keyword);

  /// <summary>Initializes a new instance of the `System.ComponentModel.Design.HelpKeywordAttribute` class from the given type.</summary>
  /// <param name="t">The type from which the Help keyword will be taken.</param>
  /// <exception cref="T:System.ArgumentNullException">`t` is `null`.</exception>
  public HelpKeywordAttribute(Type t);

  /// <summary>Determines whether two `System.ComponentModel.Design.HelpKeywordAttribute` instances are equal.</summary>
  /// <param name="obj">The `System.ComponentModel.Design.HelpKeywordAttribute` to compare with the current `System.ComponentModel.Design.HelpKeywordAttribute`.</param>
  /// <returns>`true` if the specified `System.ComponentModel.Design.HelpKeywordAttribute` is equal to the current `System.ComponentModel.Design.HelpKeywordAttribute`; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A hash code for the current `System.ComponentModel.Design.HelpKeywordAttribute`.</returns>
  public int GetHashCode();

  /// <summary>Determines whether the Help keyword is `null`.</summary>
  /// <returns>`true` if the Help keyword is `null`; otherwise, `false`.</returns>
  public bool IsDefaultAttribute();
}
