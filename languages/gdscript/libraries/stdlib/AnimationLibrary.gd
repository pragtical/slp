## Container for `Animation` resources.
class AnimationLibrary extends Resource:

  ## Adds the `animation` to the library, accessible by the key `name`.
  func add_animation(name: StringName, animation: Animation) -> int: pass

  ## Returns the `Animation` with the key `name`. If the animation does not exist, `null` is returned and an error is logged.
  func get_animation(name: StringName) -> Animation: pass

  ## Returns the keys for the `Animation`s stored in the library.
  func get_animation_list() -> StringName[]: pass

  ## Returns the key count for the `Animation`s stored in the library.
  func get_animation_list_size() -> int: pass

  ## Returns `true` if the library stores an `Animation` with `name` as the key.
  func has_animation(name: StringName) -> bool: pass

  ## Removes the `Animation` with the key `name`.
  func remove_animation(name: StringName) -> void: pass

  ## Changes the key of the `Animation` associated with the key `name` to `newname`.
  func rename_animation(name: StringName, newname: StringName) -> void: pass

  ## Emitted when an `Animation` is added, under the key `anim_name`.
  signal animation_added(anim_name: StringName)

  ## Emitted when there's a change in one of the animations, e.g. tracks are added, moved or have changed paths. `anim_name` is the key of the animation that was changed.
  signal animation_changed(anim_name: StringName)

  ## Emitted when an `Animation` stored with the key `anim_name` is removed.
  signal animation_removed(anim_name: StringName)

  ## Emitted when the key for an `Animation` is changed, from `old_name` to `new_name`.
  signal animation_renamed(old_name: StringName, new_name: StringName)
