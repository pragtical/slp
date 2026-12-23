using System.Numerics;

/// <summary>Represents a plane in three-dimensional space.</summary>
public struct Plane {

  /// <summary>The normal vector of the plane.</summary>
  public Vector3 Normal;

  /// <summary>The distance of the plane along its normal from the origin.</summary>
  public float D;

  /// <summary>Creates a `System.Numerics.Plane` object from a specified four-dimensional vector.</summary>
  /// <param name="value">A vector whose first three elements describe the normal vector, and whose `System.Numerics.Vector4.W` defines the distance along that normal from the origin.</param>
  public Plane(Vector4 value);

  /// <summary>Creates a `System.Numerics.Plane` object from a specified normal and the distance along the normal from the origin.</summary>
  /// <param name="normal">The plane's normal vector.</param>
  /// <param name="d">The plane's distance from the origin along its normal vector.</param>
  public Plane(Vector3 normal, float d);

  /// <summary>Creates a `System.Numerics.Plane` object from the X, Y, and Z components of its normal, and its distance from the origin on that normal.</summary>
  /// <param name="x">The X component of the normal.</param>
  /// <param name="y">The Y component of the normal.</param>
  /// <param name="z">The Z component of the normal.</param>
  /// <param name="d">The distance of the plane along its normal from the origin.</param>
  public Plane(float x, float y, float z, float d);

  /// <summary>Creates a `System.Numerics.Plane` from a specified four-dimensional vector.</summary>
  /// <param name="value">A vector whose first three elements describe the normal vector, and whose `System.Numerics.Vector4.W` defines the distance along that normal from the origin.</param>
  public static Plane Create(Vector4 value);

  /// <summary>Creates a `System.Numerics.Plane` from a specified normal and the distance along the normal from the origin.</summary>
  /// <param name="normal">The plane's normal vector.</param>
  /// <param name="d">The plane's distance from the origin along its normal vector.</param>
  /// <returns>A `System.Numerics.Plane` created from a specified normal and the distance along the normal from the origin.</returns>
  public static Plane Create(Vector3 normal, float d);

  /// <summary>Creates a `System.Numerics.Plane` from the X, Y, and Z components of its normal, and its distance from the origin on that normal.</summary>
  /// <param name="x">The X component of the normal.</param>
  /// <param name="y">The Y component of the normal.</param>
  /// <param name="z">The Z component of the normal.</param>
  /// <param name="d">The distance of the plane along its normal from the origin.</param>
  /// <returns>A `System.Numerics.Plane` created from the X, Y, and Z components of its normal, and its distance from the origin on that normal.</returns>
  public static Plane Create(float x, float y, float z, float d);

  /// <summary>Creates a `System.Numerics.Plane` object that contains three specified points.</summary>
  /// <param name="point1">The first point defining the plane.</param>
  /// <param name="point2">The second point defining the plane.</param>
  /// <param name="point3">The third point defining the plane.</param>
  /// <returns>The plane containing the three points.</returns>
  public static Plane CreateFromVertices(Vector3 point1, Vector3 point2, Vector3 point3);

  /// <summary>Calculates the dot product of a plane and a 4-dimensional vector.</summary>
  /// <param name="plane">The plane.</param>
  /// <param name="value">The four-dimensional vector.</param>
  /// <returns>The dot product.</returns>
  public static float Dot(Plane plane, Vector4 value);

  /// <summary>Returns the dot product of a specified three-dimensional vector and the normal vector of this plane plus the distance (`System.Numerics.Plane.D`) value of the plane.</summary>
  /// <param name="plane">The plane.</param>
  /// <param name="value">The 3-dimensional vector.</param>
  /// <returns>The dot product.</returns>
  public static float DotCoordinate(Plane plane, Vector3 value);

  /// <summary>Returns the dot product of a specified three-dimensional vector and the `System.Numerics.Plane.Normal` vector of this plane.</summary>
  /// <param name="plane">The plane.</param>
  /// <param name="value">The three-dimensional vector.</param>
  /// <returns>The dot product.</returns>
  public static float DotNormal(Plane plane, Vector3 value);

  /// <summary>Returns a value that indicates whether this instance and another plane object are equal.</summary>
  /// <param name="other">The other plane.</param>
  /// <returns>`true` if the two planes are equal; otherwise, `false`.</returns>
  public bool Equals(Plane other);

  /// <summary>Returns a value that indicates whether this instance and a specified object are equal.</summary>
  /// <param name="obj">The object to compare with the current instance.</param>
  /// <returns>`true` if the current instance and `obj` are equal; otherwise, `false`. If `obj` is `null`, the method returns `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>The hash code.</returns>
  public int GetHashCode();

  /// <summary>Creates a new `System.Numerics.Plane` object whose normal vector is the source plane's normal vector normalized.</summary>
  /// <param name="value">The source plane.</param>
  /// <returns>The normalized plane.</returns>
  public static Plane Normalize(Plane value);

  /// <summary>Returns the string representation of this plane object.</summary>
  /// <returns>A string that represents this `System.Numerics.Plane` object.</returns>
  public string ToString();

  /// <summary>Transforms a normalized plane by a 4x4 matrix.</summary>
  /// <param name="plane">The normalized plane to transform.</param>
  /// <param name="matrix">The transformation matrix to apply to `plane`.</param>
  /// <returns>The transformed plane.</returns>
  public static Plane Transform(Plane plane, Matrix4x4 matrix);

  /// <summary>Transforms a normalized plane by a Quaternion rotation.</summary>
  /// <param name="plane">The normalized plane to transform.</param>
  /// <param name="rotation">The Quaternion rotation to apply to the plane.</param>
  /// <returns>A new plane that results from applying the Quaternion rotation.</returns>
  public static Plane Transform(Plane plane, Quaternion rotation);
}
