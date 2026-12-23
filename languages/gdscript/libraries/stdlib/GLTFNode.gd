## glTF node class.
class GLTFNode extends Resource:

  ## Appends the given child node index to the `children` array.
  func append_child_index(child_index: int) -> void: pass

  ## Gets additional arbitrary data in this `GLTFNode` instance. This can be used to keep per-node state data in `GLTFDocumentExtension` classes, which is important because they are stateless.
  func get_additional_data(extension_name: StringName) -> Variant: pass

  ## Returns the `NodePath` that this GLTF node will have in the Godot scene tree after being imported. This is useful when importing glTF object model pointers with `GLTFObjectModelProperty`, for handling extensions such as `KHR_animation_pointer` or `KHR_interactivity`.
  func get_scene_node_path(gltf_state: GLTFState, handle_skeletons: bool = true) -> NodePath: pass

  ## Sets additional arbitrary data in this `GLTFNode` instance. This can be used to keep per-node state data in `GLTFDocumentExtension` classes, which is important because they are stateless.
  func set_additional_data(extension_name: StringName, additional_data: Variant) -> void: pass

  ## If this glTF node is a camera, the index of the `GLTFCamera` in the `GLTFState` that describes the camera's properties. If `-1`, this node is not a camera.
  var camera: int

  ## The indices of the child nodes in the `GLTFState`. If this glTF node has no children, this will be an empty array.
  var children: PackedInt32Array

  ## How deep into the node hierarchy this node is. A root node will have a height of 0, its children will have a height of 1, and so on. If -1, the height has not been calculated.
  var height: int

  ## If this glTF node is a light, the index of the `GLTFLight` in the `GLTFState` that describes the light's properties. If -1, this node is not a light.
  var light: int

  ## If this glTF node is a mesh, the index of the `GLTFMesh` in the `GLTFState` that describes the mesh's properties. If -1, this node is not a mesh.
  var mesh: int

  ## The original name of the node.
  var original_name: String

  ## The index of the parent node in the `GLTFState`. If -1, this node is a root node.
  var parent: int

  ## The position of the glTF node relative to its parent.
  var position: Vector3

  ## The rotation of the glTF node relative to its parent.
  var rotation: Quaternion

  ## The scale of the glTF node relative to its parent.
  var scale: Vector3

  ## If this glTF node has a skeleton, the index of the `GLTFSkeleton` in the `GLTFState` that describes the skeleton's properties. If -1, this node does not have a skeleton.
  var skeleton: int

  ## If this glTF node has a skin, the index of the `GLTFSkin` in the `GLTFState` that describes the skin's properties. If -1, this node does not have a skin.
  var skin: int

  ## If `true`, the GLTF node is visible. If `false`, the GLTF node is not visible. This is converted to the `Node3D.visible` property in the Godot scene, and is exported to `KHR_node_visibility` when `false`.
  var visible: bool

  ## The transform of the glTF node relative to its parent. This property is usually unused since the position, rotation, and scale properties are preferred.
  var xform: Transform3D
