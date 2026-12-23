## A modification that holds and executes a `SkeletonModificationStack2D`.
class SkeletonModification2DStackHolder extends SkeletonModification2D:

  ## Returns the `SkeletonModificationStack2D` that this modification is holding.
  func get_held_modification_stack() -> SkeletonModificationStack2D: pass

  ## Sets the `SkeletonModificationStack2D` that this modification is holding. This modification stack will then be executed when this modification is executed.
  func set_held_modification_stack(held_modification_stack: SkeletonModificationStack2D) -> void: pass
