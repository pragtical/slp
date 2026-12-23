## Base class for resource importers.
class ResourceImporter extends RefCounted:

  ## Called when the engine compilation profile editor wants to check what build options an imported resource needs. For example, `ResourceImporterDynamicFont` has a property called `ResourceImporterDynamicFont.multichannel_signed_distance_field`, that depends on the engine to be build with the "msdfgen" module. If that resource happened to be a custom one, it would be handled like this:
  func _get_build_dependencies(path: String) -> PackedStringArray: pass

  ## The default import order.
  const IMPORT_ORDER_DEFAULT = 0

  ## The import order for scenes, which ensures scenes are imported after all other core resources such as textures. Custom importers should generally have an import order lower than `100` to avoid issues when importing scenes that rely on custom resources.
  const IMPORT_ORDER_SCENE = 100
