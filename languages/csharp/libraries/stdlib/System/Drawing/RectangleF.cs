using System.Drawing;

/// <summary>Stores a set of four floating-point numbers that represent the location and size of a rectangle. For more advanced region functions, use a `System.Drawing.Region` object.</summary>
public struct RectangleF {

  /// <summary>Represents an instance of the `System.Drawing.RectangleF` class with its members uninitialized.</summary>
  public static RectangleF Empty;

  /// <summary>Gets the y-coordinate that is the sum of `System.Drawing.RectangleF.Y` and `System.Drawing.RectangleF.Height` of this `System.Drawing.RectangleF` structure.</summary>
  /// <returns>The y-coordinate that is the sum of `System.Drawing.RectangleF.Y` and `System.Drawing.RectangleF.Height` of this `System.Drawing.RectangleF` structure.</returns>
  public float Bottom { get; }

  /// <summary>Gets or sets the height of this `System.Drawing.RectangleF` structure.</summary>
  /// <returns>The height of this `System.Drawing.RectangleF` structure. The default is 0.</returns>
  public float Height { get; set; }

  /// <summary>Gets a value that indicates whether the `System.Drawing.RectangleF.Width` or `System.Drawing.RectangleF.Height` property of this `System.Drawing.RectangleF` has a value of zero.</summary>
  /// <returns>`true` if the `System.Drawing.RectangleF.Width` or `System.Drawing.RectangleF.Height` property of this `System.Drawing.RectangleF` has a value of zero; otherwise, `false`.</returns>
  public bool IsEmpty { get; }

  /// <summary>Gets the x-coordinate of the left edge of this `System.Drawing.RectangleF` structure.</summary>
  /// <returns>The x-coordinate of the left edge of this `System.Drawing.RectangleF` structure.</returns>
  public float Left { get; }

  /// <summary>Gets or sets the coordinates of the upper-left corner of this `System.Drawing.RectangleF` structure.</summary>
  /// <returns>A `System.Drawing.PointF` that represents the upper-left corner of this `System.Drawing.RectangleF` structure.</returns>
  public PointF Location { get; set; }

  /// <summary>Gets the x-coordinate that is the sum of `System.Drawing.RectangleF.X` and `System.Drawing.RectangleF.Width` of this `System.Drawing.RectangleF` structure.</summary>
  /// <returns>The x-coordinate that is the sum of `System.Drawing.RectangleF.X` and `System.Drawing.RectangleF.Width` of this `System.Drawing.RectangleF` structure.</returns>
  public float Right { get; }

  /// <summary>Gets or sets the size of this `System.Drawing.RectangleF`.</summary>
  /// <returns>A `System.Drawing.SizeF` that represents the width and height of this `System.Drawing.RectangleF` structure.</returns>
  public SizeF Size { get; set; }

  /// <summary>Gets the y-coordinate of the top edge of this `System.Drawing.RectangleF` structure.</summary>
  /// <returns>The y-coordinate of the top edge of this `System.Drawing.RectangleF` structure.</returns>
  public float Top { get; }

  /// <summary>Gets or sets the width of this `System.Drawing.RectangleF` structure.</summary>
  /// <returns>The width of this `System.Drawing.RectangleF` structure. The default is 0.</returns>
  public float Width { get; set; }

  /// <summary>Gets or sets the x-coordinate of the upper-left corner of this `System.Drawing.RectangleF` structure.</summary>
  /// <returns>The x-coordinate of the upper-left corner of this `System.Drawing.RectangleF` structure. The default is 0.</returns>
  public float X { get; set; }

  /// <summary>Gets or sets the y-coordinate of the upper-left corner of this `System.Drawing.RectangleF` structure.</summary>
  /// <returns>The y-coordinate of the upper-left corner of this `System.Drawing.RectangleF` structure. The default is 0.</returns>
  public float Y { get; set; }

  /// <summary>Initializes a new instance of the `System.Drawing.RectangleF` class with the specified location and size.</summary>
  /// <param name="location">A `System.Drawing.PointF` that represents the upper-left corner of the rectangular region.</param>
  /// <param name="size">A `System.Drawing.SizeF` that represents the width and height of the rectangular region.</param>
  public RectangleF(PointF location, SizeF size);

  /// <summary>Initializes a new instance of the `System.Drawing.RectangleF` class with the specified location and size.</summary>
  /// <param name="x">The x-coordinate of the upper-left corner of the rectangle.</param>
  /// <param name="y">The y-coordinate of the upper-left corner of the rectangle.</param>
  /// <param name="width">The width of the rectangle.</param>
  /// <param name="height">The height of the rectangle.</param>
  public RectangleF(float x, float y, float width, float height);

  /// <summary>Initializes a new instance of the `System.Drawing.RectangleF` struct from the specified `System.Numerics.Vector4`.</summary>
  /// <param name="vector">The source vector.</param>
  public RectangleF(Vector4 vector);

  /// <summary>Determines if the specified point is contained within this `System.Drawing.RectangleF` structure.</summary>
  /// <param name="pt">The `System.Drawing.PointF` to test.</param>
  /// <returns>`true` if the point represented by the `pt` parameter is contained within this `System.Drawing.RectangleF` structure; otherwise, `false`.</returns>
  public bool Contains(PointF pt);

  /// <summary>Determines if the rectangular region represented by `rect` is entirely contained within this `System.Drawing.RectangleF` structure.</summary>
  /// <param name="rect">The `System.Drawing.RectangleF` to test.</param>
  /// <returns>`true` if the rectangular region represented by `rect` is entirely contained within the rectangular region represented by this `System.Drawing.RectangleF`; otherwise, `false`.</returns>
  public bool Contains(RectangleF rect);

  /// <summary>Determines if the specified point is contained within this `System.Drawing.RectangleF` structure.</summary>
  /// <param name="x">The x-coordinate of the point to test.</param>
  /// <param name="y">The y-coordinate of the point to test.</param>
  /// <returns>`true` if the point defined by `x` and `y` is contained within this `System.Drawing.RectangleF` structure; otherwise, `false`.</returns>
  public bool Contains(float x, float y);

  /// <summary>Indicates whether the current object is equal to another object of the same type.</summary>
  /// <param name="other">An object to compare with this object.</param>
  /// <returns>`true` if the current object is equal to `other`; otherwise, `false`.</returns>
  public bool Equals(RectangleF other);

  /// <summary>Tests whether `obj` is a `System.Drawing.RectangleF` with the same location and size of this `System.Drawing.RectangleF`.</summary>
  /// <param name="obj">The `System.Object` to test.</param>
  /// <returns>`true` if `obj` is a `System.Drawing.RectangleF` and its `X`, `Y`, `Width`, and `Height` properties are equal to the corresponding properties of this `System.Drawing.RectangleF`; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Creates a `System.Drawing.RectangleF` structure with upper-left corner and lower-right corner at the specified locations.</summary>
  /// <param name="left">The x-coordinate of the upper-left corner of the rectangular region.</param>
  /// <param name="top">The y-coordinate of the upper-left corner of the rectangular region.</param>
  /// <param name="right">The x-coordinate of the lower-right corner of the rectangular region.</param>
  /// <param name="bottom">The y-coordinate of the lower-right corner of the rectangular region.</param>
  /// <returns>The new `System.Drawing.RectangleF` that this method creates.</returns>
  public static RectangleF FromLTRB(float left, float top, float right, float bottom);

  /// <summary>Gets the hash code for this `System.Drawing.RectangleF` structure. For information about the use of hash codes, see `Object.GetHashCode`.</summary>
  /// <returns>The hash code for this `System.Drawing.RectangleF`.</returns>
  public int GetHashCode();

  /// <summary>Creates and returns an enlarged copy of the specified `System.Drawing.RectangleF` structure. The copy is enlarged by the specified amount and the original rectangle remains unmodified.</summary>
  /// <param name="rect">The `System.Drawing.RectangleF` to be copied. This rectangle is not modified.</param>
  /// <param name="x">The amount to enlarge the copy of the rectangle horizontally.</param>
  /// <param name="y">The amount to enlarge the copy of the rectangle vertically.</param>
  /// <returns>The enlarged `System.Drawing.RectangleF`.</returns>
  public static RectangleF Inflate(RectangleF rect, float x, float y);

  /// <summary>Enlarges this `System.Drawing.RectangleF` by the specified amount.</summary>
  /// <param name="size">The amount to inflate this rectangle.</param>
  public void Inflate(SizeF size);

  /// <summary>Enlarges this `System.Drawing.RectangleF` structure by the specified amount.</summary>
  /// <param name="x">The amount to inflate this `System.Drawing.RectangleF` structure horizontally.</param>
  /// <param name="y">The amount to inflate this `System.Drawing.RectangleF` structure vertically.</param>
  public void Inflate(float x, float y);

  /// <summary>Replaces this `System.Drawing.RectangleF` structure with the intersection of itself and the specified `System.Drawing.RectangleF` structure.</summary>
  /// <param name="rect">The rectangle to intersect.</param>
  public void Intersect(RectangleF rect);

  /// <summary>Returns a `System.Drawing.RectangleF` structure that represents the intersection of two rectangles. If there is no intersection, and empty `System.Drawing.RectangleF` is returned.</summary>
  /// <param name="a">A rectangle to intersect.</param>
  /// <param name="b">A rectangle to intersect.</param>
  /// <returns>A third `System.Drawing.RectangleF` structure the size of which represents the overlapped area of the two specified rectangles.</returns>
  public static RectangleF Intersect(RectangleF a, RectangleF b);

  /// <summary>Determines if this rectangle intersects with `rect`.</summary>
  /// <param name="rect">The rectangle to test.</param>
  /// <returns>`true` if there is any intersection; otherwise, `false`.</returns>
  public bool IntersectsWith(RectangleF rect);

  /// <summary>Adjusts the location of this rectangle by the specified amount.</summary>
  /// <param name="pos">The amount to offset the location.</param>
  public void Offset(PointF pos);

  /// <summary>Adjusts the location of this rectangle by the specified amount.</summary>
  /// <param name="x">The amount to offset the location horizontally.</param>
  /// <param name="y">The amount to offset the location vertically.</param>
  public void Offset(float x, float y);

  /// <summary>Converts the `Location` and `System.Drawing.Size` of this `System.Drawing.RectangleF` to a human-readable string.</summary>
  /// <returns>A string that contains the position, width, and height of this `System.Drawing.RectangleF` structure. For example, "{X=20, Y=20, Width=100, Height=50}".</returns>
  public string ToString();

  /// <summary>Creates a new `System.Numerics.Vector4` from this `System.Drawing.RectangleF`.</summary>
  /// <returns>The rectangle, converted into a new `System.Numerics.Vector4` instance.</returns>
  public Vector4 ToVector4();

  /// <summary>Creates the smallest possible third rectangle that can contain both of two rectangles that form a union.</summary>
  /// <param name="a">A rectangle to union.</param>
  /// <param name="b">A rectangle to union.</param>
  /// <returns>A third `System.Drawing.RectangleF` structure that contains both of the two rectangles that form the union.</returns>
  public static RectangleF Union(RectangleF a, RectangleF b);
}
