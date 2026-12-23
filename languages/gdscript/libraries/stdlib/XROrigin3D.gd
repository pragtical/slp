## The origin point in AR/VR.
class XROrigin3D extends Node3D:

  ## If `true`, this origin node is currently being used by the `XRServer`. Only one origin point can be used at a time.
  var current: bool

  ## The scale of the game world compared to the real world. This is the same as `XRServer.world_scale`. By default, most AR/VR platforms assume that 1 game unit corresponds to 1 real world meter.
  var world_scale: float
