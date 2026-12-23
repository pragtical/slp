## Represents all data of a glTF file.
class GLTFState extends Resource:

  ## Appends an extension to the list of extensions used by this glTF file during serialization. If `required` is `true`, the extension will also be added to the list of required extensions. Do not run this in `GLTFDocumentExtension._export_post`, as that stage is too late to add extensions. The final list is sorted alphabetically.
  func add_used_extension(extension_name: String, required: bool) -> void: pass

  ## Appends the given byte array `data` to the buffers and creates a `GLTFBufferView` for it. The index of the destination `GLTFBufferView` is returned. If `deduplication` is `true`, the buffers are first searched for duplicate data, otherwise new bytes are always appended.
  func append_data_to_buffers(data: PackedByteArray, deduplication: bool) -> int: pass

  ## Appends the given `GLTFNode` to the state, and returns its new index. This can be used to export one Godot node as multiple glTF nodes, or inject new glTF nodes at import time. On import, this must be called before `GLTFDocumentExtension._generate_scene_node` finishes for the parent node. On export, this must be called before `GLTFDocumentExtension._export_node` runs for the parent node.
  func append_gltf_node(gltf_node: GLTFNode, godot_scene_node: Node, parent_node_index: int) -> int: pass

  ## Read the accessors for this `GLTFState`.
  func get_accessors() -> GLTFAccessor[]: pass

  ## Gets additional arbitrary data in this `GLTFState` instance. This can be used to keep per-file state data in `GLTFDocumentExtension` classes, which is important because they are stateless.
  func get_additional_data(extension_name: StringName) -> Variant: pass

  ## Returns the `AnimationPlayer` node with the given index. These nodes are only used during the export process when converting Godot `AnimationPlayer` nodes to glTF animations.
  func get_animation_player(anim_player_index: int) -> AnimationPlayer: pass

  ## Returns the number of `AnimationPlayer` nodes in this `GLTFState`. These nodes are only used during the export process when converting Godot `AnimationPlayer` nodes to glTF animations.
  func get_animation_players_count(anim_player_index: int) -> int: pass

  ## Returns an array of all `GLTFAnimation`s in the glTF file. When importing, these will be generated as animations in an `AnimationPlayer` node. When exporting, these will be generated from Godot `AnimationPlayer` nodes.
  func get_animations() -> GLTFAnimation[]: pass

  ## Read the buffer views for this `GLTFState`.
  func get_buffer_views() -> GLTFBufferView[]: pass

  ## Returns an array of all `GLTFCamera`s in the glTF file. These are the cameras that the `GLTFNode.camera` index refers to.
  func get_cameras() -> GLTFCamera[]: pass

  ## Deprecated untyped alias for `handle_binary_image_mode`. When importing a glTF file with unimported raw binary images embedded inside of binary blob buffers, in data URIs, or separate files not imported by Godot, this controls how the images are handled.
  func get_handle_binary_image() -> int: pass

  ## Gets the images of the glTF file as an array of `Texture2D`s. These are the images that the `GLTFTexture.src_image` index refers to.
  func get_images() -> Texture2D[]: pass

  ## Returns an array of all `GLTFLight`s in the glTF file. These are the lights that the `GLTFNode.light` index refers to.
  func get_lights() -> GLTFLight[]: pass

  ## Read the materials for this `GLTFState`.
  func get_materials() -> Material[]: pass

  ## Returns an array of all `GLTFMesh`es in the glTF file. These are the meshes that the `GLTFNode.mesh` index refers to.
  func get_meshes() -> GLTFMesh[]: pass

  ## Returns the index of the `GLTFNode` corresponding to this Godot scene node. This is the inverse of `get_scene_node`. Useful during the export process.
  func get_node_index(scene_node: Node) -> int: pass

  ## Returns an array of all `GLTFNode`s in the glTF file. These are the nodes that `GLTFNode.children` and `root_nodes` refer to. This includes nodes that may not be generated in the Godot scene, or nodes that may generate multiple Godot scene nodes.
  func get_nodes() -> GLTFNode[]: pass

  ## Returns the Godot scene node that corresponds to the same index as the `GLTFNode` it was generated from. This is the inverse of `get_node_index`. Useful during the import process.
  func get_scene_node(gltf_node_index: int) -> Node: pass

  ## Returns an array of all `GLTFSkeleton`s in the glTF file. These are the skeletons that the `GLTFNode.skeleton` index refers to.
  func get_skeletons() -> GLTFSkeleton[]: pass

  ## Returns an array of all `GLTFSkin`s in the glTF file. These are the skins that the `GLTFNode.skin` index refers to.
  func get_skins() -> GLTFSkin[]: pass

  ## Retrieves the array of texture samplers that are used by the textures contained in the glTF.
  func get_texture_samplers() -> GLTFTextureSampler[]: pass

  ## Read the textures for this `GLTFState`.
  func get_textures() -> GLTFTexture[]: pass

  ## Returns an array of unique animation names. This is only used during the import process.
  func get_unique_animation_names() -> String[]: pass

  ## Returns an array of unique node names. This is used in both the import process and export process.
  func get_unique_names() -> String[]: pass

  ## Set the accessors for this `GLTFState`.
  func set_accessors(accessors: GLTFAccessor[]) -> void: pass

  ## Sets additional arbitrary data in this `GLTFState` instance. This can be used to keep per-file state data in `GLTFDocumentExtension` classes, which is important because they are stateless.
  func set_additional_data(extension_name: StringName, additional_data: Variant) -> void: pass

  ## Sets the `GLTFAnimation`s in the state. When importing, these will be generated as animations in an `AnimationPlayer` node. When exporting, these will be generated from Godot `AnimationPlayer` nodes.
  func set_animations(animations: GLTFAnimation[]) -> void: pass

  ## Set the buffer views for this `GLTFState`.
  func set_buffer_views(buffer_views: GLTFBufferView[]) -> void: pass

  ## Sets the `GLTFCamera`s in the state. These are the cameras that the `GLTFNode.camera` index refers to.
  func set_cameras(cameras: GLTFCamera[]) -> void: pass

  ## Deprecated untyped alias for `handle_binary_image_mode`. When importing a glTF file with unimported raw binary images embedded inside of binary blob buffers, in data URIs, or separate files not imported by Godot, this controls how the images are handled.
  func set_handle_binary_image(method: int) -> void: pass

  ## Sets the images in the state stored as an array of `Texture2D`s. This can be used during export. These are the images that the `GLTFTexture.src_image` index refers to.
  func set_images(images: Texture2D[]) -> void: pass

  ## Sets the `GLTFLight`s in the state. These are the lights that the `GLTFNode.light` index refers to.
  func set_lights(lights: GLTFLight[]) -> void: pass

  ## Set the materials for this `GLTFState`.
  func set_materials(materials: Material[]) -> void: pass

  ## Sets the `GLTFMesh`es in the state. These are the meshes that the `GLTFNode.mesh` index refers to.
  func set_meshes(meshes: GLTFMesh[]) -> void: pass

  ## Sets the `GLTFNode`s in the state. These are the nodes that `GLTFNode.children` and `root_nodes` refer to. Some of the nodes set here may not be generated in the Godot scene, or may generate multiple Godot scene nodes.
  func set_nodes(nodes: GLTFNode[]) -> void: pass

  ## Sets the `GLTFSkeleton`s in the state. These are the skeletons that the `GLTFNode.skeleton` index refers to.
  func set_skeletons(skeletons: GLTFSkeleton[]) -> void: pass

  ## Sets the `GLTFSkin`s in the state. These are the skins that the `GLTFNode.skin` index refers to.
  func set_skins(skins: GLTFSkin[]) -> void: pass

  ## Sets the array of texture samplers that are used by the textures contained in the glTF.
  func set_texture_samplers(texture_samplers: GLTFTextureSampler[]) -> void: pass

  ## Set the textures for this `GLTFState`.
  func set_textures(textures: GLTFTexture[]) -> void: pass

  ## Sets the unique animation names in the state. This is only used during the import process.
  func set_unique_animation_names(unique_animation_names: String[]) -> void: pass

  ## Sets the unique node names in the state. This is used in both the import process and export process.
  func set_unique_names(unique_names: String[]) -> void: pass

  ## The baking fps of the animation for either import or export.
  var bake_fps: float

  ## The folder path associated with this glTF data. This is used to find other files the glTF file references, like images or binary buffers. This will be set during import when appending from a file, and will be set during export when writing to a file.
  var base_path: String

  ## Raw binary buffers referenced by buffer views in this document.
  var buffers: PackedByteArray[]

  ## The copyright string in the asset header of the glTF file. This is set during import if present and export if non-empty. See the glTF asset header documentation for more information.
  var copyright: String

  ## Enable animation creation when converting this document to a scene.
  var create_animations: bool

  ## The file name associated with this glTF data. If it ends with `.gltf`, this is text-based glTF, otherwise this is binary GLB. This will be set during import when appending from a file, and will be set during export when writing to a file. If writing to a buffer, this will be an empty string.
  var filename: String

  ## The binary buffer attached to a .glb file.
  var glb_data: PackedByteArray

  ## When importing a glTF file with unimported raw binary images embedded inside of binary blob buffers, in data URIs, or separate files not imported by Godot, this controls how the images are handled. Images can be discarded, saved as separate files, or embedded in the scene lossily or losslessly. See `HandleBinaryImageMode` for options.
  var handle_binary_image_mode: int

  ## If `true`, forces all GLTFNodes in the document to be bones of a single `Skeleton3D` Godot node.
  var import_as_skeleton_bones: bool

  ## The original raw JSON document corresponding to this GLTFState.
  var json: Dictionary

  ## Major version from the glTF asset version.
  var major_version: int

  ## Minor version from the glTF asset version.
  var minor_version: int

  ## The root nodes of the glTF file. Typically, a glTF file will only have one scene, and therefore one root node. However, a glTF file may have multiple scenes and therefore multiple root nodes, which will be generated as siblings of each other and as children of the root node of the generated Godot scene.
  var root_nodes: PackedInt32Array

  ## The name of the scene. When importing, if not specified, this will be the file name. When exporting, if specified, the scene name will be saved to the glTF file.
  var scene_name: String

  ## Bind skin joints by name instead of numeric bone index.
  var use_named_skin_binds: bool

  ## When importing a glTF file with embedded binary images, discards all images and uses untextured materials in their place. Images stored as separate files in the `res://` folder are not affected by this; those will be used as Godot imported them.
  const HANDLE_BINARY_IMAGE_MODE_DISCARD_TEXTURES = 0

  ## When importing a glTF file with embedded binary images, extracts them and saves them to their own files. This allows the image to be imported by Godot's image importer, which can then have their import options customized by the user, including optionally compressing the image to VRAM texture formats.
  const HANDLE_BINARY_IMAGE_MODE_EXTRACT_TEXTURES = 1

  ## When importing a glTF file with embedded binary images, embeds textures VRAM compressed with Basis Universal into the generated scene. Images stored as separate files in the `res://` folder are not affected by this; those will be used as Godot imported them.
  const HANDLE_BINARY_IMAGE_MODE_EMBED_AS_BASISU = 2

  ## When importing a glTF file with embedded binary images, embeds textures compressed losslessly into the generated scene. Images stored as separate files in the `res://` folder are not affected by this; those will be used as Godot imported them.
  const HANDLE_BINARY_IMAGE_MODE_EMBED_AS_UNCOMPRESSED = 3

  ## Discards all embedded textures and uses untextured materials.
  const HANDLE_BINARY_DISCARD_TEXTURES = 0

  ## Extracts embedded textures to be reimported and compressed. Editor only. Acts as uncompressed at runtime.
  const HANDLE_BINARY_EXTRACT_TEXTURES = 1

  ## Embeds textures VRAM compressed with Basis Universal into the generated scene.
  const HANDLE_BINARY_EMBED_AS_BASISU = 2

  ## Embeds textures compressed losslessly into the generated scene, matching old behavior.
  const HANDLE_BINARY_EMBED_AS_UNCOMPRESSED = 3
