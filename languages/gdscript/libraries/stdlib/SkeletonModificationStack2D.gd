## A resource that holds a stack of `SkeletonModification2D`s.
class SkeletonModificationStack2D extends Resource:

  ## Adds the passed-in `SkeletonModification2D` to the stack.
  func add_modification(modification: SkeletonModification2D) -> void: pass

  ## Deletes the `SkeletonModification2D` at the index position `mod_idx`, if it exists.
  func delete_modification(mod_idx: int) -> void: pass

  ## Enables all `SkeletonModification2D`s in the stack.
  func enable_all_modifications(enabled: bool) -> void: pass

  ## Executes all of the `SkeletonModification2D`s in the stack that use the same execution mode as the passed-in `execution_mode`, starting from index `0` to `modification_count`.
  func execute(delta: float, execution_mode: int) -> void: pass

  ## Returns a boolean that indicates whether the modification stack is setup and can execute.
  func get_is_setup() -> bool: pass

  ## Returns the `SkeletonModification2D` at the passed-in index, `mod_idx`.
  func get_modification(mod_idx: int) -> SkeletonModification2D: pass

  ## Returns the `Skeleton2D` node that the SkeletonModificationStack2D is bound to.
  func get_skeleton() -> Skeleton2D: pass

  ## Sets the modification at `mod_idx` to the passed-in modification, `modification`.
  func set_modification(mod_idx: int, modification: SkeletonModification2D) -> void: pass

  ## Sets up the modification stack so it can execute. This function should be called by `Skeleton2D` and shouldn't be manually called unless you know what you are doing.
  func setup() -> void: pass

  ## If `true`, the modifications in the stack will be called. This is handled automatically through the `Skeleton2D` node.
  var enabled: bool

  ## The number of modifications in the stack.
  var modification_count: int

  ## The interpolation strength of the modifications in stack. A value of `0` will make it where the modifications are not applied, a strength of `0.5` will be half applied, and a strength of `1` will allow the modifications to be fully applied and override the `Skeleton2D` `Bone2D` poses.
  var strength: float
