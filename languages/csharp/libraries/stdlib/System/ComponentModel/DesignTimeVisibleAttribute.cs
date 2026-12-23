using System.ComponentModel;

/// <summary>`System.ComponentModel.DesignTimeVisibleAttribute` marks a component's visibility. If `System.ComponentModel.DesignTimeVisibleAttribute.Yes` is present, a visual designer can show this component on a designer.</summary>
public class DesignTimeVisibleAttribute : Attribute {

  /// <summary>The default visibility which is `Yes`.</summary>
  public static DesignTimeVisibleAttribute Default;

  /// <summary>Marks a component as not visible in a visual designer.</summary>
  public static DesignTimeVisibleAttribute No;

  /// <summary>Marks a component as visible in a visual designer.</summary>
  public static DesignTimeVisibleAttribute Yes;

  /// <summary>Gets or sets whether the component should be shown at design time.</summary>
  /// <returns>`true` if this component should be shown at design time, or `false` if it shouldn't.</returns>
  public bool Visible { get; }

  /// <summary>Creates a new `System.ComponentModel.DesignTimeVisibleAttribute` set to the default value of `false`.</summary>
  public DesignTimeVisibleAttribute();

  /// <summary>Creates a new `System.ComponentModel.DesignTimeVisibleAttribute` with the `System.ComponentModel.DesignTimeVisibleAttribute.Visible` property set to the given value in `visible`.</summary>
  /// <param name="visible">The value that the `System.ComponentModel.DesignTimeVisibleAttribute.Visible` property will be set against.</param>
  public DesignTimeVisibleAttribute(bool visible);

  /// <summary>Returns a value that indicates whether this instance is equal to a specified object.</summary>
  /// <param name="obj">An Object to compare with this instance or a null reference (`Nothing` in Visual Basic).</param>
  /// <returns>`true` if `obj` equals the type and value of this instance; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();

  /// <summary>Gets a value indicating if this instance is equal to the `System.ComponentModel.DesignTimeVisibleAttribute.Default` value.</summary>
  /// <returns>`true`, if this instance is equal to the `System.ComponentModel.DesignTimeVisibleAttribute.Default` value; otherwise, `false`.</returns>
  public bool IsDefaultAttribute();
}
