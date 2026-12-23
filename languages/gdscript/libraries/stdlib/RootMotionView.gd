## Editor-only helper for setting up root motion in `AnimationMixer`.
class RootMotionView extends VisualInstance3D:

  ## Path to an `AnimationMixer` node to use as a basis for root motion.
  var animation_path: NodePath

  ## The grid's cell size in 3D units.
  var cell_size: float

  ## The grid's color.
  var color: Color

  ## The grid's radius in 3D units. The grid's opacity will fade gradually as the distance from the origin increases until this `radius` is reached.
  var radius: float

  ## If `true`, the grid's points will all be on the same Y coordinate (local Y = 0). If `false`, the points' original Y coordinate is preserved.
  var zero_y: bool
