## Class for importing and exporting glTF files in and out of Godot.
class GLTFDocument extends Resource:

  ## Takes a `PackedByteArray` defining a glTF and imports the data to the given `GLTFState` object through the `state` parameter.
  func append_from_buffer(bytes: PackedByteArray, base_path: String, state: GLTFState, flags: int = 0) -> int: pass

  ## Takes a path to a glTF file and imports the data at that file path to the given `GLTFState` object through the `state` parameter.
  func append_from_file(path: String, state: GLTFState, flags: int = 0, base_path: String = "") -> int: pass

  ## Takes a Godot Engine scene node and exports it and its descendants to the given `GLTFState` object through the `state` parameter.
  func append_from_scene(node: Node, state: GLTFState, flags: int = 0) -> int: pass

  ## Determines a mapping between the given Godot `node_path` and the corresponding glTF Object Model JSON pointer(s) in the generated glTF file. The details of this mapping are returned in a `GLTFObjectModelProperty` object. Additional mappings can be supplied via the `GLTFDocumentExtension._import_object_model_property` callback method.
  static func export_object_model_property(state: GLTFState, node_path: NodePath, godot_node: Node, gltf_node_index: int) -> GLTFObjectModelProperty: pass

  ## Takes a `GLTFState` object through the `state` parameter and returns a glTF `PackedByteArray`.
  func generate_buffer(state: GLTFState) -> PackedByteArray: pass

  ## Takes a `GLTFState` object through the `state` parameter and returns a Godot Engine scene node.
  func generate_scene(state: GLTFState, bake_fps: float = 30, trimming: bool = false, remove_immutable_tracks: bool = true) -> Node: pass

  ## Returns a list of all support glTF extensions, including extensions supported directly by the engine, and extensions supported by user plugins registering `GLTFDocumentExtension` classes.
  static func get_supported_gltf_extensions() -> PackedStringArray: pass

  ## Determines a mapping between the given glTF Object Model `json_pointer` and the corresponding Godot node path(s) in the generated Godot scene. The details of this mapping are returned in a `GLTFObjectModelProperty` object. Additional mappings can be supplied via the `GLTFDocumentExtension._export_object_model_property` callback method.
  static func import_object_model_property(state: GLTFState, json_pointer: String) -> GLTFObjectModelProperty: pass

  ## Registers the given `GLTFDocumentExtension` instance with GLTFDocument. If `first_priority` is `true`, this extension will be run first. Otherwise, it will be run last.
  static func register_gltf_document_extension(extension: GLTFDocumentExtension, first_priority: bool = false) -> void: pass

  ## Unregisters the given `GLTFDocumentExtension` instance.
  static func unregister_gltf_document_extension(extension: GLTFDocumentExtension) -> void: pass

  ## Takes a `GLTFState` object through the `state` parameter and writes a glTF file to the filesystem.
  func write_to_filesystem(state: GLTFState, path: String) -> int: pass

  ## The user-friendly name of the fallback image format. This is used when exporting the glTF file, including writing to a file and writing to a byte array.
  var fallback_image_format: String

  ## The quality of the fallback image, if any. For PNG files, this downscales the image on both dimensions by this factor. For JPEG files, this is the lossy quality of the image. A low value is recommended, since including multiple high quality images in a glTF file defeats the file size gains of using a more efficient image format.
  var fallback_image_quality: float

  ## The user-friendly name of the export image format. This is used when exporting the glTF file, including writing to a file and writing to a byte array.
  var image_format: String

  ## If `image_format` is a lossy image format, this determines the lossy quality of the image. On a range of `0.0` to `1.0`, where `0.0` is the lowest quality and `1.0` is the highest quality. A lossy quality of `1.0` is not the same as lossless.
  var lossy_quality: float

  ## How to process the root node during export. The default and recommended value is `ROOT_NODE_MODE_SINGLE_ROOT`.
  var root_node_mode: int

  ## How to handle texture maps during import. The default and recommended value is `TEXTURE_MAP_MODE_REMAP_TO_STANDARD_MATERIAL`, which automatically remaps from glTF's flexible texture map system to the more specific texture map slots in Godot's `StandardMaterial3D` class. Alternatively, `TEXTURE_MAP_MODE_DO_NOT_REMAP` can be used to preserve the original texture maps from the glTF file, which may be desirable if using the glTF file with custom shaders, but may not display correctly with Godot's built-in materials.
  var texture_map_mode: int

  ## How to deal with node visibility during export. This setting does nothing if all nodes are visible. The default and recommended value is `VISIBILITY_MODE_INCLUDE_REQUIRED`, which uses the `KHR_node_visibility` extension.
  var visibility_mode: int

  ## Treat the Godot scene's root node as the root node of the glTF file, and mark it as the single root node via the `GODOT_single_root` glTF extension. This will be parsed the same as `ROOT_NODE_MODE_KEEP_ROOT` if the implementation does not support `GODOT_single_root`.
  const ROOT_NODE_MODE_SINGLE_ROOT = 0

  ## Treat the Godot scene's root node as the root node of the glTF file, but do not mark it as anything special. An extra root node will be generated when importing into Godot. This uses only vanilla glTF features. This is equivalent to the behavior in Godot 4.1 and earlier.
  const ROOT_NODE_MODE_KEEP_ROOT = 1

  ## Treat the Godot scene's root node as the name of the glTF scene, and add all of its children as root nodes of the glTF file. This uses only vanilla glTF features. This avoids an extra root node, but only the name of the Godot scene's root node will be preserved, as it will not be saved as a node.
  const ROOT_NODE_MODE_MULTI_ROOT = 2

  ## Import the texture maps in the glTF file as they are, without trying to fit them into specific texture slots suitable for Godot's built-in materials. This may be desirable if using the glTF file with custom shaders, but may not display correctly with Godot's built-in materials. This is equivalent to the behavior in Godot 4.6 and earlier.
  const TEXTURE_MAP_MODE_DO_NOT_REMAP = 0

  ## Import the texture maps in the glTF file remapped to the most suitable texture slots based on Godot's `StandardMaterial3D` class. This is the default behavior.
  const TEXTURE_MAP_MODE_REMAP_TO_STANDARD_MATERIAL = 1

  ## If the scene contains any non-visible nodes, include them, mark them as non-visible with `KHR_node_visibility`, and require that importers respect their non-visibility. Downside: If the importer does not support `KHR_node_visibility`, the file cannot be imported.
  const VISIBILITY_MODE_INCLUDE_REQUIRED = 0

  ## If the scene contains any non-visible nodes, include them, mark them as non-visible with `KHR_node_visibility`, and do not impose any requirements on importers. Downside: If the importer does not support `KHR_node_visibility`, invisible objects will be visible.
  const VISIBILITY_MODE_INCLUDE_OPTIONAL = 1

  ## If the scene contains any non-visible nodes, do not include them in the export. This is the same as the behavior in Godot 4.4 and earlier. Downside: Invisible nodes will not exist in the exported file.
  const VISIBILITY_MODE_EXCLUDE = 2

  ## If `true`, generate vertex tangents using [url=http://www.mikktspace.com/]Mikktspace[/url] if the input meshes don't have tangent data. When possible, it's recommended to let the 3D modeling software generate tangents on export instead of relying on this option. Tangents are required for correct display of normal and height maps, along with any material/shader features that require tangents.
  const IMPORT_FLAG_GENERATE_TANGENT_ARRAYS = 8

  ## If checked, use named `Skin`s for animation. The `MeshInstance3D` node contains 3 properties of relevance here: a skeleton `NodePath` pointing to the `Skeleton3D` node (usually `..`), a mesh, and a skin:
  const IMPORT_FLAG_USE_NAMED_SKIN_BINDS = 16

  ## Ignore meshes and materials on import. When importing a scene as an `AnimationLibrary`, this flag is always enabled.
  const IMPORT_FLAG_DISCARD_MESHES_AND_MATERIALS = 32

  ## If `true`, mesh compression will not be used. Consider enabling if you notice blocky artifacts in your mesh normals or UVs, or if you have meshes that are larger than a few thousand meters in each direction.
  const IMPORT_FLAG_FORCE_DISABLE_MESH_COMPRESSION = 64
