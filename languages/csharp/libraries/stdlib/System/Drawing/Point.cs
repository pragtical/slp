using System.Drawing;

/// <summary>Represents an ordered pair of integer x- and y-coordinates that defines a point in a two-dimensional plane.</summary>
public struct Point {

  /// <summary>Represents a `System.Drawing.Point` that has `System.Drawing.Point.X` and `System.Drawing.Point.Y` values set to zero.</summary>
  public static Point Empty;

  /// <summary>Gets a value indicating whether this `System.Drawing.Point` is empty.</summary>
  /// <returns>`true` if both `System.Drawing.Point.X` and `System.Drawing.Point.Y` are 0; otherwise, `false`.</returns>
  public bool IsEmpty { get; }

  /// <summary>Gets or sets the x-coordinate of this `System.Drawing.Point`.</summary>
  /// <returns>The x-coordinate of this `System.Drawing.Point`.</returns>
  public int X { get; set; }

  /// <summary>Gets or sets the y-coordinate of this `System.Drawing.Point`.</summary>
  /// <returns>The y-coordinate of this `System.Drawing.Point`.</returns>
  public int Y { get; set; }

  /// <summary>Initializes a new instance of the `System.Drawing.Point` struct from a `System.Drawing.Size`.</summary>
  /// <param name="sz">A `System.Drawing.Size` that specifies the coordinates for the new `System.Drawing.Point`.</param>
  public Point(Size sz);

  /// <summary>Initializes a new instance of the `System.Drawing.Point` struct using coordinates specified by an integer value.</summary>
  /// <param name="dw">A 32-bit integer that specifies the coordinates for the new `System.Drawing.Point`.</param>
  public Point(int dw);

  /// <summary>Initializes a new instance of the `System.Drawing.Point` struct with the specified coordinates.</summary>
  /// <param name="x">The horizontal position of the point.</param>
  /// <param name="y">The vertical position of the point.</param>
  public Point(int x, int y);

  /// <summary>Adds the specified `System.Drawing.Size` to the specified `System.Drawing.Point`.</summary>
  /// <param name="pt">The `System.Drawing.Point` to add.</param>
  /// <param name="sz">The `System.Drawing.Size` to add.</param>
  /// <returns>The `System.Drawing.Point` that is the result of the addition operation.</returns>
  public static Point Add(Point pt, Size sz);

  /// <summary>Converts the specified `System.Drawing.PointF` to a `System.Drawing.Point` by rounding the values of the `System.Drawing.PointF` to the next higher integer values.</summary>
  /// <param name="value">The `System.Drawing.PointF` to convert.</param>
  /// <returns>The `System.Drawing.Point` this method converts to.</returns>
  public static Point Ceiling(PointF value);

  /// <summary>Specifies whether this point instance contains the same coordinates as another point.</summary>
  /// <param name="other">The point to test for equality.</param>
  /// <returns>`true` if `other` has the same coordinates as this point instance.</returns>
  public bool Equals(Point other);

  /// <summary>Specifies whether this point instance contains the same coordinates as the specified object.</summary>
  /// <param name="obj">The `System.Object` to test for equality.</param>
  /// <returns>`true` if `obj` is a `System.Drawing.Point` and has the same coordinates as this point instance.</returns>
  public bool Equals(object obj);

  /// <summary>Returns a hash code for this `System.Drawing.Point`.</summary>
  /// <returns>An integer value that specifies a hash value for this `System.Drawing.Point`.</returns>
  public int GetHashCode();

  /// <summary>Translates this `System.Drawing.Point` by the specified `System.Drawing.Point`.</summary>
  /// <param name="p">The `System.Drawing.Point` used offset this `System.Drawing.Point`.</param>
  public void Offset(Point p);

  /// <summary>Translates this `System.Drawing.Point` by the specified amount.</summary>
  /// <param name="dx">The amount to offset the x-coordinate.</param>
  /// <param name="dy">The amount to offset the y-coordinate.</param>
  public void Offset(int dx, int dy);

  /// <summary>Converts the specified `System.Drawing.PointF` to a `System.Drawing.Point` object by rounding the `System.Drawing.PointF` values to the nearest integer.</summary>
  /// <param name="value">The `System.Drawing.PointF` to convert.</param>
  /// <returns>The `System.Drawing.Point` this method converts to.</returns>
  public static Point Round(PointF value);

  /// <summary>Returns the result of subtracting specified `System.Drawing.Size` from the specified `System.Drawing.Point`.</summary>
  /// <param name="pt">The `System.Drawing.Point` to be subtracted from.</param>
  /// <param name="sz">The `System.Drawing.Size` to subtract from the `System.Drawing.Point`.</param>
  /// <returns>The `System.Drawing.Point` that is the result of the subtraction operation.</returns>
  public static Point Subtract(Point pt, Size sz);

  /// <summary>Converts this `System.Drawing.Point` to a human-readable string.</summary>
  /// <returns>A string that represents this `System.Drawing.Point`.</returns>
  public string ToString();

  /// <summary>Converts the specified `System.Drawing.PointF` to a `System.Drawing.Point` by truncating the values of the `System.Drawing.PointF`.</summary>
  /// <param name="value">The `System.Drawing.PointF` to convert.</param>
  /// <returns>The `System.Drawing.Point` this method converts to.</returns>
  public static Point Truncate(PointF value);
}
