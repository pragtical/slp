## A group of foldable containers that doesn't allow more than one container to be expanded at a time.
class FoldableGroup extends Resource:

  ## Returns an `Array` of `FoldableContainer`s that have this as their FoldableGroup (see `FoldableContainer.foldable_group`). This is equivalent to `ButtonGroup` but for FoldableContainers.
  func get_containers() -> FoldableContainer[]: pass

  ## Returns the current expanded container.
  func get_expanded_container() -> FoldableContainer: pass

  ## Emitted when one of the containers of the group is expanded.
  signal expanded(container: FoldableContainer)

  ## If `true`, it is possible to fold all containers in this FoldableGroup.
  var allow_folding_all: bool

  ## Overrides `Resource.resource_local_to_scene` on `FoldableGroup`. Defaults to `true`.
  var resource_local_to_scene: bool
