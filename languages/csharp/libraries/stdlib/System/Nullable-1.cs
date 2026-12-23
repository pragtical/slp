using System;

/// <summary>Represents a value type that can be assigned `null`.</summary>
public struct Nullable<T> {

  /// <summary>Gets a value indicating whether the current `System.Nullable` object has a valid value of its underlying type.</summary>
  /// <returns>`true` if the current `System.Nullable` object has a value; `false` if the current `System.Nullable` object has no value.</returns>
  public bool HasValue { get; }

  /// <summary>Gets the value of the current `System.Nullable` object if it has been assigned a valid underlying value.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Nullable.HasValue` property is `false`.</exception>
  /// <returns>The value of the current `System.Nullable` object if the `System.Nullable.HasValue` property is `true`. An exception is thrown if the `System.Nullable.HasValue` property is `false`.</returns>
  public T Value { get; }

  /// <summary>Initializes a new instance of the `System.Nullable` structure to the specified value.</summary>
  /// <param name="value">A value type.</param>
  public Nullable(T value);

  /// <summary>Indicates whether the current `System.Nullable` object is equal to a specified object.</summary>
  /// <param name="other">An object.</param>
  /// <returns>`true` if the `other` parameter is equal to the current `System.Nullable` object; otherwise, `false`. This table describes how equality is defined for the compared values: ``` Return Value`` Description`````true``` The `System.Nullable.HasValue` property is `false`, and the `other` parameter is `null` (that is, two null values are equal by definition), OR the `System.Nullable.HasValue` property is `true`, and the value returned by the `System.Nullable.Value` property is equal to the `other` parameter.`````false``` The `System.Nullable.HasValue` property for the current `System.Nullable` structure is `true`, and the `other` parameter is `null`, OR the `System.Nullable.HasValue` property for the current `System.Nullable` structure is `false`, and the `other` parameter is not `null`, OR the `System.Nullable.HasValue` property for the current `System.Nullable` structure is `true`, and the value returned by the `System.Nullable.Value` property is not equal to the `other` parameter.```</returns>
  public bool Equals(object other);

  /// <summary>Retrieves the hash code of the object returned by the `System.Nullable.Value` property.</summary>
  /// <returns>The hash code of the object returned by the `System.Nullable.Value` property if the `System.Nullable.HasValue` property is `true`, or zero if the `System.Nullable.HasValue` property is `false`.</returns>
  public int GetHashCode();

  /// <summary>Retrieves the value of the current `System.Nullable` object, or the default value of the underlying type.</summary>
  /// <returns>The value of the `System.Nullable.Value` property if the `System.Nullable.HasValue` property is `true`; otherwise, the default value of the underlying type.</returns>
  public T GetValueOrDefault();

  /// <summary>Retrieves the value of the current `System.Nullable` object, or the specified default value.</summary>
  /// <param name="defaultValue">A value to return if the `System.Nullable.HasValue` property is `false`.</param>
  /// <returns>The value of the `System.Nullable.Value` property if the `System.Nullable.HasValue` property is `true`; otherwise, the `defaultValue` parameter.</returns>
  public T GetValueOrDefault(T defaultValue);

  /// <summary>Returns the text representation of the value of the current `System.Nullable` object.</summary>
  /// <returns>The text representation of the value of the current `System.Nullable` object if the `System.Nullable.HasValue` property is `true`, or an empty string ("") if the `System.Nullable.HasValue` property is `false`.</returns>
  public string ToString();
}
