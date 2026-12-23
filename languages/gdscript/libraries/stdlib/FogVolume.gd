## A region that contributes to the default volumetric fog from the world environment.
class FogVolume extends VisualInstance3D:

  ## The `Material` used by the `FogVolume`. Can be either a built-in `FogMaterial` or a custom `ShaderMaterial`.
  var material: Material

  ## The shape of the `FogVolume`. This can be set to either `RenderingServer.FOG_VOLUME_SHAPE_ELLIPSOID`, `RenderingServer.FOG_VOLUME_SHAPE_CONE`, `RenderingServer.FOG_VOLUME_SHAPE_CYLINDER`, `RenderingServer.FOG_VOLUME_SHAPE_BOX` or `RenderingServer.FOG_VOLUME_SHAPE_WORLD`.
  var shape: int

  ## The size of the `FogVolume` when `shape` is `RenderingServer.FOG_VOLUME_SHAPE_ELLIPSOID`, `RenderingServer.FOG_VOLUME_SHAPE_CONE`, `RenderingServer.FOG_VOLUME_SHAPE_CYLINDER` or `RenderingServer.FOG_VOLUME_SHAPE_BOX`.
  var size: Vector3
