using System.Drawing;

/// <summary>Stores an ordered pair of floating-point numbers, typically the width and height of a rectangle.</summary>
public struct SizeF {

  /// <summary>Gets a `System.Drawing.SizeF` structure that has a `System.Drawing.SizeF.Height` and `System.Drawing.SizeF.Width` value of 0.</summary>
  public static SizeF Empty;

  /// <summary>Gets or sets the vertical component of this `System.Drawing.SizeF` structure.</summary>
  /// <returns>The vertical component of this `System.Drawing.SizeF` structure, typically measured in pixels.</returns>
  public float Height { get; set; }

  /// <summary>Gets a value that indicates whether this `System.Drawing.SizeF` structure has zero width and height.</summary>
  /// <returns>`true` when this `System.Drawing.SizeF` structure has both a width and height of zero; otherwise, `false`.</returns>
  public bool IsEmpty { get; }

  /// <summary>Gets or sets the horizontal component of this `System.Drawing.SizeF` structure.</summary>
  /// <returns>The horizontal component of this `System.Drawing.SizeF` structure, typically measured in pixels.</returns>
  public float Width { get; set; }

  /// <summary>Initializes a new instance of the `System.Drawing.SizeF` structure from the specified `System.Drawing.PointF` structure.</summary>
  /// <param name="pt">The `System.Drawing.PointF` structure from which to initialize this `System.Drawing.SizeF` structure.</param>
  public SizeF(PointF pt);

  /// <summary>Initializes a new instance of the `System.Drawing.SizeF` structure from the specified existing `System.Drawing.SizeF` structure.</summary>
  /// <param name="size">The `System.Drawing.SizeF` structure from which to create the new `System.Drawing.SizeF` structure.</param>
  public SizeF(SizeF size);

  /// <summary>Initializes a new instance of the `System.Drawing.SizeF` structure from the specified dimensions.</summary>
  /// <param name="width">The width component of the new `System.Drawing.SizeF` structure.</param>
  /// <param name="height">The height component of the new `System.Drawing.SizeF` structure.</param>
  public SizeF(float width, float height);

  /// <summary>Initializes a new instance of the `System.Drawing.SizeF` struct from the specified `System.Numerics.Vector2`.</summary>
  /// <param name="vector">The source vector.</param>
  public SizeF(Vector2 vector);

  /// <summary>Adds the width and height of one `System.Drawing.SizeF` structure to the width and height of another `System.Drawing.SizeF` structure.</summary>
  /// <param name="sz1">The first `System.Drawing.SizeF` structure to add.</param>
  /// <param name="sz2">The second `System.Drawing.SizeF` structure to add.</param>
  /// <returns>A `System.Drawing.SizeF` structure that is the result of the addition operation.</returns>
  public static SizeF Add(SizeF sz1, SizeF sz2);

  /// <summary>Indicates whether the current object is equal to another object of the same type.</summary>
  /// <param name="other">An object to compare with this object.</param>
  /// <returns>`true` if the current object is equal to `other`; otherwise, `false`.</returns>
  public bool Equals(SizeF other);

  /// <summary>Tests to see whether the specified object is a `System.Drawing.SizeF` structure with the same dimensions as this `System.Drawing.SizeF` structure.</summary>
  /// <param name="obj">The `System.Object` to test.</param>
  /// <returns>`true` if `obj` is a `System.Drawing.SizeF` and has the same width and height as this `System.Drawing.SizeF`; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns a hash code for this `System.Drawing.Size` structure.</summary>
  /// <returns>An integer value that specifies a hash value for this `System.Drawing.Size` structure.</returns>
  public int GetHashCode();

  /// <summary>Subtracts the width and height of one `System.Drawing.SizeF` structure from the width and height of another `System.Drawing.SizeF` structure.</summary>
  /// <param name="sz1">The `System.Drawing.SizeF` structure on the left side of the subtraction operator.</param>
  /// <param name="sz2">The `System.Drawing.SizeF` structure on the right side of the subtraction operator.</param>
  /// <returns>A `System.Drawing.SizeF` structure that is a result of the subtraction operation.</returns>
  public static SizeF Subtract(SizeF sz1, SizeF sz2);

  /// <summary>Converts a `System.Drawing.SizeF` structure to a `System.Drawing.PointF` structure.</summary>
  /// <returns>A `System.Drawing.PointF` structure.</returns>
  public PointF ToPointF();

  /// <summary>Converts a `System.Drawing.SizeF` structure to a `System.Drawing.Size` structure.</summary>
  /// <returns>A `System.Drawing.Size` structure.</returns>
  public Size ToSize();

  /// <summary>Creates a human-readable string that represents this `System.Drawing.SizeF` structure.</summary>
  /// <returns>A string that represents this `System.Drawing.SizeF` structure.</returns>
  public string ToString();

  /// <summary>Creates a new `System.Numerics.Vector2` from this `System.Drawing.SizeF`.</summary>
  /// <returns>The vector that was created from this `System.Drawing.SizeF`.</returns>
  public Vector2 ToVector2();
}
