// Use `import gg.m4` for m4 support. The module provides `add`, `blank_v4`, `calc_tr_matrices` and `deg`.
module m4
  // Precision in `gg.m4`, defined as `f32(10e-7)`.
  pub const precision

  // Remove all the raw zeros
  pub fn (s Mat4) clean() Mat4

  // Copy a matrix elements from another matrix
  pub fn (s Mat4) copy(y Mat4)

  // Get a column from a matrix
  pub fn (s Mat4) get_col(col int) Vec4

  // -------------------------------------
  // Set/Get values
  // -------------------------------------
  // Get an element of the matrix using [0..15] indexes, one dimension
  pub fn (s Mat4) get_e(elem_index int) f32

  // Get an element of the matrix using [0..3][0..3] indexes, two dimension
  pub fn (s Mat4) get_f(index_col int, index_row int) f32

  // Get a row from a matrix
  pub fn (s Mat4) get_row(row int) Vec4

  // Get the trace of the matrix
  pub fn (s Mat4) get_trace() Vec4

  // Calculate the inverse of the Matrix
  pub fn (s Mat4) inverse() Mat4

  // Check if two matrix are equal using module precision
  pub fn (s Mat4) is_equal(y Mat4) bool

  // Multiply the all the elements of the matrix by a scalar
  pub fn (s Mat4) mul_scalar(s f32) Mat4

  // Set the column as the input vec4
  pub fn (s Mat4) set_col(col int, v3 Vec4)

  // Set an element of the matrix using [0..15] indexes, one dimension
  pub fn (s Mat4) set_e(index int, value f32)

  // Set an element of the matrix using [0..3][0..3] indexes, two dimension
  pub fn (s Mat4) set_f(index_col int, index_row int, value f32)

  // Set all the matrix elements to value
  pub fn (s Mat4) set_f32(value f32)

  // -------------------------------------
  // Rows/Column access
  // -------------------------------------
  // Set the row as the input vec4
  pub fn (s Mat4) set_row(row int, v3 Vec4)

  // Set the trace of the matrix using a vec4
  pub fn (s Mat4) set_trace(v3 Vec4)

  // String representation of the matrix
  pub fn (s Mat4) str() string

  // Sum all the elements of the matrix
  pub fn (s Mat4) sum_all() f32

  // Swap two columns in the matrix
  pub fn (s Mat4) swap_col(col1 int, col2 int)

  // Swap two rows in the matrix
  pub fn (s Mat4) swap_row(row1 int, row2 int)

  // Get a matrix translated by a vector w
  pub fn (s Mat4) translate(w Vec4) Mat4

  // -------------------------------------
  // Modify data
  // -------------------------------------
  // Transpose the matrix
  pub fn (s Mat4) transpose() Mat4

  // clean returns a new vector, based on `x`, but with all the values < precision, set to 0
  pub fn (s Vec4) clean() Vec4

  // copy sets all elements of `x` to `value`
  pub fn (s Vec4) copy(value f32)

  // inv returns the reciprocal of the vector `x`
  pub fn (s Vec4) inv() Vec4

  // is_equal checks if two vector are equal using the module precision (10e-7)
  pub fn (s Vec4) is_equal(y Vec4) bool

  // mod returns a module of the vector `x`
  pub fn (s Vec4) mod() f32

  // mod3 returns a module of the 3d vector `x`, ignoring the value of its w element
  pub fn (s Vec4) mod3() f32

  // mul_scalar returns the result of multiplying the vector `x`, by the scalar `value`
  pub fn (s Vec4) mul_scalar(value f32) Vec4

  // mul_vec4 returns a vector, where the corresponding `x` and `y` elements are multiplied
  pub fn (s Vec4) mul_vec4(y Vec4) Vec4

  // normalize returns a normalized form of the vector `x`
  pub fn (s Vec4) normalize() Vec4

  // normalize3 returns a normalized form of the vector `x`, where the w element is set to 0
  pub fn (s Vec4) normalize3() Vec4

  // str returns a `string` representation of `Vec4`.
  pub fn (s Vec4) str() string

  // sum returns a sum of all the elements
  pub fn (s Vec4) sum() f32

  // Sum of matrix function
  pub fn add(a Mat4, b Mat4) Mat4

  // blank_v4 returns a vector, where all elements are set to 0, except `w`, which is set to 1
  pub fn blank_v4() Vec4

  // Get the complete transformation matrix for GLSL demos
  pub fn calc_tr_matrices(w f32, h f32, rx f32, ry f32, in_scale f32) Mat4

  // Translate radians to degrees
  pub fn deg(grad f32) f32

  // Calculate the determinant of the Matrix
  pub fn det(x Mat4) f32

  // Calculate the look-at matrix
  pub fn look_at(eye Vec4, center Vec4, up Vec4) Mat4

  // Multiplication of matrix function
  pub fn mul(a Mat4, b Mat4) Mat4

  // Multiply a Matrix by a vector
  pub fn mul_vec(a Mat4, v Vec4) Vec4

  // one_v4 returns a vector, where all elements are set to 1
  pub fn one_v4() Vec4

  // calculate the Orthographic projection matrix
  pub fn ortho(left f32, right f32, bottom f32, top f32, z_near f32, z_far f32) Mat4

  // Calculate the perspective matrix using (fov:fov, ar:aspect_ratio ,n:near_pane, f:far_plane) as parameters
  pub fn perspective(fov f32, ar f32, n f32, f f32) Mat4

  // Translate degrees to radians
  pub fn rad(deg f32) f32

  // Get a rotation matrix using w as rotation axis vector, the angle is in radians
  pub fn rotate(angle f32, w Vec4) Mat4

  // Get a scale matrix, the scale vector is w, only xyz are evaluated.
  pub fn scale(w Vec4) Mat4

  // Return a matrix initialized with value
  pub fn set_m4(value f32) Mat4

  // set_v4 returns a vector, where all elements are set to `value`
  pub fn set_v4(value f32) Vec4

  // Subtraction of matrix function
  pub fn sub(a Mat4, b Mat4) Mat4

  // Return a unity matrix
  pub fn unit_m4() Mat4

  // vec3 creates a Vec4 value, passing x,y,z as parameters. The w element is set to 1
  pub fn vec3(x f32, y f32, z f32) Vec4

  // vec4 creates a Vec4 value, based on the x,y,z,w parameters
  pub fn vec4(x f32, y f32, z f32, w f32) Vec4

  // Return a zero matrix
  pub fn zero_m4() Mat4

  // zero_v4 returns a zero vector (all elements set to 0)
  pub fn zero_v4() Vec4
  // Represents vec4 in `gg.m4`. Pass to `m4.Mat4.set_col()` and `m4.Mat4.set_row()`.
  pub struct Vec4 {
  pub:
    // E used by `Vec4` when rendering with `gg.m4`. Used by `set_trace()` and `set_row()`.
    e [4]f32
  }
