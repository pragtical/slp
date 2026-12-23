using System.Drawing;

/// <summary>Represents an ordered pair of floating-point x- and y-coordinates that defines a point in a two-dimensional plane.</summary>
public struct PointF {

  /// <summary>Represents a new instance of the `System.Drawing.PointF` class with member data left uninitialized.</summary>
  public static PointF Empty;

  /// <summary>Gets a value indicating whether this `System.Drawing.PointF` is empty.</summary>
  /// <returns>`true` if both `System.Drawing.PointF.X` and `System.Drawing.PointF.Y` are 0; otherwise, `false`.</returns>
  public bool IsEmpty { get; }

  /// <summary>Gets or sets the x-coordinate of this `System.Drawing.PointF`.</summary>
  /// <returns>The x-coordinate of this `System.Drawing.PointF`.</returns>
  public float X { get; set; }

  /// <summary>Gets or sets the y-coordinate of this `System.Drawing.PointF`.</summary>
  /// <returns>The y-coordinate of this `System.Drawing.PointF`.</returns>
  public float Y { get; set; }

  /// <summary>Initializes a new instance of the `System.Drawing.PointF` class with the specified coordinates.</summary>
  /// <param name="x">The horizontal position of the point.</param>
  /// <param name="y">The vertical position of the point.</param>
  public PointF(float x, float y);

  /// <summary>Initializes a new instance of the `System.Drawing.PointF` struct from the specified `System.Numerics.Vector2`.</summary>
  /// <param name="vector">The source vector.</param>
  public PointF(Vector2 vector);

  /// <summary>Translates a given `System.Drawing.PointF` by the specified `System.Drawing.Size`.</summary>
  /// <param name="pt">The `System.Drawing.PointF` to translate.</param>
  /// <param name="sz">The `System.Drawing.Size` that specifies the numbers to add to the coordinates of `pt`.</param>
  /// <returns>The translated `System.Drawing.PointF`.</returns>
  public static PointF Add(PointF pt, Size sz);

  /// <summary>Translates a given `System.Drawing.PointF` by a specified `System.Drawing.SizeF`.</summary>
  /// <param name="pt">The `System.Drawing.PointF` to translate.</param>
  /// <param name="sz">The `System.Drawing.SizeF` that specifies the numbers to add to the coordinates of `pt`.</param>
  /// <returns>The translated `System.Drawing.PointF`.</returns>
  public static PointF Add(PointF pt, SizeF sz);

  /// <summary>Indicates whether the current object is equal to another object of the same type.</summary>
  /// <param name="other">An object to compare with this object.</param>
  /// <returns>`true` if the current object is equal to `other`; otherwise, `false`.</returns>
  public bool Equals(PointF other);

  /// <summary>Specifies whether this `System.Drawing.PointF` contains the same coordinates as the specified `System.Object`.</summary>
  /// <param name="obj">The `System.Object` to test.</param>
  /// <returns>This method returns `true` if `obj` is a `System.Drawing.PointF` and has the same coordinates as this `System.Drawing.Point`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns a hash code for this `System.Drawing.PointF` structure.</summary>
  /// <returns>An integer value that specifies a hash value for this `System.Drawing.PointF` structure.</returns>
  public int GetHashCode();

  /// <summary>Translates a `System.Drawing.PointF` by the negative of a specified size.</summary>
  /// <param name="pt">The `System.Drawing.PointF` to translate.</param>
  /// <param name="sz">The `System.Drawing.Size` that specifies the numbers to subtract from the coordinates of `pt`.</param>
  /// <returns>The translated `System.Drawing.PointF`.</returns>
  public static PointF Subtract(PointF pt, Size sz);

  /// <summary>Translates a `System.Drawing.PointF` by the negative of a specified size.</summary>
  /// <param name="pt">The `System.Drawing.PointF` to translate.</param>
  /// <param name="sz">The `System.Drawing.SizeF` that specifies the numbers to subtract from the coordinates of `pt`.</param>
  /// <returns>The translated `System.Drawing.PointF`.</returns>
  public static PointF Subtract(PointF pt, SizeF sz);

  /// <summary>Converts this `System.Drawing.PointF` to a human readable string.</summary>
  /// <returns>A string that represents this `System.Drawing.PointF`.</returns>
  public string ToString();

  /// <summary>Creates a new `System.Numerics.Vector2` from this `System.Drawing.PointF`.</summary>
  /// <returns>The vector that was created from this `System.Drawing.PointF`.</returns>
  public Vector2 ToVector2();
}
