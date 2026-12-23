## Class representing a cylindrical `PrimitiveMesh`.
class CylinderMesh extends PrimitiveMesh:

  ## Bottom radius of the cylinder. If set to `0.0`, the bottom faces will not be generated, resulting in a conic shape. See also `cap_bottom`.
  var bottom_radius: float

  ## If `true`, generates a cap at the bottom of the cylinder. This can be set to `false` to speed up generation and rendering when the cap is never seen by the camera. See also `bottom_radius`.
  var cap_bottom: bool

  ## If `true`, generates a cap at the top of the cylinder. This can be set to `false` to speed up generation and rendering when the cap is never seen by the camera. See also `top_radius`.
  var cap_top: bool

  ## Full height of the cylinder.
  var height: float

  ## Number of radial segments on the cylinder. Higher values result in a more detailed cylinder/cone at the cost of performance.
  var radial_segments: int

  ## Number of edge rings along the height of the cylinder. Changing `rings` does not have any visual impact unless a shader or procedural mesh tool is used to alter the vertex data. Higher values result in more subdivisions, which can be used to create smoother-looking effects with shaders or procedural mesh tools (at the cost of performance). When not altering the vertex data using a shader or procedural mesh tool, `rings` should be kept to its default value.
  var rings: int

  ## Top radius of the cylinder. If set to `0.0`, the top faces will not be generated, resulting in a conic shape. See also `cap_top`.
  var top_radius: float
