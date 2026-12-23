using System.Numerics;

/// <summary>Represents a 3x2 matrix.</summary>
public struct Matrix3x2 {

  /// <summary>The first element of the first row.</summary>
  public float M11;

  /// <summary>The second element of the first row.</summary>
  public float M12;

  /// <summary>The first element of the second row.</summary>
  public float M21;

  /// <summary>The second element of the second row.</summary>
  public float M22;

  /// <summary>The first element of the third row.</summary>
  public float M31;

  /// <summary>The second element of the third row.</summary>
  public float M32;

  /// <summary>Gets the multiplicative identity matrix.</summary>
  /// <returns>The multiplicative identify matrix.</returns>
  public static Matrix3x2 Identity { get; }

  /// <summary>Indicates whether the current matrix is the identity matrix.</summary>
  /// <returns>`true` if the current matrix is the identity matrix; otherwise, `false`.</returns>
  public bool IsIdentity { get; }

  /// <summary>Gets or sets the translation component of this matrix.</summary>
  /// <returns>The translation component of the current instance.</returns>
  public Vector2 Translation { get; set; }

  /// <summary>Gets or sets the first row of the matrix.</summary>
  public Vector2 X { get; set; }

  /// <summary>Gets or sets the second row of the matrix.</summary>
  public Vector2 Y { get; set; }

  /// <summary>Gets or sets the third row of the matrix.</summary>
  public Vector2 Z { get; set; }

  /// <summary>Gets or sets the row at the specified index.</summary>
  /// <param name="row">The index of the row to get or set.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`row` was less than zero or greater than or equal to the number of rows (`3`).</exception>
  /// <returns>The row at index: [`row`].</returns>
  public Vector2 Item { get; set; }

  /// <summary>Gets or sets the element at the specified indices.</summary>
  /// <param name="row">The index of the row containing the element to get or set.</param>
  /// <param name="column">The index of the column containing the element to get or set.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`row` was less than zero or greater than the number of rows. -or- `column` was less than zero or greater than the number of columns.</exception>
  /// <returns>The element at [`row`][`column`].</returns>
  public float Item { get; set; }

  /// <summary>Creates a 3x2 matrix from the specified components.</summary>
  /// <param name="m11">The value to assign to the first element in the first row.</param>
  /// <param name="m12">The value to assign to the second element in the first row.</param>
  /// <param name="m21">The value to assign to the first element in the second row.</param>
  /// <param name="m22">The value to assign to the second element in the second row.</param>
  /// <param name="m31">The value to assign to the first element in the third row.</param>
  /// <param name="m32">The value to assign to the second element in the third row.</param>
  public Matrix3x2(float m11, float m12, float m21, float m22, float m31, float m32);

  /// <summary>Adds each element in one matrix with its corresponding element in a second matrix.</summary>
  /// <param name="value1">The first matrix.</param>
  /// <param name="value2">The second matrix.</param>
  /// <returns>The matrix that contains the summed values of `value1` and `value2`.</returns>
  public static Matrix3x2 Add(Matrix3x2 value1, Matrix3x2 value2);

  /// <summary>Creates a `System.Numerics.Matrix3x2` whose six elements are set to the specified value.</summary>
  /// <param name="value">The value to assign to all six elements.</param>
  /// <returns>A `System.Numerics.Matrix3x2` whose six elements are set to `value`.</returns>
  public static Matrix3x2 Create(float value);

  /// <summary>Creates a `System.Numerics.Matrix3x2` whose three rows are set to the specified value.</summary>
  /// <param name="value">The value to assign to all three rows.</param>
  /// <returns>A `System.Numerics.Matrix3x2` whose three rows are set to `value`.</returns>
  public static Matrix3x2 Create(Vector2 value);

  /// <summary>Creates a `System.Numerics.Matrix3x2` from the specified rows.</summary>
  /// <param name="x">The value to assign to `System.Numerics.Matrix3x2.X`.</param>
  /// <param name="y">The value to assign to `System.Numerics.Matrix3x2.Y`.</param>
  /// <param name="z">The value to assign to `System.Numerics.Matrix3x2.Z`.</param>
  /// <returns>A `System.Numerics.Matrix3x2` whose rows are set to the specified values.</returns>
  public static Matrix3x2 Create(Vector2 x, Vector2 y, Vector2 z);

  /// <summary>Creates a `System.Numerics.Matrix3x2` from the specified elements.</summary>
  /// <param name="m11">The value to assign to `System.Numerics.Matrix3x2.M11`.</param>
  /// <param name="m12">The value to assign to `System.Numerics.Matrix3x2.M12`.</param>
  /// <param name="m21">The value to assign to `System.Numerics.Matrix3x2.M21`.</param>
  /// <param name="m22">The value to assign to `System.Numerics.Matrix3x2.M22`.</param>
  /// <param name="m31">The value to assign to `System.Numerics.Matrix3x2.M31`.</param>
  /// <param name="m32">The value to assign to `System.Numerics.Matrix3x2.M32`.</param>
  /// <returns>A `System.Numerics.Matrix3x2` whose elements are set to the specified values.</returns>
  public static Matrix3x2 Create(float m11, float m12, float m21, float m22, float m31, float m32);

  /// <summary>Creates a rotation matrix using the given rotation in radians.</summary>
  /// <param name="radians">The amount of rotation, in radians.</param>
  /// <returns>The rotation matrix.</returns>
  public static Matrix3x2 CreateRotation(float radians);

  /// <summary>Creates a rotation matrix using the specified rotation in radians and a center point.</summary>
  /// <param name="radians">The amount of rotation, in radians.</param>
  /// <param name="centerPoint">The center point.</param>
  /// <returns>The rotation matrix.</returns>
  public static Matrix3x2 CreateRotation(float radians, Vector2 centerPoint);

  /// <summary>Creates a scaling matrix from the specified vector scale.</summary>
  /// <param name="scales">The scale to use.</param>
  /// <returns>The scaling matrix.</returns>
  public static Matrix3x2 CreateScale(Vector2 scales);

  /// <summary>Creates a scaling matrix from the specified vector scale with an offset from the specified center point.</summary>
  /// <param name="scales">The scale to use.</param>
  /// <param name="centerPoint">The center offset.</param>
  /// <returns>The scaling matrix.</returns>
  public static Matrix3x2 CreateScale(Vector2 scales, Vector2 centerPoint);

  /// <summary>Creates a scaling matrix that scales uniformly with the given scale.</summary>
  /// <param name="scale">The uniform scale to use.</param>
  /// <returns>The scaling matrix.</returns>
  public static Matrix3x2 CreateScale(float scale);

  /// <summary>Creates a scaling matrix that scales uniformly with the specified scale with an offset from the specified center.</summary>
  /// <param name="scale">The uniform scale to use.</param>
  /// <param name="centerPoint">The center offset.</param>
  /// <returns>The scaling matrix.</returns>
  public static Matrix3x2 CreateScale(float scale, Vector2 centerPoint);

  /// <summary>Creates a scaling matrix from the specified X and Y components.</summary>
  /// <param name="xScale">The value to scale by on the X axis.</param>
  /// <param name="yScale">The value to scale by on the Y axis.</param>
  /// <returns>The scaling matrix.</returns>
  public static Matrix3x2 CreateScale(float xScale, float yScale);

  /// <summary>Creates a scaling matrix that is offset by a given center point.</summary>
  /// <param name="xScale">The value to scale by on the X axis.</param>
  /// <param name="yScale">The value to scale by on the Y axis.</param>
  /// <param name="centerPoint">The center point.</param>
  /// <returns>The scaling matrix.</returns>
  public static Matrix3x2 CreateScale(float xScale, float yScale, Vector2 centerPoint);

  /// <summary>Creates a skew matrix from the specified angles in radians.</summary>
  /// <param name="radiansX">The X angle, in radians.</param>
  /// <param name="radiansY">The Y angle, in radians.</param>
  /// <returns>The skew matrix.</returns>
  public static Matrix3x2 CreateSkew(float radiansX, float radiansY);

  /// <summary>Creates a skew matrix from the specified angles in radians and a center point.</summary>
  /// <param name="radiansX">The X angle, in radians.</param>
  /// <param name="radiansY">The Y angle, in radians.</param>
  /// <param name="centerPoint">The center point.</param>
  /// <returns>The skew matrix.</returns>
  public static Matrix3x2 CreateSkew(float radiansX, float radiansY, Vector2 centerPoint);

  /// <summary>Creates a translation matrix from the specified 2-dimensional vector.</summary>
  /// <param name="position">The translation position.</param>
  /// <returns>The translation matrix.</returns>
  public static Matrix3x2 CreateTranslation(Vector2 position);

  /// <summary>Creates a translation matrix from the specified X and Y components.</summary>
  /// <param name="xPosition">The X position.</param>
  /// <param name="yPosition">The Y position.</param>
  /// <returns>The translation matrix.</returns>
  public static Matrix3x2 CreateTranslation(float xPosition, float yPosition);

  /// <summary>Returns a value that indicates whether this instance and another 3x2 matrix are equal.</summary>
  /// <param name="other">The other matrix.</param>
  /// <returns>`true` if the two matrices are equal; otherwise, `false`.</returns>
  public bool Equals(Matrix3x2 other);

  /// <summary>Returns a value that indicates whether this instance and a specified object are equal.</summary>
  /// <param name="obj">The object to compare with the current instance.</param>
  /// <returns>`true` if the current instance and `obj` are equal; otherwise, `false`. If `obj` is `null`, the method returns `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Calculates the determinant for this matrix.</summary>
  /// <returns>The determinant.</returns>
  public float GetDeterminant();

  /// <summary>Gets the element at the specified row and column.</summary>
  /// <param name="row">The index of the row containing the element to get.</param>
  /// <param name="column">The index of the column containing the element to get.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`row` was less than zero or greater than or equal to the number of rows (`3`). -or- `column` was less than zero or greater than or equal to the number of columns (`2`).</exception>
  /// <returns>The element at index: [`row`, `column`].</returns>
  public float GetElement(int row, int column);

  /// <summary>Gets or sets the row at the specified index.</summary>
  /// <param name="index">The index of the row to get.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` was less than zero or greater than or equal to the number of rows (`3`).</exception>
  /// <returns>The row at index: [`index`].</returns>
  public Vector2 GetRow(int index);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>The hash code.</returns>
  public int GetHashCode();

  /// <summary>Inverts the specified matrix. The return value indicates whether the operation succeeded.</summary>
  /// <param name="matrix">The matrix to invert.</param>
  /// <param name="result">When this method returns, contains the inverted matrix if the operation succeeded.</param>
  /// <returns>`true` if `matrix` was converted successfully; otherwise, `false`.</returns>
  public static bool Invert(Matrix3x2 matrix, out Matrix3x2 result);

  /// <summary>Performs a linear interpolation from one matrix to a second matrix based on a value that specifies the weighting of the second matrix.</summary>
  /// <param name="matrix1">The first matrix.</param>
  /// <param name="matrix2">The second matrix.</param>
  /// <param name="amount">The relative weighting of `matrix2`.</param>
  /// <returns>The interpolated matrix.</returns>
  public static Matrix3x2 Lerp(Matrix3x2 matrix1, Matrix3x2 matrix2, float amount);

  /// <summary>Returns the matrix that results from multiplying two matrices together.</summary>
  /// <param name="value1">The first matrix.</param>
  /// <param name="value2">The second matrix.</param>
  /// <returns>The product matrix.</returns>
  public static Matrix3x2 Multiply(Matrix3x2 value1, Matrix3x2 value2);

  /// <summary>Returns the matrix that results from scaling all the elements of a specified matrix by a scalar factor.</summary>
  /// <param name="value1">The matrix to scale.</param>
  /// <param name="value2">The scaling value to use.</param>
  /// <returns>The scaled matrix.</returns>
  public static Matrix3x2 Multiply(Matrix3x2 value1, float value2);

  /// <summary>Negates the specified matrix by multiplying all its values by -1.</summary>
  /// <param name="value">The matrix to negate.</param>
  /// <returns>The negated matrix.</returns>
  public static Matrix3x2 Negate(Matrix3x2 value);

  /// <summary>Subtracts each element in a second matrix from its corresponding element in a first matrix.</summary>
  /// <param name="value1">The first matrix.</param>
  /// <param name="value2">The second matrix.</param>
  /// <returns>The matrix containing the values that result from subtracting each element in `value2` from its corresponding element in `value1`.</returns>
  public static Matrix3x2 Subtract(Matrix3x2 value1, Matrix3x2 value2);

  /// <summary>Returns a string that represents this matrix.</summary>
  /// <returns>The string representation of this matrix.</returns>
  public string ToString();

  /// <summary>Creates a new `System.Numerics.Matrix3x2` with the element at the specified row and column set to the given value and the remaining elements set to the same value as that in the current matrix.</summary>
  /// <param name="row">The index of the row containing the element to replace.</param>
  /// <param name="column">The index of the column containing the element to replace.</param>
  /// <param name="value">The value to assign to the element at index: [`row`, `column`].</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`row` was less than zero or greater than or equal to the number of rows (`3`). -or- `column` was less than zero or greater than or equal to the number of columns (`2`).</exception>
  /// <returns>A `System.Numerics.Matrix3x2` with the value of the element at index: [`row`, `column`] set to `value` and the remaining elements set to the same value as that in the current matrix.</returns>
  public Matrix3x2 WithElement(int row, int column, float value);

  /// <summary>Creates a new `System.Numerics.Matrix3x2` with the row at the specified index set to the given value and the remaining rows set to the same value as that in the current matrix.</summary>
  /// <param name="index">The index of the row to replace.</param>
  /// <param name="value">The value to assign to the row at index: [`index`].</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` was less than zero or greater than or equal to the number of rows (`3`).</exception>
  /// <returns>A `System.Numerics.Matrix3x2` with the value of the row at index: [`index`] set to `value` and the remaining rows set to the same value as that in the current matrix.</returns>
  public Matrix3x2 WithRow(int index, Vector2 value);
}
