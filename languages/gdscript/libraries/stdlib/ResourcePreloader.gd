## A node used to preload sub-resources inside a scene.
class ResourcePreloader extends Node:

  ## Adds a resource to the preloader with the given `name`. If a resource with the given `name` already exists, the new resource will be renamed to "`name` N" where N is an incrementing number starting from 2.
  func add_resource(name: StringName, resource: Resource) -> void: pass

  ## Returns the resource associated to `name`.
  func get_resource(name: StringName) -> Resource: pass

  ## Returns the list of resources inside the preloader.
  func get_resource_list() -> PackedStringArray: pass

  ## Returns `true` if the preloader contains a resource associated to `name`.
  func has_resource(name: StringName) -> bool: pass

  ## Removes the resource associated to `name` from the preloader.
  func remove_resource(name: StringName) -> void: pass

  ## Renames a resource inside the preloader from `name` to `newname`.
  func rename_resource(name: StringName, newname: StringName) -> void: pass
