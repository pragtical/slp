## Represents a glTF camera.
class GLTFCamera extends Resource:

  ## Creates a new GLTFCamera instance by parsing the given `Dictionary`.
  static func from_dictionary(dictionary: Dictionary) -> GLTFCamera: pass

  ## Create a new GLTFCamera instance from the given Godot `Camera3D` node.
  static func from_node(camera_node: Camera3D) -> GLTFCamera: pass

  ## Serializes this GLTFCamera instance into a `Dictionary`.
  func to_dictionary() -> Dictionary: pass

  ## Converts this GLTFCamera instance into a Godot `Camera3D` node.
  func to_node() -> Camera3D: pass

  ## The distance to the far culling boundary for this camera relative to its local Z axis, in meters. This maps to glTF's `zfar` property.
  var depth_far: float

  ## The distance to the near culling boundary for this camera relative to its local Z axis, in meters. This maps to glTF's `znear` property.
  var depth_near: float

  ## The FOV of the camera. This class and glTF define the camera FOV in radians, while Godot uses degrees. This maps to glTF's `yfov` property. This value is only used for perspective cameras, when `perspective` is `true`.
  var fov: float

  ## If `true`, the camera is in perspective mode. Otherwise, the camera is in orthographic/orthogonal mode. This maps to glTF's camera `type` property. See `Camera3D.projection` and the glTF spec for more information.
  var perspective: bool

  ## The size of the camera. This class and glTF define the camera size magnitude as a radius in meters, while Godot defines it as a diameter in meters. This maps to glTF's `ymag` property. This value is only used for orthographic/orthogonal cameras, when `perspective` is `false`.
  var size_mag: float
