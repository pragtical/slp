## Observer for events from `AnimationNodeBlendSpace1D` and `AnimationNodeBlendSpace2D` instances.
class AnimationNodeObserverBlendSpace extends AnimationNodeObserver:

  ## Emitted when the closest point to the current blend position changes.
  signal closest_point_changed(closest_point_name: StringName)
