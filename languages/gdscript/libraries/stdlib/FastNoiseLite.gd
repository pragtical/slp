## Generates noise using the FastNoiseLite library.
class FastNoiseLite extends Noise:

  ## Determines how the distance to the nearest/second-nearest point is computed.
  var cellular_distance_function: int

  ## Maximum distance a point can move off of its grid position. Set to `0` for an even grid.
  var cellular_jitter: float

  ## Return type from cellular noise calculations.
  var cellular_return_type: int

  ## Sets the maximum warp distance from the origin.
  var domain_warp_amplitude: float

  ## If enabled, another FastNoiseLite instance is used to warp the space, resulting in a distortion of the noise.
  var domain_warp_enabled: bool

  ## Determines the strength of each subsequent layer of the noise which is used to warp the space.
  var domain_warp_fractal_gain: float

  ## The change in frequency between octaves, also known as "lacunarity", of the fractal noise which warps the space. Increasing this value results in higher octaves, producing noise with finer details and a rougher appearance.
  var domain_warp_fractal_lacunarity: float

  ## The number of noise layers that are sampled to get the final value for the fractal noise which warps the space.
  var domain_warp_fractal_octaves: int

  ## The method for combining octaves into a fractal which is used to warp the space.
  var domain_warp_fractal_type: int

  ## Frequency of the noise which warps the space. Low frequency results in smooth noise while high frequency results in rougher, more granular noise.
  var domain_warp_frequency: float

  ## The warp algorithm.
  var domain_warp_type: int

  ## Determines the strength of each subsequent layer of noise in fractal noise.
  var fractal_gain: float

  ## Frequency multiplier between subsequent octaves. Increasing this value results in higher octaves producing noise with finer details and a rougher appearance.
  var fractal_lacunarity: float

  ## The number of noise layers that are sampled to get the final value for fractal noise types.
  var fractal_octaves: int

  ## Sets the strength of the fractal ping pong type.
  var fractal_ping_pong_strength: float

  ## The method for combining octaves into a fractal.
  var fractal_type: int

  ## Higher weighting means higher octaves have less impact if lower octaves have a large impact.
  var fractal_weighted_strength: float

  ## The frequency for all noise types. Low frequency results in smooth noise while high frequency results in rougher, more granular noise.
  var frequency: float

  ## The noise algorithm used.
  var noise_type: int

  ## Translate the noise input coordinates by the given `Vector3`.
  var offset: Vector3

  ## The random number seed for all noise types.
  var seed: int

  ## A lattice of points are assigned random values then interpolated based on neighboring values.
  const TYPE_VALUE = 5

  ## Similar to value noise (`TYPE_VALUE`), but slower. Has more variance in peaks and valleys.
  const TYPE_VALUE_CUBIC = 4

  ## A lattice of random gradients. Their dot products are interpolated to obtain values in between the lattices.
  const TYPE_PERLIN = 3

  ## Cellular includes both Worley noise and Voronoi diagrams which creates various regions of the same value.
  const TYPE_CELLULAR = 2

  ## As opposed to `TYPE_PERLIN`, gradients exist in a simplex lattice rather than a grid lattice, avoiding directional artifacts. Internally uses FastNoiseLite's OpenSimplex2 noise type.
  const TYPE_SIMPLEX = 0

  ## Modified, higher quality version of `TYPE_SIMPLEX`, but slower. Internally uses FastNoiseLite's OpenSimplex2S noise type.
  const TYPE_SIMPLEX_SMOOTH = 1

  ## No fractal noise.
  const FRACTAL_NONE = 0

  ## Method using Fractional Brownian Motion to combine octaves into a fractal.
  const FRACTAL_FBM = 1

  ## Method of combining octaves into a fractal resulting in a "ridged" look.
  const FRACTAL_RIDGED = 2

  ## Method of combining octaves into a fractal with a ping pong effect.
  const FRACTAL_PING_PONG = 3

  ## Euclidean distance to the nearest point.
  const DISTANCE_EUCLIDEAN = 0

  ## Squared Euclidean distance to the nearest point.
  const DISTANCE_EUCLIDEAN_SQUARED = 1

  ## Manhattan distance (taxicab metric) to the nearest point.
  const DISTANCE_MANHATTAN = 2

  ## Blend of `DISTANCE_EUCLIDEAN` and `DISTANCE_MANHATTAN` to give curved cell boundaries.
  const DISTANCE_HYBRID = 3

  ## The cellular distance function will return the same value for all points within a cell.
  const RETURN_CELL_VALUE = 0

  ## The cellular distance function will return a value determined by the distance to the nearest point.
  const RETURN_DISTANCE = 1

  ## The cellular distance function returns the distance to the second-nearest point.
  const RETURN_DISTANCE2 = 2

  ## The distance to the nearest point is added to the distance to the second-nearest point.
  const RETURN_DISTANCE2_ADD = 3

  ## The distance to the nearest point is subtracted from the distance to the second-nearest point.
  const RETURN_DISTANCE2_SUB = 4

  ## The distance to the nearest point is multiplied with the distance to the second-nearest point.
  const RETURN_DISTANCE2_MUL = 5

  ## The distance to the nearest point is divided by the distance to the second-nearest point.
  const RETURN_DISTANCE2_DIV = 6

  ## The domain is warped using the simplex noise algorithm.
  const DOMAIN_WARP_SIMPLEX = 0

  ## The domain is warped using a simplified version of the simplex noise algorithm.
  const DOMAIN_WARP_SIMPLEX_REDUCED = 1

  ## The domain is warped using a simple noise grid (not as smooth as the other methods, but more performant).
  const DOMAIN_WARP_BASIC_GRID = 2

  ## No fractal noise for warping the space.
  const DOMAIN_WARP_FRACTAL_NONE = 0

  ## Warping the space progressively, octave for octave, resulting in a more "liquified" distortion.
  const DOMAIN_WARP_FRACTAL_PROGRESSIVE = 1

  ## Warping the space independently for each octave, resulting in a more chaotic distortion.
  const DOMAIN_WARP_FRACTAL_INDEPENDENT = 2
