## Default environment properties for the entire scene (post-processing effects, lighting and background settings).
class WorldEnvironment extends Node:

  ## The default `CameraAttributes` resource to use if none set on the `Camera3D`.
  var camera_attributes: CameraAttributes

  ## The default `Compositor` resource to use if none set on the `Camera3D`.
  var compositor: Compositor

  ## The `Environment` resource used by this `WorldEnvironment`, defining the default properties.
  var environment: Environment
