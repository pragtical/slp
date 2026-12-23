## Parameters to be used with a `Mesh` convex decomposition operation.
class MeshConvexDecompositionSettings extends RefCounted:

  ## If `true`, uses approximation for computing convex hulls.
  var convex_hull_approximation: bool

  ## Controls the precision of the convex-hull generation process during the clipping plane selection stage. Ranges from `1` to `16`.
  var convex_hull_downsampling: int

  ## Maximum concavity. Ranges from `0.0` to `1.0`.
  var max_concavity: float

  ## The maximum number of convex hulls to produce from the merge operation.
  var max_convex_hulls: int

  ## Controls the maximum number of triangles per convex-hull. Ranges from `4` to `1024`.
  var max_num_vertices_per_convex_hull: int

  ## Controls the adaptive sampling of the generated convex-hulls. Ranges from `0.0` to `0.01`.
  var min_volume_per_convex_hull: float

  ## Mode for the approximate convex decomposition.
  var mode: int

  ## If `true`, normalizes the mesh before applying the convex decomposition.
  var normalize_mesh: bool

  ## Controls the granularity of the search for the "best" clipping plane. Ranges from `1` to `16`.
  var plane_downsampling: int

  ## If `true`, projects output convex hull vertices onto the original source mesh to increase floating-point accuracy of the results.
  var project_hull_vertices: bool

  ## Maximum number of voxels generated during the voxelization stage.
  var resolution: int

  ## Controls the bias toward clipping along revolution axes. Ranges from `0.0` to `1.0`.
  var revolution_axes_clipping_bias: float

  ## Controls the bias toward clipping along symmetry planes. Ranges from `0.0` to `1.0`.
  var symmetry_planes_clipping_bias: float

  ## Constant for voxel-based approximate convex decomposition.
  const CONVEX_DECOMPOSITION_MODE_VOXEL = 0

  ## Constant for tetrahedron-based approximate convex decomposition.
  const CONVEX_DECOMPOSITION_MODE_TETRAHEDRON = 1
