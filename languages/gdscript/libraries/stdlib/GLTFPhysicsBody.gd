## Represents a glTF physics body.
class GLTFPhysicsBody extends Resource:

  ## Creates a new GLTFPhysicsBody instance by parsing the given `Dictionary` in the `OMI_physics_body` glTF extension format.
  static func from_dictionary(dictionary: Dictionary) -> GLTFPhysicsBody: pass

  ## Creates a new GLTFPhysicsBody instance from the given Godot `CollisionObject3D` node.
  static func from_node(body_node: CollisionObject3D) -> GLTFPhysicsBody: pass

  ## Serializes this GLTFPhysicsBody instance into a `Dictionary`. It will be in the format expected by the `OMI_physics_body` glTF extension.
  func to_dictionary() -> Dictionary: pass

  ## Converts this GLTFPhysicsBody instance into a Godot `CollisionObject3D` node.
  func to_node() -> CollisionObject3D: pass

  ## The angular velocity of the physics body, in radians per second. This is only used when the body type is "rigid" or "vehicle".
  var angular_velocity: Vector3

  ## The type of the body.
  var body_type: String

  ## The center of mass of the body, in meters. This is in local space relative to the body. By default, the center of the mass is the body's origin.
  var center_of_mass: Vector3

  ## The inertia strength of the physics body, in kilogram meter squared (kg⋅m²). This represents the inertia around the principle axes, the diagonal of the inertia tensor matrix. This is only used when the body type is "rigid" or "vehicle".
  var inertia_diagonal: Vector3

  ## The inertia orientation of the physics body. This defines the rotation of the inertia's principle axes relative to the object's local axes. This is only used when the body type is "rigid" or "vehicle" and `inertia_diagonal` is set to a non-zero value.
  var inertia_orientation: Quaternion

  ## The inertia tensor of the physics body, in kilogram meter squared (kg⋅m²). This is only used when the body type is "rigid" or "vehicle".
  var inertia_tensor: Basis

  ## The linear velocity of the physics body, in meters per second. This is only used when the body type is "rigid" or "vehicle".
  var linear_velocity: Vector3

  ## The mass of the physics body, in kilograms. This is only used when the body type is "rigid" or "vehicle".
  var mass: float
