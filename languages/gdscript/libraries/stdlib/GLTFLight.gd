## Represents a glTF light.
class GLTFLight extends Resource:

  ## Creates a new GLTFLight instance by parsing the given `Dictionary`.
  static func from_dictionary(dictionary: Dictionary) -> GLTFLight: pass

  ## Create a new GLTFLight instance from the given Godot `Light3D` node.
  static func from_node(light_node: Light3D) -> GLTFLight: pass

  ## Read the additional data for this `GLTFLight`.
  func get_additional_data(extension_name: StringName) -> Variant: pass

  ## Set the additional data for this `GLTFLight`.
  func set_additional_data(extension_name: StringName, additional_data: Variant) -> void: pass

  ## Serializes this GLTFLight instance into a `Dictionary`.
  func to_dictionary() -> Dictionary: pass

  ## Converts this GLTFLight instance into a Godot `Light3D` node.
  func to_node() -> Light3D: pass

  ## The `Color` of the light in linear space. Defaults to white. A black color causes the light to have no effect.
  var color: Color

  ## The inner angle of the cone in a spotlight. Must be less than or equal to the outer cone angle.
  var inner_cone_angle: float

  ## The intensity of the light. This is expressed in candelas (lumens per steradian) for point and spot lights, and lux (lumens per m²) for directional lights. When creating a Godot light, this value is converted to a unitless multiplier.
  var intensity: float

  ## The type of the light. The values accepted by Godot are "point", "spot", and "directional", which correspond to Godot's `OmniLight3D`, `SpotLight3D`, and `DirectionalLight3D` respectively.
  var light_type: String

  ## The outer angle of the cone in a spotlight. Must be greater than or equal to the inner angle.
  var outer_cone_angle: float

  ## The range of the light, beyond which the light has no effect. glTF lights with no range defined behave like physical lights (which have infinite range). When creating a Godot light, the range is clamped to `4096.0`.
  var range: float
