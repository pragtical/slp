using System.Drawing;

/// <summary>Stores an ordered pair of integers, which specify a `System.Drawing.Size.Height` and `System.Drawing.Size.Width`.</summary>
public struct Size {

  /// <summary>Gets a `System.Drawing.Size` structure that has a `System.Drawing.Size.Height` and `System.Drawing.Size.Width` value of 0.</summary>
  public static Size Empty;

  /// <summary>Gets or sets the vertical component of this `System.Drawing.Size` structure.</summary>
  /// <returns>The vertical component of this `System.Drawing.Size` structure, typically measured in pixels.</returns>
  public int Height { get; set; }

  /// <summary>Tests whether this `System.Drawing.Size` structure has width and height of 0.</summary>
  /// <returns>This property returns `true` when this `System.Drawing.Size` structure has both a width and height of 0; otherwise, `false`.</returns>
  public bool IsEmpty { get; }

  /// <summary>Gets or sets the horizontal component of this `System.Drawing.Size` structure.</summary>
  /// <returns>The horizontal component of this `System.Drawing.Size` structure, typically measured in pixels.</returns>
  public int Width { get; set; }

  /// <summary>Initializes a new instance of the `System.Drawing.Size` structure from the specified `System.Drawing.Point` structure.</summary>
  /// <param name="pt">The `System.Drawing.Point` structure from which to initialize this `System.Drawing.Size` structure.</param>
  public Size(Point pt);

  /// <summary>Initializes a new instance of the `System.Drawing.Size` structure from the specified dimensions.</summary>
  /// <param name="width">The width component of the new `System.Drawing.Size`.</param>
  /// <param name="height">The height component of the new `System.Drawing.Size`.</param>
  public Size(int width, int height);

  /// <summary>Adds the width and height of one `System.Drawing.Size` structure to the width and height of another `System.Drawing.Size` structure.</summary>
  /// <param name="sz1">The first `System.Drawing.Size` structure to add.</param>
  /// <param name="sz2">The second `System.Drawing.Size` structure to add.</param>
  /// <returns>A `System.Drawing.Size` structure that is the result of the addition operation.</returns>
  public static Size Add(Size sz1, Size sz2);

  /// <summary>Converts the specified `System.Drawing.SizeF` structure to a `System.Drawing.Size` structure by rounding the values of the `System.Drawing.Size` structure to the next higher integer values.</summary>
  /// <param name="value">The `System.Drawing.SizeF` structure to convert.</param>
  /// <returns>The `System.Drawing.Size` structure this method converts to.</returns>
  public static Size Ceiling(SizeF value);

  /// <summary>Indicates whether the current object is equal to another object of the same type.</summary>
  /// <param name="other">An object to compare with this object.</param>
  /// <returns>`true` if the current object is equal to `other`; otherwise, `false`.</returns>
  public bool Equals(Size other);

  /// <summary>Tests to see whether the specified object is a `System.Drawing.Size` structure with the same dimensions as this `System.Drawing.Size` structure.</summary>
  /// <param name="obj">The `System.Object` to test.</param>
  /// <returns>`true` if `obj` is a `System.Drawing.Size` and has the same width and height as this `System.Drawing.Size`; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns a hash code for this `System.Drawing.Size` structure.</summary>
  /// <returns>An integer value that specifies a hash value for this `System.Drawing.Size` structure.</returns>
  public int GetHashCode();

  /// <summary>Converts the specified `System.Drawing.SizeF` structure to a `System.Drawing.Size` structure by rounding the values of the `System.Drawing.SizeF` structure to the nearest integer values.</summary>
  /// <param name="value">The `System.Drawing.SizeF` structure to convert.</param>
  /// <returns>The `System.Drawing.Size` structure this method converts to.</returns>
  public static Size Round(SizeF value);

  /// <summary>Subtracts the width and height of one `System.Drawing.Size` structure from the width and height of another `System.Drawing.Size` structure.</summary>
  /// <param name="sz1">The `System.Drawing.Size` structure on the left side of the subtraction operator.</param>
  /// <param name="sz2">The `System.Drawing.Size` structure on the right side of the subtraction operator.</param>
  /// <returns>A `System.Drawing.Size` structure that is a result of the subtraction operation.</returns>
  public static Size Subtract(Size sz1, Size sz2);

  /// <summary>Creates a human-readable string that represents this `System.Drawing.Size` structure.</summary>
  /// <returns>A string that represents this `System.Drawing.Size`.</returns>
  public string ToString();

  /// <summary>Converts the specified `System.Drawing.SizeF` structure to a `System.Drawing.Size` structure by truncating the values of the `System.Drawing.SizeF` structure to the next lower integer values.</summary>
  /// <param name="value">The `System.Drawing.SizeF` structure to convert.</param>
  /// <returns>The `System.Drawing.Size` structure this method converts to.</returns>
  public static Size Truncate(SizeF value);
}
