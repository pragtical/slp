## Base class for observer types which relay `AnimationNode` events for a particular `AnimationTree` node.
class AnimationNodeObserver extends Resource:

  ## Overrides `Resource.resource_local_to_scene` on `AnimationNodeObserver`. Defaults to `true`.
  var resource_local_to_scene: bool
