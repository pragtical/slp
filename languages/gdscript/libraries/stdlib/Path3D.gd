## Contains a `Curve3D` path for `PathFollow3D` nodes to follow.
class Path3D extends Node3D:

  ## Emitted when the `curve` changes.
  signal curve_changed()

  ## Emitted when the `debug_custom_color` changes.
  signal debug_color_changed()

  ## A `Curve3D` describing the path.
  var curve: Curve3D

  ## The custom color used to draw the path in the editor. If set to `Color.BLACK` (as by default), the color set in [member ProjectSettings.debug/shapes/paths/geometry_color] is used.
  var debug_custom_color: Color
