## A CPU-based 3D particle emitter.
class CPUParticles3D extends GeometryInstance3D:

  ## Returns the axis-aligned bounding box that contains all the particles that are active in the current frame.
  func capture_aabb() -> AABB: pass

  ## Sets this node's properties to match a given `GPUParticles3D` node with an assigned `ParticleProcessMaterial`.
  func convert_from_particles(particles: Node) -> void: pass

  ## Returns the `Curve` of the parameter specified by `Parameter`.
  func get_param_curve(param: int) -> Curve: pass

  ## Returns the maximum value range for the given parameter.
  func get_param_max(param: int) -> float: pass

  ## Returns the minimum value range for the given parameter.
  func get_param_min(param: int) -> float: pass

  ## Returns the enabled state of the given particle flag.
  func get_particle_flag(particle_flag: int) -> bool: pass

  ## Requests the particles to process for extra process time during a single frame.
  func request_particles_process(process_time: float, process_time_residual: float = 0.0) -> void: pass

  ## Restarts the particle emitter.
  func restart(keep_seed: bool = false) -> void: pass

  ## Sets the `Curve` of the parameter specified by `Parameter`. Should be a unit `Curve`.
  func set_param_curve(param: int, curve: Curve) -> void: pass

  ## Sets the maximum value for the given parameter.
  func set_param_max(param: int, value: float) -> void: pass

  ## Sets the minimum value for the given parameter.
  func set_param_min(param: int, value: float) -> void: pass

  ## Enables or disables the given particle flag.
  func set_particle_flag(particle_flag: int, enable: bool) -> void: pass

  ## Emitted when all active particles have finished processing. When `one_shot` is disabled, particles will process continuously, so this is never emitted.
  signal finished()

  ## Number of particles emitted in one emission cycle.
  var amount: int

  ## Each particle's rotation will be animated along this `Curve`. Should be a unit `Curve`.
  var angle_curve: Curve

  ## Maximum angle.
  var angle_max: float

  ## Minimum angle.
  var angle_min: float

  ## Each particle's angular velocity (rotation speed) will vary along this `Curve` over its lifetime. Should be a unit `Curve`.
  var angular_velocity_curve: Curve

  ## Maximum initial angular velocity (rotation speed) applied to each particle in degrees per second.
  var angular_velocity_max: float

  ## Minimum initial angular velocity (rotation speed) applied to each particle in degrees per second.
  var angular_velocity_min: float

  ## Each particle's animation offset will vary along this `Curve`. Should be a unit `Curve`.
  var anim_offset_curve: Curve

  ## Maximum animation offset.
  var anim_offset_max: float

  ## Minimum animation offset.
  var anim_offset_min: float

  ## Each particle's animation speed will vary along this `Curve`. Should be a unit `Curve`.
  var anim_speed_curve: Curve

  ## Maximum particle animation speed.
  var anim_speed_max: float

  ## Minimum particle animation speed.
  var anim_speed_min: float

  ## Each particle's initial color.
  var color: Color

  ## Each particle's initial color will vary along this `Gradient` (multiplied with `color`).
  var color_initial_ramp: Gradient

  ## Each particle's color will vary along this `Gradient` over its lifetime (multiplied with `color`).
  var color_ramp: Gradient

  ## Damping will vary along this `Curve`. Should be a unit `Curve`.
  var damping_curve: Curve

  ## Maximum damping.
  var damping_max: float

  ## Minimum damping.
  var damping_min: float

  ## Unit vector specifying the particles' emission direction.
  var direction: Vector3

  ## Particle draw order.
  var draw_order: int

  ## The rectangle's extents if `emission_shape` is set to `EMISSION_SHAPE_BOX`.
  var emission_box_extents: Vector3

  ## Sets the `Color`s to modulate particles by when using `EMISSION_SHAPE_POINTS` or `EMISSION_SHAPE_DIRECTED_POINTS`.
  var emission_colors: PackedColorArray

  ## Sets the direction the particles will be emitted in when using `EMISSION_SHAPE_DIRECTED_POINTS`.
  var emission_normals: PackedVector3Array

  ## Sets the initial positions to spawn particles when using `EMISSION_SHAPE_POINTS` or `EMISSION_SHAPE_DIRECTED_POINTS`.
  var emission_points: PackedVector3Array

  ## The axis of the ring when using the emitter `EMISSION_SHAPE_RING`.
  var emission_ring_axis: Vector3

  ## The angle of the cone when using the emitter `EMISSION_SHAPE_RING`. The default angle of 90 degrees results in a ring, while an angle of 0 degrees results in a cone. Intermediate values will result in a ring where one end is larger than the other.
  var emission_ring_cone_angle: float

  ## The height of the ring when using the emitter `EMISSION_SHAPE_RING`.
  var emission_ring_height: float

  ## The inner radius of the ring when using the emitter `EMISSION_SHAPE_RING`.
  var emission_ring_inner_radius: float

  ## The radius of the ring when using the emitter `EMISSION_SHAPE_RING`.
  var emission_ring_radius: float

  ## Particles will be emitted inside this region.
  var emission_shape: int

  ## The sphere's radius if `EmissionShape` is set to `EMISSION_SHAPE_SPHERE`.
  var emission_sphere_radius: float

  ## If `true`, particles are being emitted. `emitting` can be used to start and stop particles from emitting. However, if `one_shot` is `true` setting `emitting` to `true` will not restart the emission cycle until after all active particles finish processing. You can use the `finished` signal to be notified once all active particles finish processing.
  var emitting: bool

  ## How rapidly particles in an emission cycle are emitted. If greater than `0`, there will be a gap in emissions before the next cycle begins.
  var explosiveness: float

  ## The particle system's frame rate is fixed to a value. For example, changing the value to 2 will make the particles render at 2 frames per second. Note this does not slow down the particle system itself.
  var fixed_fps: int

  ## Amount of `spread` in Y/Z plane. A value of `1` restricts particles to X/Z plane.
  var flatness: float

  ## If `true`, results in fractional delta calculation which has a smoother particles display effect.
  var fract_delta: bool

  ## Gravity applied to every particle.
  var gravity: Vector3

  ## Each particle's hue will vary along this `Curve`. Should be a unit `Curve`.
  var hue_variation_curve: Curve

  ## Maximum hue variation.
  var hue_variation_max: float

  ## Minimum hue variation.
  var hue_variation_min: float

  ## Maximum value of the initial velocity.
  var initial_velocity_max: float

  ## Minimum value of the initial velocity.
  var initial_velocity_min: float

  ## Amount of time each particle will exist.
  var lifetime: float

  ## Particle lifetime randomness ratio.
  var lifetime_randomness: float

  ## Each particle's linear acceleration will vary along this `Curve`. Should be a unit `Curve`.
  var linear_accel_curve: Curve

  ## Maximum linear acceleration.
  var linear_accel_max: float

  ## Minimum linear acceleration.
  var linear_accel_min: float

  ## If `true`, particles use the parent node's coordinate space (known as local coordinates). This will cause particles to move and rotate along the `CPUParticles3D` node (and its parents) when it is moved or rotated. If `false`, particles use global coordinates; they will not move or rotate along the `CPUParticles3D` node (and its parents) when it is moved or rotated.
  var local_coords: bool

  ## The `Mesh` used for each particle. If `null`, particles will be spheres.
  var mesh: Mesh

  ## If `true`, only one emission cycle occurs. If set `true` during a cycle, emission will stop at the cycle's end.
  var one_shot: bool

  ## Each particle's orbital velocity will vary along this `Curve`. Should be a unit `Curve`.
  var orbit_velocity_curve: Curve

  ## Maximum orbit velocity.
  var orbit_velocity_max: float

  ## Minimum orbit velocity.
  var orbit_velocity_min: float

  ## Align Y axis of particle with the direction of its velocity.
  var particle_flag_align_y: bool

  ## If `true`, particles will not move on the Z axis.
  var particle_flag_disable_z: bool

  ## If `true`, particles rotate around Y axis by `angle_min`.
  var particle_flag_rotate_y: bool

  ## Particle system starts as if it had already run for this many seconds.
  var preprocess: float

  ## Each particle's radial acceleration will vary along this `Curve`. Should be a unit `Curve`.
  var radial_accel_curve: Curve

  ## Maximum radial acceleration.
  var radial_accel_max: float

  ## Minimum radial acceleration.
  var radial_accel_min: float

  ## Emission lifetime randomness ratio.
  var randomness: float

  ## Each particle's scale will vary along this `Curve`. Should be a unit `Curve`.
  var scale_amount_curve: Curve

  ## Maximum scale.
  var scale_amount_max: float

  ## Minimum scale.
  var scale_amount_min: float

  ## Curve for the scale over life, along the x axis.
  var scale_curve_x: Curve

  ## Curve for the scale over life, along the y axis.
  var scale_curve_y: Curve

  ## Curve for the scale over life, along the z axis.
  var scale_curve_z: Curve

  ## Sets the random seed used by the particle system. Only effective if `use_fixed_seed` is `true`.
  var seed: int

  ## Particle system's running speed scaling ratio. A value of `0` can be used to pause the particles.
  var speed_scale: float

  ## If set to `true`, three different scale curves can be specified, one per scale axis.
  var split_scale: bool

  ## Each particle's initial direction range from `+spread` to `-spread` degrees. Applied to X/Z plane and Y/Z planes.
  var spread: float

  ## Each particle's tangential acceleration will vary along this `Curve`. Should be a unit `Curve`.
  var tangential_accel_curve: Curve

  ## Maximum tangent acceleration.
  var tangential_accel_max: float

  ## Minimum tangent acceleration.
  var tangential_accel_min: float

  ## If `true`, particles will use the same seed for every simulation using the seed defined in `seed`. This is useful for situations where the visual outcome should be consistent across replays, for example when using Movie Maker mode.
  var use_fixed_seed: bool

  ## The `AABB` that determines the node's region which needs to be visible on screen for the particle system to be active.
  var visibility_aabb: AABB

  ## Particles are drawn in the order emitted.
  const DRAW_ORDER_INDEX = 0

  ## Particles are drawn in order of remaining lifetime. In other words, the particle with the highest lifetime is drawn at the front.
  const DRAW_ORDER_LIFETIME = 1

  ## Particles are drawn in order of depth.
  const DRAW_ORDER_VIEW_DEPTH = 2

  ## Use with `set_param_min`, `set_param_max`, and `set_param_curve` to set initial velocity properties.
  const PARAM_INITIAL_LINEAR_VELOCITY = 0

  ## Use with `set_param_min`, `set_param_max`, and `set_param_curve` to set angular velocity properties.
  const PARAM_ANGULAR_VELOCITY = 1

  ## Use with `set_param_min`, `set_param_max`, and `set_param_curve` to set orbital velocity properties.
  const PARAM_ORBIT_VELOCITY = 2

  ## Use with `set_param_min`, `set_param_max`, and `set_param_curve` to set linear acceleration properties.
  const PARAM_LINEAR_ACCEL = 3

  ## Use with `set_param_min`, `set_param_max`, and `set_param_curve` to set radial acceleration properties.
  const PARAM_RADIAL_ACCEL = 4

  ## Use with `set_param_min`, `set_param_max`, and `set_param_curve` to set tangential acceleration properties.
  const PARAM_TANGENTIAL_ACCEL = 5

  ## Use with `set_param_min`, `set_param_max`, and `set_param_curve` to set damping properties.
  const PARAM_DAMPING = 6

  ## Use with `set_param_min`, `set_param_max`, and `set_param_curve` to set angle properties.
  const PARAM_ANGLE = 7

  ## Use with `set_param_min`, `set_param_max`, and `set_param_curve` to set scale properties.
  const PARAM_SCALE = 8

  ## Use with `set_param_min`, `set_param_max`, and `set_param_curve` to set hue variation properties.
  const PARAM_HUE_VARIATION = 9

  ## Use with `set_param_min`, `set_param_max`, and `set_param_curve` to set animation speed properties.
  const PARAM_ANIM_SPEED = 10

  ## Use with `set_param_min`, `set_param_max`, and `set_param_curve` to set animation offset properties.
  const PARAM_ANIM_OFFSET = 11

  ## Represents the size of the `Parameter` enum.
  const PARAM_MAX = 12

  ## Use with `set_particle_flag` to set `particle_flag_align_y`.
  const PARTICLE_FLAG_ALIGN_Y_TO_VELOCITY = 0

  ## Use with `set_particle_flag` to set `particle_flag_rotate_y`.
  const PARTICLE_FLAG_ROTATE_Y = 1

  ## Use with `set_particle_flag` to set `particle_flag_disable_z`.
  const PARTICLE_FLAG_DISABLE_Z = 2

  ## Represents the size of the `ParticleFlags` enum.
  const PARTICLE_FLAG_MAX = 3

  ## All particles will be emitted from a single point.
  const EMISSION_SHAPE_POINT = 0

  ## Particles will be emitted in the volume of a sphere.
  const EMISSION_SHAPE_SPHERE = 1

  ## Particles will be emitted on the surface of a sphere.
  const EMISSION_SHAPE_SPHERE_SURFACE = 2

  ## Particles will be emitted in the volume of a box.
  const EMISSION_SHAPE_BOX = 3

  ## Particles will be emitted at a position chosen randomly among `emission_points`. Particle color will be modulated by `emission_colors`.
  const EMISSION_SHAPE_POINTS = 4

  ## Particles will be emitted at a position chosen randomly among `emission_points`. Particle velocity and rotation will be set based on `emission_normals`. Particle color will be modulated by `emission_colors`.
  const EMISSION_SHAPE_DIRECTED_POINTS = 5

  ## Particles will be emitted in a ring or cylinder.
  const EMISSION_SHAPE_RING = 6

  ## Represents the size of the `EmissionShape` enum.
  const EMISSION_SHAPE_MAX = 7
