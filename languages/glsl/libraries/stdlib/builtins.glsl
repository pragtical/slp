/// Compute the absolute value of a number.
T abs(T x);

/// Limit a value to the specified lower and upper bounds.
T clamp(T x, T lower, T upper);

/// Select the smallest of the supplied values.
T min(T x, T y);

/// Select the largest of the supplied values.
T max(T x, T y);

/// Read the length of the sequence.
scalar length(vector x);
/// Measure Euclidean distance, equivalent to the length of the difference vector.
scalar distance(vector a, vector b);

/// Return a vector of unit length in the direction of the input.
vector normalize(vector v);
/// Sum componentwise products. For normalized vectors this is the cosine of the angle
/// between them.
scalar dot(vector a, vector b);
/// Return the three-dimensional cross product. Reversing the operands reverses the
/// direction.
vec3 cross(vec3 a, vec3 b);
/// Reflect an incident direction around a normalized surface normal.
vector reflect(vector incident, vector normal);
/// Refract a normalized incident vector using the ratio of refractive indices.
vector refract(vector incident, vector normal, float eta);
/// Compare each component against the edge. Values below the edge give zero and others give
/// one.
T step(T edge, T x);
/// Interpolate smoothly between two ordered edges, clamping the result to zero or one
/// outside the interval.
T smoothstep(T edge0, T edge1, T x);

/// Round toward negative infinity.
T floor(T x);

/// Round toward positive infinity.
T ceil(T x);

/// Compute a square root.
T sqrt(T x);

/// Raise the base to a power.
T pow(T x, T y);

/// Compute the sine of an angle in radians.
T sin(T x);

/// Compute the cosine of an angle in radians.
T cos(T x);

/// Raise Euler’s number to a power.
T exp(T x);
/// Compute the natural logarithm. The argument must be positive.
T log(T x);
/// Exchange matrix rows and columns.
matrix transpose(matrix m);
/// Interpolate between endpoints. A weight of zero selects the first and one selects the
/// second.
T mix(T x, T y, T a);
/// Subtract the floor to keep the fractional part, including for negative input.
T fract(T x);
/// Sample a texture at the supplied coordinates using the configured sampler.
vec4 texture(sampler2D sampler, vec2 uv);
/// Estimate the screen-space derivative using neighboring fragment invocations.
T dFdx(T p);
/// Estimate the screen-space derivative using neighboring fragment invocations.
T dFdy(T p);
/// Compute the remainder using a quotient rounded toward negative infinity.
T mod(T x, T y);
/// Compute the reciprocal square root. Supply a strictly positive input.
T inversesqrt(T x);
