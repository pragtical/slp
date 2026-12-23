using System.ComponentModel;

/// <summary>Specifies the value to pass to a property to cause the property to get its value from another source. This is known as ambience. This class cannot be inherited.</summary>
public class AmbientValueAttribute : Attribute {

  /// <summary>Gets the object that is the value of this `System.ComponentModel.AmbientValueAttribute`.</summary>
  /// <returns>The object that is the value of this `System.ComponentModel.AmbientValueAttribute`.</returns>
  public object Value { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.AmbientValueAttribute` class, given a Boolean value for its value.</summary>
  /// <param name="value">The value of this attribute.</param>
  public AmbientValueAttribute(bool value);

  /// <summary>Initializes a new instance of the `System.ComponentModel.AmbientValueAttribute` class, given an 8-bit unsigned integer for its value.</summary>
  /// <param name="value">The value of this attribute.</param>
  public AmbientValueAttribute(byte value);

  /// <summary>Initializes a new instance of the `System.ComponentModel.AmbientValueAttribute` class, given a Unicode character for its value.</summary>
  /// <param name="value">The value of this attribute.</param>
  public AmbientValueAttribute(char value);

  /// <summary>Initializes a new instance of the `System.ComponentModel.AmbientValueAttribute` class, given a double-precision floating-point number for its value.</summary>
  /// <param name="value">The value of this attribute.</param>
  public AmbientValueAttribute(double value);

  /// <summary>Initializes a new instance of the `System.ComponentModel.AmbientValueAttribute` class, given a 16-bit signed integer for its value.</summary>
  /// <param name="value">The value of this attribute.</param>
  public AmbientValueAttribute(short value);

  /// <summary>Initializes a new instance of the `System.ComponentModel.AmbientValueAttribute` class, given a 32-bit signed integer for its value.</summary>
  /// <param name="value">The value of this attribute.</param>
  public AmbientValueAttribute(int value);

  /// <summary>Initializes a new instance of the `System.ComponentModel.AmbientValueAttribute` class, given a 64-bit signed integer for its value.</summary>
  /// <param name="value">The value of this attribute.</param>
  public AmbientValueAttribute(long value);

  /// <summary>Initializes a new instance of the `System.ComponentModel.AmbientValueAttribute` class, given an object for its value.</summary>
  /// <param name="value">The value of this attribute.</param>
  public AmbientValueAttribute(object value);

  /// <summary>Initializes a new instance of the `System.ComponentModel.AmbientValueAttribute` class, given a single-precision floating point number for its value.</summary>
  /// <param name="value">The value of this attribute.</param>
  public AmbientValueAttribute(float value);

  /// <summary>Initializes a new instance of the `System.ComponentModel.AmbientValueAttribute` class, given a string for its value.</summary>
  /// <param name="value">The value of this attribute.</param>
  public AmbientValueAttribute(string value);

  /// <summary>Initializes a new instance of the `System.ComponentModel.AmbientValueAttribute` class, given the value and its type.</summary>
  /// <param name="type">The `System.Type` of the `value` parameter.</param>
  /// <param name="value">The value for this attribute.</param>
  public AmbientValueAttribute(Type type, string value);

  /// <summary>Determines whether the specified `System.ComponentModel.AmbientValueAttribute` is equal to the current `System.ComponentModel.AmbientValueAttribute`.</summary>
  /// <param name="obj">The `System.ComponentModel.AmbientValueAttribute` to compare with the current `System.ComponentModel.AmbientValueAttribute`.</param>
  /// <returns>`true` if the specified `System.ComponentModel.AmbientValueAttribute` is equal to the current `System.ComponentModel.AmbientValueAttribute`; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A hash code for the current `System.ComponentModel.AmbientValueAttribute`.</returns>
  public int GetHashCode();
}
