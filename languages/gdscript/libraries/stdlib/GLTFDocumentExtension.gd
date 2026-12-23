## `GLTFDocument` extension class.
class GLTFDocumentExtension extends Resource:

  ## Part of the export process. This method is run after `_export_preflight` and before `_export_post_convert`.
  func _convert_scene_node(state: GLTFState, gltf_node: GLTFNode, scene_node: Node) -> void: pass

  ## Runs prior to the export process. This method is run before `_export_preflight` when exporting a scene from the editor, or it may not be run at all in other situations.
  func _export_get_property_list(root_node: Node) -> Dictionary[]: pass

  ## Part of the export process. This method is run after `_get_saveable_image_formats` and before `_export_post`. If this `GLTFDocumentExtension` is used for exporting images, this runs after `_serialize_texture_json`.
  func _export_node(state: GLTFState, gltf_node: GLTFNode, json: Dictionary, node: Node) -> int: pass

  ## Part of the export process. Allows GLTFDocumentExtension classes to provide mappings for properties of nodes in the Godot scene tree, to JSON pointers to glTF properties, as defined by the glTF object model.
  func _export_object_model_property(state: GLTFState, node_path: NodePath, godot_node: Node, gltf_node_index: int, target_object: Object, target_depth: int) -> GLTFObjectModelProperty: pass

  ## Part of the export process. This method is run last, after all other parts of the export process.
  func _export_post(state: GLTFState) -> int: pass

  ## Part of the export process. This method is run after `_convert_scene_node` and before `_export_preserialize`.
  func _export_post_convert(state: GLTFState, root: Node) -> int: pass

  ## Part of the export process. This method is run first, before all other parts of the export process.
  func _export_preflight(state: GLTFState, root: Node) -> int: pass

  ## Part of the export process. This method is run after `_export_post_convert` and before `_get_saveable_image_formats`.
  func _export_preserialize(state: GLTFState) -> int: pass

  ## Part of the import process. This method is run after `_import_pre_generate` and before `_import_node`.
  func _generate_scene_node(state: GLTFState, gltf_node: GLTFNode, scene_parent: Node) -> Node3D: pass

  ## Returns the file extension to use for saving image data into, for example, `".png"`. If defined, when this extension is used to handle images, and the images are saved to a separate file, the image bytes will be copied to a file with this extension. If this is set, there should be a `ResourceImporter` class able to import the file. If not defined or empty, Godot will save the image into a PNG file.
  func _get_image_file_extension() -> String: pass

  ## Part of the export process. This method is run after `_convert_scene_node` and before `_export_node`.
  func _get_saveable_image_formats() -> PackedStringArray: pass

  ## Part of the import process. This method is run after `_import_preflight` and before `_parse_node_extensions`.
  func _get_supported_extensions() -> PackedStringArray: pass

  ## Part of the import process. This method is run after `_generate_scene_node` and before `_import_post`.
  func _import_node(state: GLTFState, gltf_node: GLTFNode, json: Dictionary, node: Node) -> int: pass

  ## Part of the import process. Allows GLTFDocumentExtension classes to provide mappings for JSON pointers to glTF properties, as defined by the glTF object model, to properties of nodes in the Godot scene tree.
  func _import_object_model_property(state: GLTFState, split_json_pointer: PackedStringArray, partial_paths: NodePath[]) -> GLTFObjectModelProperty: pass

  ## Part of the import process. This method is run last, after all other parts of the import process.
  func _import_post(state: GLTFState, root: Node) -> int: pass

  ## Part of the import process. This method is run after `_parse_node_extensions` and before `_import_pre_generate`.
  func _import_post_parse(state: GLTFState) -> int: pass

  ## Part of the import process. This method is run after `_import_post_parse` and before `_generate_scene_node`.
  func _import_pre_generate(state: GLTFState) -> int: pass

  ## Part of the import process. This method is run first, before all other parts of the import process.
  func _import_preflight(state: GLTFState, extensions: PackedStringArray) -> int: pass

  ## Part of the import process. This method is run after `_parse_node_extensions` and before `_parse_texture_json`.
  func _parse_image_data(state: GLTFState, image_data: PackedByteArray, mime_type: String, ret_image: Image) -> int: pass

  ## Part of the import process. This method is run after `_get_supported_extensions` and before `_import_post_parse`.
  func _parse_node_extensions(state: GLTFState, gltf_node: GLTFNode, extensions: Dictionary) -> int: pass

  ## Part of the import process. This method is run after `_parse_image_data` and before `_generate_scene_node`.
  func _parse_texture_json(state: GLTFState, texture_json: Dictionary, ret_gltf_texture: GLTFTexture) -> int: pass

  ## Part of the export process. This method is run after `_get_saveable_image_formats` and before `_serialize_texture_json`.
  func _save_image_at_path(state: GLTFState, image: Image, file_path: String, image_format: String, lossy_quality: float) -> int: pass

  ## Part of the export process. This method is run after `_get_saveable_image_formats` and before `_serialize_texture_json`.
  func _serialize_image_to_bytes(state: GLTFState, image: Image, image_dict: Dictionary, image_format: String, lossy_quality: float) -> PackedByteArray: pass

  ## Part of the export process. This method is run after `_save_image_at_path` or `_serialize_image_to_bytes`, and before `_export_node`. Note that this method only runs when this `GLTFDocumentExtension` is selected as the image exporter.
  func _serialize_texture_json(state: GLTFState, texture_json: Dictionary, gltf_texture: GLTFTexture, image_format: String) -> int: pass
