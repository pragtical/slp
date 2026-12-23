using System.Numerics;

/// <summary>Represents a 4x4 matrix.</summary>
public struct Matrix4x4 {

  /// <summary>The first element of the first row.</summary>
  public float M11;

  /// <summary>The second element of the first row.</summary>
  public float M12;

  /// <summary>The third element of the first row.</summary>
  public float M13;

  /// <summary>The fourth element of the first row.</summary>
  public float M14;

  /// <summary>The first element of the second row.</summary>
  public float M21;

  /// <summary>The second element of the second row.</summary>
  public float M22;

  /// <summary>The third element of the second row.</summary>
  public float M23;

  /// <summary>The fourth element of the second row.</summary>
  public float M24;

  /// <summary>The first element of the third row.</summary>
  public float M31;

  /// <summary>The second element of the third row.</summary>
  public float M32;

  /// <summary>The third element of the third row.</summary>
  public float M33;

  /// <summary>The fourth element of the third row.</summary>
  public float M34;

  /// <summary>The first element of the fourth row.</summary>
  public float M41;

  /// <summary>The second element of the fourth row.</summary>
  public float M42;

  /// <summary>The third element of the fourth row.</summary>
  public float M43;

  /// <summary>The fourth element of the fourth row.</summary>
  public float M44;

  /// <summary>Gets the multiplicative identity matrix.</summary>
  /// <returns>Gets the multiplicative identity matrix.</returns>
  public static Matrix4x4 Identity { get; }

  /// <summary>Indicates whether the current matrix is the identity matrix.</summary>
  /// <returns>`true` if the current matrix is the identity matrix; otherwise, `false`.</returns>
  public bool IsIdentity { get; }

  /// <summary>Gets or sets the translation component of this matrix.</summary>
  /// <returns>The translation component of the current instance.</returns>
  public Vector3 Translation { get; set; }

  /// <summary>Gets or sets the first row of the matrix.</summary>
  public Vector4 X { get; set; }

  /// <summary>Gets or sets the second row of the matrix.</summary>
  public Vector4 Y { get; set; }

  /// <summary>Gets or sets the third row of the matrix.</summary>
  public Vector4 Z { get; set; }

  /// <summary>Gets or sets the fourth row of the matrix.</summary>
  public Vector4 W { get; set; }

  /// <summary>Gets or sets the row at the specified index.</summary>
  /// <param name="row">The index of the row to get or set.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`row` was less than zero or greater than or equal to the number of rows (`4`).</exception>
  /// <returns>The row that at index: [`row`].</returns>
  public Vector4 Item { get; set; }

  /// <summary>Gets or sets the element at the specified indices.</summary>
  /// <param name="row">The index of the row containing the element to get or set.</param>
  /// <param name="column">The index of the column containing the element to get or set.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`row` was less than zero or greater than the number of rows. -or- `column` was less than zero or greater than the number of columns.</exception>
  /// <returns>The element at [`row`][`column`].</returns>
  public float Item { get; set; }

  /// <summary>Creates a `System.Numerics.Matrix4x4` object from a specified `System.Numerics.Matrix3x2` object.</summary>
  /// <param name="value">A 3x2 matrix.</param>
  public Matrix4x4(Matrix3x2 value);

  /// <summary>Creates a 4x4 matrix from the specified components.</summary>
  /// <param name="m11">The value to assign to the first element in the first row.</param>
  /// <param name="m12">The value to assign to the second element in the first row.</param>
  /// <param name="m13">The value to assign to the third element in the first row.</param>
  /// <param name="m14">The value to assign to the fourth element in the first row.</param>
  /// <param name="m21">The value to assign to the first element in the second row.</param>
  /// <param name="m22">The value to assign to the second element in the second row.</param>
  /// <param name="m23">The value to assign to the third element in the second row.</param>
  /// <param name="m24">The value to assign to the fourth element in the second row.</param>
  /// <param name="m31">The value to assign to the first element in the third row.</param>
  /// <param name="m32">The value to assign to the second element in the third row.</param>
  /// <param name="m33">The value to assign to the third element in the third row.</param>
  /// <param name="m34">The value to assign to the fourth element in the third row.</param>
  /// <param name="m41">The value to assign to the first element in the fourth row.</param>
  /// <param name="m42">The value to assign to the second element in the fourth row.</param>
  /// <param name="m43">The value to assign to the third element in the fourth row.</param>
  /// <param name="m44">The value to assign to the fourth element in the fourth row.</param>
  public Matrix4x4(float m11, float m12, float m13, float m14, float m21, float m22, float m23, float m24, float m31, float m32, float m33, float m34, float m41, float m42, float m43, float m44);

  /// <summary>Adds each element in one matrix with its corresponding element in a second matrix.</summary>
  /// <param name="value1">The first matrix.</param>
  /// <param name="value2">The second matrix.</param>
  /// <returns>The matrix that contains the summed values of `value1` and `value2`.</returns>
  public static Matrix4x4 Add(Matrix4x4 value1, Matrix4x4 value2);

  /// <summary>Creates a `System.Numerics.Matrix4x4` whose 16 elements are set to the specified value.</summary>
  /// <param name="value">The value to assign to all 16 elements.</param>
  /// <returns>A `System.Numerics.Matrix4x4` whose 16 elements are set to `value`.</returns>
  public static Matrix4x4 Create(float value);

  /// <summary>Creates a `System.Numerics.Matrix4x4` from the specified `System.Numerics.Matrix3x2`.</summary>
  /// <param name="value">The `System.Numerics.Matrix3x2` to assign to the first two elements of `System.Numerics.Matrix4x4.X`, `System.Numerics.Matrix4x4.Y`, and `System.Numerics.Matrix4x4.W`.</param>
  /// <returns>A `System.Numerics.Matrix4x4` that was initialized using the elements from `value`.</returns>
  public static Matrix4x4 Create(Matrix3x2 value);

  /// <summary>Creates a `System.Numerics.Matrix4x4` whose four rows are set to the specified value.</summary>
  /// <param name="value">The value to assign to all four rows.</param>
  /// <returns>A `System.Numerics.Matrix4x4` whose four rows are set to `value`.</returns>
  public static Matrix4x4 Create(Vector4 value);

  /// <summary>Creates a `System.Numerics.Matrix4x4` from the specified rows.</summary>
  /// <param name="x">The value to assign to `System.Numerics.Matrix4x4.X`.</param>
  /// <param name="y">The value to assign to `System.Numerics.Matrix4x4.Y`.</param>
  /// <param name="z">The value to assign to `System.Numerics.Matrix4x4.Z`.</param>
  /// <param name="w">The value to assign to `System.Numerics.Matrix4x4.W`.</param>
  /// <returns>A `System.Numerics.Matrix4x4` whose rows are set to the specified values.</returns>
  public static Matrix4x4 Create(Vector4 x, Vector4 y, Vector4 z, Vector4 w);

  /// <summary>Creates a `System.Numerics.Matrix3x2` from the specified elements.</summary>
  /// <param name="m11">The value to assign to `System.Numerics.Matrix4x4.M11`.</param>
  /// <param name="m12">The value to assign to `System.Numerics.Matrix4x4.M12`.</param>
  /// <param name="m13">The value to assign to `System.Numerics.Matrix4x4.M13`.</param>
  /// <param name="m14">The value to assign to `System.Numerics.Matrix4x4.M14`.</param>
  /// <param name="m21">The value to assign to `System.Numerics.Matrix4x4.M21`.</param>
  /// <param name="m22">The value to assign to `System.Numerics.Matrix4x4.M22`.</param>
  /// <param name="m23">The value to assign to `System.Numerics.Matrix4x4.M23`.</param>
  /// <param name="m24">The value to assign to `System.Numerics.Matrix4x4.M24`.</param>
  /// <param name="m31">The value to assign to `System.Numerics.Matrix4x4.M31`.</param>
  /// <param name="m32">The value to assign to `System.Numerics.Matrix4x4.M32`.</param>
  /// <param name="m33">The value to assign to `System.Numerics.Matrix4x4.M33`.</param>
  /// <param name="m34">The value to assign to `System.Numerics.Matrix4x4.M34`.</param>
  /// <param name="m41">The value to assign to `System.Numerics.Matrix4x4.M41`.</param>
  /// <param name="m42">The value to assign to `System.Numerics.Matrix4x4.M42`.</param>
  /// <param name="m43">The value to assign to `System.Numerics.Matrix4x4.M43`.</param>
  /// <param name="m44">The value to assign to `System.Numerics.Matrix4x4.M44`.</param>
  /// <returns>A `System.Numerics.Matrix4x4` whose elements are set to the specified values.</returns>
  public static Matrix4x4 Create(float m11, float m12, float m13, float m14, float m21, float m22, float m23, float m24, float m31, float m32, float m33, float m34, float m41, float m42, float m43, float m44);

  /// <summary>Creates a spherical billboard that rotates around a specified object position.</summary>
  /// <param name="objectPosition">The position of the object that the billboard will rotate around.</param>
  /// <param name="cameraPosition">The position of the camera.</param>
  /// <param name="cameraUpVector">The up vector of the camera.</param>
  /// <param name="cameraForwardVector">The forward vector of the camera.</param>
  /// <returns>The created billboard.</returns>
  public static Matrix4x4 CreateBillboard(Vector3 objectPosition, Vector3 cameraPosition, Vector3 cameraUpVector, Vector3 cameraForwardVector);

  /// <summary>Creates a left-handed spherical billboard matrix that rotates around a specified object position.</summary>
  /// <param name="objectPosition">The position of the object that the billboard will rotate around.</param>
  /// <param name="cameraPosition">The position of the camera.</param>
  /// <param name="cameraUpVector">The up vector of the camera.</param>
  /// <param name="cameraForwardVector">The forward vector of the camera.</param>
  /// <returns>The created billboard.</returns>
  public static Matrix4x4 CreateBillboardLeftHanded(Vector3 objectPosition, Vector3 cameraPosition, Vector3 cameraUpVector, Vector3 cameraForwardVector);

  /// <summary>Creates a cylindrical billboard that rotates around a specified axis.</summary>
  /// <param name="objectPosition">The position of the object that the billboard will rotate around.</param>
  /// <param name="cameraPosition">The position of the camera.</param>
  /// <param name="rotateAxis">The axis to rotate the billboard around.</param>
  /// <param name="cameraForwardVector">The forward vector of the camera.</param>
  /// <param name="objectForwardVector">The forward vector of the object.</param>
  /// <returns>The billboard matrix.</returns>
  public static Matrix4x4 CreateConstrainedBillboard(Vector3 objectPosition, Vector3 cameraPosition, Vector3 rotateAxis, Vector3 cameraForwardVector, Vector3 objectForwardVector);

  /// <summary>Creates a left-handed cylindrical billboard matrix that rotates around a specified axis.</summary>
  /// <param name="objectPosition">The position of the object that the billboard will rotate around.</param>
  /// <param name="cameraPosition">The position of the camera.</param>
  /// <param name="rotateAxis">The axis to rotate the billboard around.</param>
  /// <param name="cameraForwardVector">The forward vector of the camera.</param>
  /// <param name="objectForwardVector">The forward vector of the object.</param>
  /// <returns>The billboard matrix.</returns>
  public static Matrix4x4 CreateConstrainedBillboardLeftHanded(Vector3 objectPosition, Vector3 cameraPosition, Vector3 rotateAxis, Vector3 cameraForwardVector, Vector3 objectForwardVector);

  /// <summary>Creates a matrix that rotates around an arbitrary vector.</summary>
  /// <param name="axis">The axis to rotate around.</param>
  /// <param name="angle">The angle to rotate around `axis`, in radians.</param>
  /// <returns>The rotation matrix.</returns>
  public static Matrix4x4 CreateFromAxisAngle(Vector3 axis, float angle);

  /// <summary>Creates a rotation matrix from the specified Quaternion rotation value.</summary>
  /// <param name="quaternion">The source Quaternion.</param>
  /// <returns>The rotation matrix.</returns>
  public static Matrix4x4 CreateFromQuaternion(Quaternion quaternion);

  /// <summary>Creates a rotation matrix from the specified yaw, pitch, and roll.</summary>
  /// <param name="yaw">The angle of rotation, in radians, around the Y axis.</param>
  /// <param name="pitch">The angle of rotation, in radians, around the X axis.</param>
  /// <param name="roll">The angle of rotation, in radians, around the Z axis.</param>
  /// <returns>The rotation matrix.</returns>
  public static Matrix4x4 CreateFromYawPitchRoll(float yaw, float pitch, float roll);

  /// <summary>Creates a view matrix.</summary>
  /// <param name="cameraPosition">The position of the camera.</param>
  /// <param name="cameraTarget">The target towards which the camera is pointing.</param>
  /// <param name="cameraUpVector">The direction that is "up" from the camera's point of view.</param>
  /// <returns>The view matrix.</returns>
  public static Matrix4x4 CreateLookAt(Vector3 cameraPosition, Vector3 cameraTarget, Vector3 cameraUpVector);

  /// <summary>Creates a left-handed view matrix.</summary>
  /// <param name="cameraPosition">The position of the camera.</param>
  /// <param name="cameraTarget">The target towards which the camera is pointing.</param>
  /// <param name="cameraUpVector">The direction that is "up" from the camera's point of view.</param>
  /// <returns>The left-handed view matrix.</returns>
  public static Matrix4x4 CreateLookAtLeftHanded(Vector3 cameraPosition, Vector3 cameraTarget, Vector3 cameraUpVector);

  /// <summary>Creates a right-handed view matrix.</summary>
  /// <param name="cameraPosition">The position of the camera.</param>
  /// <param name="cameraDirection">The direction in which the camera is pointing.</param>
  /// <param name="cameraUpVector">The direction that is "up" from the camera's point of view.</param>
  /// <returns>The right-handed view matrix.</returns>
  public static Matrix4x4 CreateLookTo(Vector3 cameraPosition, Vector3 cameraDirection, Vector3 cameraUpVector);

  /// <summary>Creates a left-handed view matrix.</summary>
  /// <param name="cameraPosition">The position of the camera.</param>
  /// <param name="cameraDirection">The direction in which the camera is pointing.</param>
  /// <param name="cameraUpVector">The direction that is "up" from the camera's point of view.</param>
  /// <returns>The left-handed view matrix.</returns>
  public static Matrix4x4 CreateLookToLeftHanded(Vector3 cameraPosition, Vector3 cameraDirection, Vector3 cameraUpVector);

  /// <summary>Creates an orthographic perspective matrix from the given view volume dimensions.</summary>
  /// <param name="width">The width of the view volume.</param>
  /// <param name="height">The height of the view volume.</param>
  /// <param name="zNearPlane">The minimum Z-value of the view volume.</param>
  /// <param name="zFarPlane">The maximum Z-value of the view volume.</param>
  /// <returns>The orthographic projection matrix.</returns>
  public static Matrix4x4 CreateOrthographic(float width, float height, float zNearPlane, float zFarPlane);

  /// <summary>Creates a left-handed orthographic perspective matrix from the given view volume dimensions.</summary>
  /// <param name="width">The width of the view volume.</param>
  /// <param name="height">The height of the view volume.</param>
  /// <param name="zNearPlane">The minimum Z-value of the view volume.</param>
  /// <param name="zFarPlane">The maximum Z-value of the view volume.</param>
  /// <returns>The left-handed orthographic projection matrix.</returns>
  public static Matrix4x4 CreateOrthographicLeftHanded(float width, float height, float zNearPlane, float zFarPlane);

  /// <summary>Creates a customized orthographic projection matrix.</summary>
  /// <param name="left">The minimum X-value of the view volume.</param>
  /// <param name="right">The maximum X-value of the view volume.</param>
  /// <param name="bottom">The minimum Y-value of the view volume.</param>
  /// <param name="top">The maximum Y-value of the view volume.</param>
  /// <param name="zNearPlane">The minimum Z-value of the view volume.</param>
  /// <param name="zFarPlane">The maximum Z-value of the view volume.</param>
  /// <returns>The orthographic projection matrix.</returns>
  public static Matrix4x4 CreateOrthographicOffCenter(float left, float right, float bottom, float top, float zNearPlane, float zFarPlane);

  /// <summary>Creates a left-handed customized orthographic projection matrix.</summary>
  /// <param name="left">The minimum X-value of the view volume.</param>
  /// <param name="right">The maximum X-value of the view volume.</param>
  /// <param name="bottom">The minimum Y-value of the view volume.</param>
  /// <param name="top">The maximum Y-value of the view volume.</param>
  /// <param name="zNearPlane">The minimum Z-value of the view volume.</param>
  /// <param name="zFarPlane">The maximum Z-value of the view volume.</param>
  /// <returns>The left-handed orthographic projection matrix.</returns>
  public static Matrix4x4 CreateOrthographicOffCenterLeftHanded(float left, float right, float bottom, float top, float zNearPlane, float zFarPlane);

  /// <summary>Creates a perspective projection matrix from the given view volume dimensions.</summary>
  /// <param name="width">The width of the view volume at the near view plane.</param>
  /// <param name="height">The height of the view volume at the near view plane.</param>
  /// <param name="nearPlaneDistance">The distance to the near view plane.</param>
  /// <param name="farPlaneDistance">The distance to the far view plane.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`nearPlaneDistance` is less than or equal to zero. -or- `farPlaneDistance` is less than or equal to zero. -or- `nearPlaneDistance` is greater than or equal to `farPlaneDistance`.</exception>
  /// <returns>The perspective projection matrix.</returns>
  public static Matrix4x4 CreatePerspective(float width, float height, float nearPlaneDistance, float farPlaneDistance);

  /// <summary>Creates a left-handed perspective projection matrix from the given view volume dimensions.</summary>
  /// <param name="width">The width of the view volume at the near view plane.</param>
  /// <param name="height">The height of the view volume at the near view plane.</param>
  /// <param name="nearPlaneDistance">The distance to the near view plane.</param>
  /// <param name="farPlaneDistance">The distance to the far view plane.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`nearPlaneDistance` is less than or equal to zero. -or- `farPlaneDistance` is less than or equal to zero. -or- `nearPlaneDistance` is greater than or equal to `farPlaneDistance`.</exception>
  /// <returns>The left-handed perspective projection matrix.</returns>
  public static Matrix4x4 CreatePerspectiveLeftHanded(float width, float height, float nearPlaneDistance, float farPlaneDistance);

  /// <summary>Creates a perspective projection matrix based on a field of view, aspect ratio, and near and far view plane distances.</summary>
  /// <param name="fieldOfView">The field of view in the y direction, in radians.</param>
  /// <param name="aspectRatio">The aspect ratio, defined as view space width divided by height.</param>
  /// <param name="nearPlaneDistance">The distance to the near view plane.</param>
  /// <param name="farPlaneDistance">The distance to the far view plane.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`fieldOfView` is less than or equal to zero. -or- `fieldOfView` is greater than or equal to `System.Math.PI`. `nearPlaneDistance` is less than or equal to zero. -or- `farPlaneDistance` is less than or equal to zero. -or- `nearPlaneDistance` is greater than or equal to `farPlaneDistance`.</exception>
  /// <returns>The perspective projection matrix.</returns>
  public static Matrix4x4 CreatePerspectiveFieldOfView(float fieldOfView, float aspectRatio, float nearPlaneDistance, float farPlaneDistance);

  /// <summary>Creates a left-handed perspective projection matrix based on a field of view, aspect ratio, and near and far view plane distances.</summary>
  /// <param name="fieldOfView">The field of view in the y direction, in radians.</param>
  /// <param name="aspectRatio">The aspect ratio, defined as view space width divided by height.</param>
  /// <param name="nearPlaneDistance">The distance to the near view plane.</param>
  /// <param name="farPlaneDistance">The distance to the far view plane.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`fieldOfView` is less than or equal to zero. -or- `fieldOfView` is greater than or equal to `System.Math.PI`. -or- `nearPlaneDistance` is less than or equal to zero. -or- `farPlaneDistance` is less than or equal to zero. -or- `nearPlaneDistance` is greater than or equal to `farPlaneDistance`.</exception>
  /// <returns>The left-handed perspective projection matrix.</returns>
  public static Matrix4x4 CreatePerspectiveFieldOfViewLeftHanded(float fieldOfView, float aspectRatio, float nearPlaneDistance, float farPlaneDistance);

  /// <summary>Creates a customized perspective projection matrix.</summary>
  /// <param name="left">The minimum x-value of the view volume at the near view plane.</param>
  /// <param name="right">The maximum x-value of the view volume at the near view plane.</param>
  /// <param name="bottom">The minimum y-value of the view volume at the near view plane.</param>
  /// <param name="top">The maximum y-value of the view volume at the near view plane.</param>
  /// <param name="nearPlaneDistance">The distance to the near view plane.</param>
  /// <param name="farPlaneDistance">The distance to the far view plane.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`nearPlaneDistance` is less than or equal to zero. -or- `farPlaneDistance` is less than or equal to zero. -or- `nearPlaneDistance` is greater than or equal to `farPlaneDistance`.</exception>
  /// <returns>The perspective projection matrix.</returns>
  public static Matrix4x4 CreatePerspectiveOffCenter(float left, float right, float bottom, float top, float nearPlaneDistance, float farPlaneDistance);

  /// <summary>Creates a left-handed customized perspective projection matrix.</summary>
  /// <param name="left">The minimum x-value of the view volume at the near view plane.</param>
  /// <param name="right">The maximum x-value of the view volume at the near view plane.</param>
  /// <param name="bottom">The minimum y-value of the view volume at the near view plane.</param>
  /// <param name="top">The maximum y-value of the view volume at the near view plane.</param>
  /// <param name="nearPlaneDistance">The distance to the near view plane.</param>
  /// <param name="farPlaneDistance">The distance to the far view plane.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`nearPlaneDistance` is less than or equal to zero. -or- `farPlaneDistance` is less than or equal to zero. -or- `nearPlaneDistance` is greater than or equal to `farPlaneDistance`.</exception>
  /// <returns>The left-handed perspective projection matrix.</returns>
  public static Matrix4x4 CreatePerspectiveOffCenterLeftHanded(float left, float right, float bottom, float top, float nearPlaneDistance, float farPlaneDistance);

  /// <summary>Creates a matrix that reflects the coordinate system about a specified plane.</summary>
  /// <param name="value">The plane about which to create a reflection.</param>
  /// <returns>A new matrix expressing the reflection.</returns>
  public static Matrix4x4 CreateReflection(Plane value);

  /// <summary>Creates a matrix for rotating points around the X axis.</summary>
  /// <param name="radians">The amount, in radians, by which to rotate around the X axis.</param>
  /// <returns>The rotation matrix.</returns>
  public static Matrix4x4 CreateRotationX(float radians);

  /// <summary>Creates a matrix for rotating points around the X axis from a center point.</summary>
  /// <param name="radians">The amount, in radians, by which to rotate around the X axis.</param>
  /// <param name="centerPoint">The center point.</param>
  /// <returns>The rotation matrix.</returns>
  public static Matrix4x4 CreateRotationX(float radians, Vector3 centerPoint);

  /// <summary>Creates a matrix for rotating points around the Y axis.</summary>
  /// <param name="radians">The amount, in radians, by which to rotate around the Y-axis.</param>
  /// <returns>The rotation matrix.</returns>
  public static Matrix4x4 CreateRotationY(float radians);

  /// <summary>The amount, in radians, by which to rotate around the Y axis from a center point.</summary>
  /// <param name="radians">The amount, in radians, by which to rotate around the Y-axis.</param>
  /// <param name="centerPoint">The center point.</param>
  /// <returns>The rotation matrix.</returns>
  public static Matrix4x4 CreateRotationY(float radians, Vector3 centerPoint);

  /// <summary>Creates a matrix for rotating points around the Z axis.</summary>
  /// <param name="radians">The amount, in radians, by which to rotate around the Z-axis.</param>
  /// <returns>The rotation matrix.</returns>
  public static Matrix4x4 CreateRotationZ(float radians);

  /// <summary>Creates a matrix for rotating points around the Z axis from a center point.</summary>
  /// <param name="radians">The amount, in radians, by which to rotate around the Z-axis.</param>
  /// <param name="centerPoint">The center point.</param>
  /// <returns>The rotation matrix.</returns>
  public static Matrix4x4 CreateRotationZ(float radians, Vector3 centerPoint);

  /// <summary>Creates a scaling matrix from the specified vector scale.</summary>
  /// <param name="scales">The scale to use.</param>
  /// <returns>The scaling matrix.</returns>
  public static Matrix4x4 CreateScale(Vector3 scales);

  /// <summary>Creates a scaling matrix with a center point.</summary>
  /// <param name="scales">The vector that contains the amount to scale on each axis.</param>
  /// <param name="centerPoint">The center point.</param>
  /// <returns>The scaling matrix.</returns>
  public static Matrix4x4 CreateScale(Vector3 scales, Vector3 centerPoint);

  /// <summary>Creates a uniform scaling matrix that scale equally on each axis.</summary>
  /// <param name="scale">The uniform scaling factor.</param>
  /// <returns>The scaling matrix.</returns>
  public static Matrix4x4 CreateScale(float scale);

  /// <summary>Creates a uniform scaling matrix that scales equally on each axis with a center point.</summary>
  /// <param name="scale">The uniform scaling factor.</param>
  /// <param name="centerPoint">The center point.</param>
  /// <returns>The scaling matrix.</returns>
  public static Matrix4x4 CreateScale(float scale, Vector3 centerPoint);

  /// <summary>Creates a scaling matrix from the specified X, Y, and Z components.</summary>
  /// <param name="xScale">The value to scale by on the X axis.</param>
  /// <param name="yScale">The value to scale by on the Y axis.</param>
  /// <param name="zScale">The value to scale by on the Z axis.</param>
  /// <returns>The scaling matrix.</returns>
  public static Matrix4x4 CreateScale(float xScale, float yScale, float zScale);

  /// <summary>Creates a scaling matrix that is offset by a given center point.</summary>
  /// <param name="xScale">The value to scale by on the X axis.</param>
  /// <param name="yScale">The value to scale by on the Y axis.</param>
  /// <param name="zScale">The value to scale by on the Z axis.</param>
  /// <param name="centerPoint">The center point.</param>
  /// <returns>The scaling matrix.</returns>
  public static Matrix4x4 CreateScale(float xScale, float yScale, float zScale, Vector3 centerPoint);

  /// <summary>Creates a matrix that flattens geometry into a specified plane as if casting a shadow from a specified light source.</summary>
  /// <param name="lightDirection">The direction from which the light that will cast the shadow is coming.</param>
  /// <param name="plane">The plane onto which the new matrix should flatten geometry so as to cast a shadow.</param>
  /// <returns>A new matrix that can be used to flatten geometry onto the specified plane from the specified direction.</returns>
  public static Matrix4x4 CreateShadow(Vector3 lightDirection, Plane plane);

  /// <summary>Creates a translation matrix from the specified 3-dimensional vector.</summary>
  /// <param name="position">The amount to translate in each axis.</param>
  /// <returns>The translation matrix.</returns>
  public static Matrix4x4 CreateTranslation(Vector3 position);

  /// <summary>Creates a translation matrix from the specified X, Y, and Z components.</summary>
  /// <param name="xPosition">The amount to translate on the X axis.</param>
  /// <param name="yPosition">The amount to translate on the Y axis.</param>
  /// <param name="zPosition">The amount to translate on the Z axis.</param>
  /// <returns>The translation matrix.</returns>
  public static Matrix4x4 CreateTranslation(float xPosition, float yPosition, float zPosition);

  /// <summary>Creates a right-handed viewport matrix from the specified parameters.</summary>
  /// <param name="x">X coordinate of the viewport upper left corner.</param>
  /// <param name="y">Y coordinate of the viewport upper left corner.</param>
  /// <param name="width">Viewport width.</param>
  /// <param name="height">Viewport height.</param>
  /// <param name="minDepth">Viewport minimum depth.</param>
  /// <param name="maxDepth">Viewport maximum depth.</param>
  /// <returns>The right-handed viewport matrix.</returns>
  public static Matrix4x4 CreateViewport(float x, float y, float width, float height, float minDepth, float maxDepth);

  /// <summary>Creates a left-handed viewport matrix from the specified parameters.</summary>
  /// <param name="x">X coordinate of the viewport upper left corner.</param>
  /// <param name="y">Y coordinate of the viewport upper left corner.</param>
  /// <param name="width">Viewport width.</param>
  /// <param name="height">Viewport height.</param>
  /// <param name="minDepth">Viewport minimum depth.</param>
  /// <param name="maxDepth">Viewport maximum depth.</param>
  /// <returns>The left-handed viewport matrix.</returns>
  public static Matrix4x4 CreateViewportLeftHanded(float x, float y, float width, float height, float minDepth, float maxDepth);

  /// <summary>Creates a world matrix with the specified parameters.</summary>
  /// <param name="position">The position of the object.</param>
  /// <param name="forward">The forward direction of the object.</param>
  /// <param name="up">The upward direction of the object. Its value is usually `[0, 1, 0]`.</param>
  /// <returns>The world matrix.</returns>
  public static Matrix4x4 CreateWorld(Vector3 position, Vector3 forward, Vector3 up);

  /// <summary>Attempts to extract the scale, translation, and rotation components from the given scale, rotation, or translation matrix. The return value indicates whether the operation succeeded.</summary>
  /// <param name="matrix">The source matrix.</param>
  /// <param name="scale">When this method returns, contains the scaling component of the transformation matrix if the operation succeeded.</param>
  /// <param name="rotation">When this method returns, contains the rotation component of the transformation matrix if the operation succeeded.</param>
  /// <param name="translation">When the method returns, contains the translation component of the transformation matrix if the operation succeeded.</param>
  /// <returns>`true` if `matrix` was decomposed successfully; otherwise, `false`.</returns>
  public static bool Decompose(Matrix4x4 matrix, out Vector3 scale, out Quaternion rotation, out Vector3 translation);

  /// <summary>Returns a value that indicates whether this instance and another 4x4 matrix are equal.</summary>
  /// <param name="other">The other matrix.</param>
  /// <returns>`true` if the two matrices are equal; otherwise, `false`.</returns>
  public bool Equals(Matrix4x4 other);

  /// <summary>Returns a value that indicates whether this instance and a specified object are equal.</summary>
  /// <param name="obj">The object to compare with the current instance.</param>
  /// <returns>`true` if the current instance and `obj` are equal; otherwise, `false`. If `obj` is `null`, the method returns `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Calculates the determinant of the current 4x4 matrix.</summary>
  /// <returns>The determinant.</returns>
  public float GetDeterminant();

  /// <summary>Gets the element at the specified row and column.</summary>
  /// <param name="row">The index of the row containing the element to get.</param>
  /// <param name="column">The index of the column containing the element to get.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`row` was less than zero or greater than or equal to the number of rows (`4`). -or- `column` was less than zero or greater than or equal to the number of columns (`4`).</exception>
  /// <returns>The element at index: [`row`, `column`].</returns>
  public float GetElement(int row, int column);

  /// <summary>Gets or sets the row at the specified index.</summary>
  /// <param name="index">The index of the row to get.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` was less than zero or greater than or equal to the number of rows (`4`).</exception>
  /// <returns>The row at index: [`index`].</returns>
  public Vector4 GetRow(int index);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>The hash code.</returns>
  public int GetHashCode();

  /// <summary>Inverts the specified matrix. The return value indicates whether the operation succeeded.</summary>
  /// <param name="matrix">The matrix to invert.</param>
  /// <param name="result">When this method returns, contains the inverted matrix if the operation succeeded.</param>
  /// <returns>`true` if `matrix` was converted successfully; otherwise, `false`.</returns>
  public static bool Invert(Matrix4x4 matrix, out Matrix4x4 result);

  /// <summary>Performs a linear interpolation from one matrix to a second matrix based on a value that specifies the weighting of the second matrix.</summary>
  /// <param name="matrix1">The first matrix.</param>
  /// <param name="matrix2">The second matrix.</param>
  /// <param name="amount">The relative weighting of `matrix2`.</param>
  /// <returns>The interpolated matrix.</returns>
  public static Matrix4x4 Lerp(Matrix4x4 matrix1, Matrix4x4 matrix2, float amount);

  /// <summary>Returns the matrix that results from multiplying two matrices together.</summary>
  /// <param name="value1">The first matrix.</param>
  /// <param name="value2">The second matrix.</param>
  /// <returns>The product matrix.</returns>
  public static Matrix4x4 Multiply(Matrix4x4 value1, Matrix4x4 value2);

  /// <summary>Returns the matrix that results from scaling all the elements of a specified matrix by a scalar factor.</summary>
  /// <param name="value1">The matrix to scale.</param>
  /// <param name="value2">The scaling value to use.</param>
  /// <returns>The scaled matrix.</returns>
  public static Matrix4x4 Multiply(Matrix4x4 value1, float value2);

  /// <summary>Negates the specified matrix by multiplying all its values by -1.</summary>
  /// <param name="value">The matrix to negate.</param>
  /// <returns>The negated matrix.</returns>
  public static Matrix4x4 Negate(Matrix4x4 value);

  /// <summary>Subtracts each element in a second matrix from its corresponding element in a first matrix.</summary>
  /// <param name="value1">The first matrix.</param>
  /// <param name="value2">The second matrix.</param>
  /// <returns>The matrix containing the values that result from subtracting each element in `value2` from its corresponding element in `value1`.</returns>
  public static Matrix4x4 Subtract(Matrix4x4 value1, Matrix4x4 value2);

  /// <summary>Returns a string that represents this matrix.</summary>
  /// <returns>The string representation of this matrix.</returns>
  public string ToString();

  /// <summary>Transforms the specified matrix by applying the specified Quaternion rotation.</summary>
  /// <param name="value">The matrix to transform.</param>
  /// <param name="rotation">The rotation t apply.</param>
  /// <returns>The transformed matrix.</returns>
  public static Matrix4x4 Transform(Matrix4x4 value, Quaternion rotation);

  /// <summary>Transposes the rows and columns of a matrix.</summary>
  /// <param name="matrix">The matrix to transpose.</param>
  /// <returns>The transposed matrix.</returns>
  public static Matrix4x4 Transpose(Matrix4x4 matrix);

  /// <summary>Creates a new `System.Numerics.Matrix4x4` with the element at the specified row and column set to the given value and the remaining elements set to the same value as that in the current matrix.</summary>
  /// <param name="row">The index of the row containing the element to replace.</param>
  /// <param name="column">The index of the column containing the element to replace.</param>
  /// <param name="value">The value to assign to the element at index: [`row`, `column`].</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`row` was less than zero or greater than or equal to the number of rows (`4`). -or- `column` was less than zero or greater than or equal to the number of columns (`4`).</exception>
  /// <returns>A `System.Numerics.Matrix4x4` with the value of the element at index: [`row`, `column`] set to `value` and the remaining elements set to the same value as that in the current matrix.</returns>
  public Matrix4x4 WithElement(int row, int column, float value);

  /// <summary>Creates a new `System.Numerics.Matrix4x4` with the row at the specified index set to the given value and the remaining rows set to the same value as that in the current matrix.</summary>
  /// <param name="index">The index of the row to replace.</param>
  /// <param name="value">The value to assign to the row at index: [`index`].</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` was less than zero or greater than or equal to the number of rows (`4`).</exception>
  /// <returns>A `System.Numerics.Matrix4x4` with the value of the row at index: [`index`] set to `value` and the remaining rows set to the same value as that in the current matrix.</returns>
  public Matrix4x4 WithRow(int index, Vector4 value);
}
