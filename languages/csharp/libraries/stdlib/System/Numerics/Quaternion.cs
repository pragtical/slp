using System.Numerics;

/// <summary>Represents a vector that is used to encode three-dimensional physical rotations.</summary>
public struct Quaternion {

  /// <summary>The X value of the vector component of the quaternion.</summary>
  public float X;

  /// <summary>The Y value of the vector component of the quaternion.</summary>
  public float Y;

  /// <summary>The Z value of the vector component of the quaternion.</summary>
  public float Z;

  /// <summary>The rotation component of the quaternion.</summary>
  public float W;

  /// <summary>Gets a quaternion that represents a zero.</summary>
  /// <returns>A quaternion whose values are `(0, 0, 0, 0)`.</returns>
  public static Quaternion Zero { get; }

  /// <summary>Gets a quaternion that represents no rotation.</summary>
  /// <returns>A quaternion whose values are `(0, 0, 0, 1)`.</returns>
  public static Quaternion Identity { get; }

  /// <summary>Gets or sets the element at the specified index.</summary>
  /// <param name="index">The index of the element to get or set.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` was less than zero or greater than the number of elements.</exception>
  /// <returns>The element at `index`.</returns>
  public float Item { get; set; }

  /// <summary>Gets a value that indicates whether the current instance is the identity quaternion.</summary>
  /// <returns>`true` if the current instance is the identity quaternion; otherwise, `false`.</returns>
  public bool IsIdentity { get; }

  /// <summary>Creates a quaternion from the specified vector and rotation parts.</summary>
  /// <param name="vectorPart">The vector part of the quaternion.</param>
  /// <param name="scalarPart">The rotation part of the quaternion.</param>
  public Quaternion(Vector3 vectorPart, float scalarPart);

  /// <summary>Constructs a quaternion from the specified components.</summary>
  /// <param name="x">The value to assign to the X component of the quaternion.</param>
  /// <param name="y">The value to assign to the Y component of the quaternion.</param>
  /// <param name="z">The value to assign to the Z component of the quaternion.</param>
  /// <param name="w">The value to assign to the W component of the quaternion.</param>
  public Quaternion(float x, float y, float z, float w);

  /// <summary>Adds each element in one quaternion with its corresponding element in a second quaternion.</summary>
  /// <param name="value1">The first quaternion.</param>
  /// <param name="value2">The second quaternion.</param>
  /// <returns>The quaternion that contains the summed values of `value1` and `value2`.</returns>
  public static Quaternion Add(Quaternion value1, Quaternion value2);

  /// <summary>Concatenates two quaternions.</summary>
  /// <param name="value1">The first quaternion rotation in the series.</param>
  /// <param name="value2">The second quaternion rotation in the series.</param>
  /// <returns>A new quaternion representing the concatenation of the `value1` rotation followed by the `value2` rotation.</returns>
  public static Quaternion Concatenate(Quaternion value1, Quaternion value2);

  /// <summary>Returns the conjugate of a specified quaternion.</summary>
  /// <param name="value">The quaternion.</param>
  /// <returns>A new quaternion that is the conjugate of `value`.</returns>
  public static Quaternion Conjugate(Quaternion value);

  /// <summary>Creates a `System.Numerics.Quaternion` from the specified vector and rotation parts.</summary>
  /// <param name="vectorPart">The vector part of the quaternion.</param>
  /// <param name="scalarPart">The rotation part of the quaternion.</param>
  /// <returns>A `System.Numerics.Quaternion` created from the specified vector and rotation parts.</returns>
  public static Quaternion Create(Vector3 vectorPart, float scalarPart);

  /// <summary>Creates a `System.Numerics.Quaternion` from the specified components.</summary>
  /// <param name="x">The value to assign to the X component of the quaternion.</param>
  /// <param name="y">The value to assign to the Y component of the quaternion.</param>
  /// <param name="z">The value to assign to the Z component of the quaternion.</param>
  /// <param name="w">The value to assign to the W component of the quaternion.</param>
  /// <returns>A `System.Numerics.Quaternion` created from the specified components.</returns>
  public static Quaternion Create(float x, float y, float z, float w);

  /// <summary>Creates a quaternion from a unit vector and an angle to rotate around the vector.</summary>
  /// <param name="axis">The unit vector to rotate around.</param>
  /// <param name="angle">The angle, in radians, to rotate around the vector.</param>
  /// <returns>The newly created quaternion.</returns>
  public static Quaternion CreateFromAxisAngle(Vector3 axis, float angle);

  /// <summary>Creates a quaternion from the specified rotation matrix.</summary>
  /// <param name="matrix">The rotation matrix.</param>
  /// <returns>The newly created quaternion.</returns>
  public static Quaternion CreateFromRotationMatrix(Matrix4x4 matrix);

  /// <summary>Creates a new quaternion from the given yaw, pitch, and roll.</summary>
  /// <param name="yaw">The yaw angle, in radians, around the Y axis.</param>
  /// <param name="pitch">The pitch angle, in radians, around the X axis.</param>
  /// <param name="roll">The roll angle, in radians, around the Z axis.</param>
  /// <returns>The resulting quaternion.</returns>
  public static Quaternion CreateFromYawPitchRoll(float yaw, float pitch, float roll);

  /// <summary>Divides one quaternion by a second quaternion.</summary>
  /// <param name="value1">The dividend.</param>
  /// <param name="value2">The divisor.</param>
  /// <returns>The quaternion that results from dividing `value1` by `value2`.</returns>
  public static Quaternion Divide(Quaternion value1, Quaternion value2);

  /// <summary>Calculates the dot product of two quaternions.</summary>
  /// <param name="quaternion1">The first quaternion.</param>
  /// <param name="quaternion2">The second quaternion.</param>
  /// <returns>The dot product.</returns>
  public static float Dot(Quaternion quaternion1, Quaternion quaternion2);

  /// <summary>Returns a value that indicates whether this instance and another quaternion are equal.</summary>
  /// <param name="other">The other quaternion.</param>
  /// <returns>`true` if the two quaternions are equal; otherwise, `false`.</returns>
  public bool Equals(Quaternion other);

  /// <summary>Returns a value that indicates whether this instance and a specified object are equal.</summary>
  /// <param name="obj">The object to compare with the current instance.</param>
  /// <returns>`true` if the current instance and `obj` are equal; otherwise, `false`. If `obj` is `null`, the method returns `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>The hash code.</returns>
  public int GetHashCode();

  /// <summary>Returns the inverse of a quaternion.</summary>
  /// <param name="value">The quaternion.</param>
  /// <returns>The inverted quaternion.</returns>
  public static Quaternion Inverse(Quaternion value);

  /// <summary>Calculates the length of the quaternion.</summary>
  /// <returns>The computed length of the quaternion.</returns>
  public float Length();

  /// <summary>Calculates the squared length of the quaternion.</summary>
  /// <returns>The length squared of the quaternion.</returns>
  public float LengthSquared();

  /// <summary>Performs a linear interpolation between two quaternions based on a value that specifies the weighting of the second quaternion.</summary>
  /// <param name="quaternion1">The first quaternion.</param>
  /// <param name="quaternion2">The second quaternion.</param>
  /// <param name="amount">The relative weight of `quaternion2` in the interpolation.</param>
  /// <returns>The interpolated quaternion.</returns>
  public static Quaternion Lerp(Quaternion quaternion1, Quaternion quaternion2, float amount);

  /// <summary>Returns the quaternion that results from multiplying two quaternions together.</summary>
  /// <param name="value1">The first quaternion.</param>
  /// <param name="value2">The second quaternion.</param>
  /// <returns>The product quaternion.</returns>
  public static Quaternion Multiply(Quaternion value1, Quaternion value2);

  /// <summary>Returns the quaternion that results from scaling all the components of a specified quaternion by a scalar factor.</summary>
  /// <param name="value1">The source quaternion.</param>
  /// <param name="value2">The scalar value.</param>
  /// <returns>The scaled quaternion.</returns>
  public static Quaternion Multiply(Quaternion value1, float value2);

  /// <summary>Reverses the sign of each component of the quaternion.</summary>
  /// <param name="value">The quaternion to negate.</param>
  /// <returns>The negated quaternion.</returns>
  public static Quaternion Negate(Quaternion value);

  /// <summary>Divides each component of a specified `System.Numerics.Quaternion` by its length.</summary>
  /// <param name="value">The quaternion to normalize.</param>
  /// <returns>The normalized quaternion.</returns>
  public static Quaternion Normalize(Quaternion value);

  /// <summary>Interpolates between two quaternions, using spherical linear interpolation.</summary>
  /// <param name="quaternion1">The first quaternion.</param>
  /// <param name="quaternion2">The second quaternion.</param>
  /// <param name="amount">The relative weight of the second quaternion in the interpolation.</param>
  /// <returns>The interpolated quaternion.</returns>
  public static Quaternion Slerp(Quaternion quaternion1, Quaternion quaternion2, float amount);

  /// <summary>Subtracts each element in a second quaternion from its corresponding element in a first quaternion.</summary>
  /// <param name="value1">The first quaternion.</param>
  /// <param name="value2">The second quaternion.</param>
  /// <returns>The quaternion containing the values that result from subtracting each element in `value2` from its corresponding element in `value1`.</returns>
  public static Quaternion Subtract(Quaternion value1, Quaternion value2);

  /// <summary>Returns a string that represents this quaternion.</summary>
  /// <returns>The string representation of this quaternion.</returns>
  public string ToString();
}
