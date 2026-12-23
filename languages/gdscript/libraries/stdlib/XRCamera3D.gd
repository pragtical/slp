## A camera node which automatically positions itself based on XR tracking data.
class XRCamera3D extends Camera3D:

  ## Overrides `Node.physics_interpolation_mode` on `XRCamera3D`. Defaults to `2`.
  var physics_interpolation_mode: int

  ## Overrides `Node.process_mode` on `XRCamera3D`. Defaults to `3`.
  var process_mode: int

  ## The name of the camera tracker we're bound to. Which trackers are available is not known during design time.
  var tracker: StringName
