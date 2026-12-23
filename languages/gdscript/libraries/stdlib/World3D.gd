## A resource that holds all components of a 3D world, such as a visual scenario and a physics space.
class World3D extends Resource:

  ## The default `CameraAttributes` resource to use if none set on the `Camera3D`.
  var camera_attributes: CameraAttributes

  ## Direct access to the world's physics 3D space state. Used for querying current and potential collisions. When using multi-threaded physics, access is limited to `Node._physics_process` in the main thread.
  var direct_space_state: PhysicsDirectSpaceState3D

  ## The World3D's `Environment`.
  var environment: Environment

  ## The World3D's fallback environment will be used if `environment` fails or is missing.
  var fallback_environment: Environment

  ## The `RID` of this world's navigation map. Used by the `NavigationServer3D`.
  var navigation_map: RID

  ## The World3D's visual scenario.
  var scenario: RID

  ## The World3D's physics space.
  var space: RID
