using System.Drawing;

/// <summary>Stores a set of four integers that represent the location and size of a rectangle.</summary>
public struct Rectangle {

  /// <summary>Represents a `System.Drawing.Rectangle` structure with its properties left uninitialized.</summary>
  public static Rectangle Empty;

  /// <summary>Gets the y-coordinate that is the sum of the `System.Drawing.Rectangle.Y` and `System.Drawing.Rectangle.Height` property values of this `System.Drawing.Rectangle` structure.</summary>
  /// <returns>The y-coordinate that is the sum of `System.Drawing.Rectangle.Y` and `System.Drawing.Rectangle.Height` of this `System.Drawing.Rectangle`.</returns>
  public int Bottom { get; }

  /// <summary>Gets or sets the height of this `System.Drawing.Rectangle` structure.</summary>
  /// <returns>The height of this `System.Drawing.Rectangle` structure. The default is 0.</returns>
  public int Height { get; set; }

  /// <summary>Tests whether all numeric properties of this `System.Drawing.Rectangle` have values of zero.</summary>
  /// <returns>This property returns `true` if the `System.Drawing.Rectangle.Width`, `System.Drawing.Rectangle.Height`, `System.Drawing.Rectangle.X`, and `System.Drawing.Rectangle.Y` properties of this `System.Drawing.Rectangle` all have values of zero; otherwise, `false`.</returns>
  public bool IsEmpty { get; }

  /// <summary>Gets the x-coordinate of the left edge of this `System.Drawing.Rectangle` structure.</summary>
  /// <returns>The x-coordinate of the left edge of this `System.Drawing.Rectangle` structure.</returns>
  public int Left { get; }

  /// <summary>Gets or sets the coordinates of the upper-left corner of this `System.Drawing.Rectangle` structure.</summary>
  /// <returns>A `System.Drawing.Point` that represents the upper-left corner of this `System.Drawing.Rectangle` structure.</returns>
  public Point Location { get; set; }

  /// <summary>Gets the x-coordinate that is the sum of `System.Drawing.Rectangle.X` and `System.Drawing.Rectangle.Width` property values of this `System.Drawing.Rectangle` structure.</summary>
  /// <returns>The x-coordinate that is the sum of `System.Drawing.Rectangle.X` and `System.Drawing.Rectangle.Width` of this `System.Drawing.Rectangle`.</returns>
  public int Right { get; }

  /// <summary>Gets or sets the size of this `System.Drawing.Rectangle`.</summary>
  /// <returns>A `System.Drawing.Size` that represents the width and height of this `System.Drawing.Rectangle` structure.</returns>
  public Size Size { get; set; }

  /// <summary>Gets the y-coordinate of the top edge of this `System.Drawing.Rectangle` structure.</summary>
  /// <returns>The y-coordinate of the top edge of this `System.Drawing.Rectangle` structure.</returns>
  public int Top { get; }

  /// <summary>Gets or sets the width of this `System.Drawing.Rectangle` structure.</summary>
  /// <returns>The width of this `System.Drawing.Rectangle` structure. The default is 0.</returns>
  public int Width { get; set; }

  /// <summary>Gets or sets the x-coordinate of the upper-left corner of this `System.Drawing.Rectangle` structure.</summary>
  /// <returns>The x-coordinate of the upper-left corner of this `System.Drawing.Rectangle` structure. The default is 0.</returns>
  public int X { get; set; }

  /// <summary>Gets or sets the y-coordinate of the upper-left corner of this `System.Drawing.Rectangle` structure.</summary>
  /// <returns>The y-coordinate of the upper-left corner of this `System.Drawing.Rectangle` structure. The default is 0.</returns>
  public int Y { get; set; }

  /// <summary>Initializes a new instance of the `System.Drawing.Rectangle` class with the specified location and size.</summary>
  /// <param name="location">A `System.Drawing.Point` that represents the upper-left corner of the rectangular region.</param>
  /// <param name="size">A `System.Drawing.Size` that represents the width and height of the rectangular region.</param>
  public Rectangle(Point location, Size size);

  /// <summary>Initializes a new instance of the `System.Drawing.Rectangle` class with the specified location and size.</summary>
  /// <param name="x">The x-coordinate of the upper-left corner of the rectangle.</param>
  /// <param name="y">The y-coordinate of the upper-left corner of the rectangle.</param>
  /// <param name="width">The width of the rectangle.</param>
  /// <param name="height">The height of the rectangle.</param>
  public Rectangle(int x, int y, int width, int height);

  /// <summary>Converts the specified `System.Drawing.RectangleF` structure to a `System.Drawing.Rectangle` structure by rounding the `System.Drawing.RectangleF` values to the next higher integer values.</summary>
  /// <param name="value">The `System.Drawing.RectangleF` structure to be converted.</param>
  /// <returns>Returns a `System.Drawing.Rectangle`.</returns>
  public static Rectangle Ceiling(RectangleF value);

  /// <summary>Determines if the specified point is contained within this `System.Drawing.Rectangle` structure.</summary>
  /// <param name="pt">The `System.Drawing.Point` to test.</param>
  /// <returns>This method returns `true` if the point represented by `pt` is contained within this `System.Drawing.Rectangle` structure; otherwise `false`.</returns>
  public bool Contains(Point pt);

  /// <summary>Determines if the rectangular region represented by `rect` is entirely contained within this `System.Drawing.Rectangle` structure.</summary>
  /// <param name="rect">The `System.Drawing.Rectangle` to test.</param>
  /// <returns>This method returns `true` if the rectangular region represented by `rect` is entirely contained within this `System.Drawing.Rectangle` structure; otherwise `false`.</returns>
  public bool Contains(Rectangle rect);

  /// <summary>Determines if the specified point is contained within this `System.Drawing.Rectangle` structure.</summary>
  /// <param name="x">The x-coordinate of the point to test.</param>
  /// <param name="y">The y-coordinate of the point to test.</param>
  /// <returns>This method returns `true` if the point defined by `x` and `y` is contained within this `System.Drawing.Rectangle` structure; otherwise `false`.</returns>
  public bool Contains(int x, int y);

  /// <summary>Indicates whether the current object is equal to another object of the same type.</summary>
  /// <param name="other">An object to compare with this object.</param>
  /// <returns>`true` if the current object is equal to `other`; otherwise, `false`.</returns>
  public bool Equals(Rectangle other);

  /// <summary>Tests whether `obj` is a `System.Drawing.Rectangle` structure with the same location and size of this `System.Drawing.Rectangle` structure.</summary>
  /// <param name="obj">The `System.Object` to test.</param>
  /// <returns>This method returns `true` if `obj` is a `System.Drawing.Rectangle` structure and its `System.Drawing.Rectangle.X`, `System.Drawing.Rectangle.Y`, `System.Drawing.Rectangle.Width`, and `System.Drawing.Rectangle.Height` properties are equal to the corresponding properties of this `System.Drawing.Rectangle` structure; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Creates a `System.Drawing.Rectangle` structure with the specified edge locations.</summary>
  /// <param name="left">The x-coordinate of the upper-left corner of this `System.Drawing.Rectangle` structure.</param>
  /// <param name="top">The y-coordinate of the upper-left corner of this `System.Drawing.Rectangle` structure.</param>
  /// <param name="right">The x-coordinate of the lower-right corner of this `System.Drawing.Rectangle` structure.</param>
  /// <param name="bottom">The y-coordinate of the lower-right corner of this `System.Drawing.Rectangle` structure.</param>
  /// <returns>The new `System.Drawing.Rectangle` that this method creates.</returns>
  public static Rectangle FromLTRB(int left, int top, int right, int bottom);

  /// <summary>Returns the hash code for this `System.Drawing.Rectangle` structure. For information about the use of hash codes, see `System.Object.GetHashCode` .</summary>
  /// <returns>An integer that represents the hash code for this rectangle.</returns>
  public int GetHashCode();

  /// <summary>Creates and returns an enlarged copy of the specified `System.Drawing.Rectangle` structure. The copy is enlarged by the specified amount. The original `System.Drawing.Rectangle` structure remains unmodified.</summary>
  /// <param name="rect">The `System.Drawing.Rectangle` with which to start. This rectangle is not modified.</param>
  /// <param name="x">The amount to inflate this `System.Drawing.Rectangle` horizontally.</param>
  /// <param name="y">The amount to inflate this `System.Drawing.Rectangle` vertically.</param>
  /// <returns>The enlarged `System.Drawing.Rectangle`.</returns>
  public static Rectangle Inflate(Rectangle rect, int x, int y);

  /// <summary>Enlarges this `System.Drawing.Rectangle` by the specified amount.</summary>
  /// <param name="size">The amount to inflate this rectangle.</param>
  public void Inflate(Size size);

  /// <summary>Enlarges this `System.Drawing.Rectangle` by the specified amount.</summary>
  /// <param name="width">The amount to inflate this `System.Drawing.Rectangle` horizontally.</param>
  /// <param name="height">The amount to inflate this `System.Drawing.Rectangle` vertically.</param>
  public void Inflate(int width, int height);

  /// <summary>Replaces this `System.Drawing.Rectangle` with the intersection of itself and the specified `System.Drawing.Rectangle`.</summary>
  /// <param name="rect">The `System.Drawing.Rectangle` with which to intersect.</param>
  public void Intersect(Rectangle rect);

  /// <summary>Returns a third `System.Drawing.Rectangle` structure that represents the intersection of two other `System.Drawing.Rectangle` structures. If there is no intersection, an empty `System.Drawing.Rectangle` is returned.</summary>
  /// <param name="a">A rectangle to intersect.</param>
  /// <param name="b">A rectangle to intersect.</param>
  /// <returns>A `System.Drawing.Rectangle` that represents the intersection of `a` and `b`.</returns>
  public static Rectangle Intersect(Rectangle a, Rectangle b);

  /// <summary>Determines if this rectangle intersects with `rect`.</summary>
  /// <param name="rect">The rectangle to test.</param>
  /// <returns>This method returns `true` if there is any intersection, otherwise `false`.</returns>
  public bool IntersectsWith(Rectangle rect);

  /// <summary>Adjusts the location of this rectangle by the specified amount.</summary>
  /// <param name="pos">Amount to offset the location.</param>
  public void Offset(Point pos);

  /// <summary>Adjusts the location of this rectangle by the specified amount.</summary>
  /// <param name="x">The horizontal offset.</param>
  /// <param name="y">The vertical offset.</param>
  public void Offset(int x, int y);

  /// <summary>Converts the specified `System.Drawing.RectangleF` to a `System.Drawing.Rectangle` by rounding the `System.Drawing.RectangleF` values to the nearest integer values.</summary>
  /// <param name="value">The `System.Drawing.RectangleF` to be converted.</param>
  /// <returns>The rounded integer value of the `System.Drawing.Rectangle`.</returns>
  public static Rectangle Round(RectangleF value);

  /// <summary>Converts the attributes of this `System.Drawing.Rectangle` to a human-readable string.</summary>
  /// <returns>A string that contains the position, width, and height of this `System.Drawing.Rectangle` structure ¾ for example, {X=20, Y=20, Width=100, Height=50}.</returns>
  public string ToString();

  /// <summary>Converts the specified `System.Drawing.RectangleF` to a `System.Drawing.Rectangle` by truncating the `System.Drawing.RectangleF` values.</summary>
  /// <param name="value">The `System.Drawing.RectangleF` to be converted.</param>
  /// <returns>The truncated value of the `System.Drawing.Rectangle`.</returns>
  public static Rectangle Truncate(RectangleF value);

  /// <summary>Gets a `System.Drawing.Rectangle` structure that contains the union of two `System.Drawing.Rectangle` structures.</summary>
  /// <param name="a">A rectangle to union.</param>
  /// <param name="b">A rectangle to union.</param>
  /// <returns>A `System.Drawing.Rectangle` structure that bounds the union of the two `System.Drawing.Rectangle` structures.</returns>
  public static Rectangle Union(Rectangle a, Rectangle b);
}
