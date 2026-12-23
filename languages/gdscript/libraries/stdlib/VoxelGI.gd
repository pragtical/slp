## Real-time global illumination (GI) probe.
class VoxelGI extends VisualInstance3D:

  ## Bakes the effect from all `GeometryInstance3D`s marked with `GeometryInstance3D.GI_MODE_STATIC` and `Light3D`s marked with either `Light3D.BAKE_STATIC` or `Light3D.BAKE_DYNAMIC`. If `create_visual_debug` is `true`, after baking the light, this will generate a `MultiMesh` that has a cube representing each solid cell with each cube colored to the cell's albedo color. This can be used to visualize the `VoxelGI`'s data and debug any issues that may be occurring.
  func bake(from_node: Node = null, create_visual_debug: bool = false) -> void: pass

  ## Calls `bake` with `create_visual_debug` enabled.
  func debug_bake() -> void: pass

  ## The `CameraAttributes` resource that specifies exposure levels to bake at. Auto-exposure and non exposure properties will be ignored. Exposure settings should be used to reduce the dynamic range present when baking. If exposure is too high, the `VoxelGI` will have banding artifacts or may have over-exposure artifacts.
  var camera_attributes: CameraAttributes

  ## The `VoxelGIData` resource that holds the data for this `VoxelGI`.
  var data: VoxelGIData

  ## The size of the area covered by the `VoxelGI`. This must be `1.0` or greater on each axis.
  var size: Vector3

  ## Number of times to subdivide the grid that the `VoxelGI` operates on. A higher number results in finer detail and thus higher visual quality, while lower numbers result in better performance.
  var subdiv: int

  ## Use 64 subdivisions. This is the lowest quality setting, but the fastest. Use it if you can, but especially use it on lower-end hardware.
  const SUBDIV_64 = 0

  ## Use 128 subdivisions. This is the default quality setting.
  const SUBDIV_128 = 1

  ## Use 256 subdivisions.
  const SUBDIV_256 = 2

  ## Use 512 subdivisions. This is the highest quality setting, but the slowest. On lower-end hardware, this could cause the GPU to stall.
  const SUBDIV_512 = 3

  ## Represents the size of the `Subdiv` enum.
  const SUBDIV_MAX = 4
