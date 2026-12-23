## GLTFMesh represents a glTF mesh.
class GLTFMesh extends Resource:

  ## Gets additional arbitrary data in this `GLTFMesh` instance. This can be used to keep per-node state data in `GLTFDocumentExtension` classes, which is important because they are stateless.
  func get_additional_data(extension_name: StringName) -> Variant: pass

  ## Sets additional arbitrary data in this `GLTFMesh` instance. This can be used to keep per-node state data in `GLTFDocumentExtension` classes, which is important because they are stateless.
  func set_additional_data(extension_name: StringName, additional_data: Variant) -> void: pass

  ## An array of floats representing the blend weights of the mesh.
  var blend_weights: PackedFloat32Array

  ## An array of Material objects representing the materials used in the mesh.
  var instance_materials: Material[]

  ## The `ImporterMesh` object representing the mesh itself.
  var mesh: ImporterMesh

  ## The original name of the mesh.
  var original_name: String
