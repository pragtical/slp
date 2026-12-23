## A CPU-based 2D particle emitter.
class CPUParticles2D extends Node2D:

  ## Sets this node's properties to match a given `GPUParticles2D` node with an assigned `ParticleProcessMaterial`.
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

  ## Maximum initial rotation applied to each particle, in degrees.
  var angle_max: float

  ## Minimum equivalent of `angle_max`.
  var angle_min: float

  ## Each particle's angular velocity will vary along this `Curve`. Should be a unit `Curve`.
  var angular_velocity_curve: Curve

  ## Maximum initial angular velocity (rotation speed) applied to each particle in degrees per second.
  var angular_velocity_max: float

  ## Minimum equivalent of `angular_velocity_max`.
  var angular_velocity_min: float

  ## Each particle's animation offset will vary along this `Curve`. Should be a unit `Curve`.
  var anim_offset_curve: Curve

  ## Maximum animation offset that corresponds to frame index in the texture. `0` is the first frame, `1` is the last one. See `CanvasItemMaterial.particles_animation`.
  var anim_offset_max: float

  ## Minimum equivalent of `anim_offset_max`.
  var anim_offset_min: float

  ## Each particle's animation speed will vary along this `Curve`. Should be a unit `Curve`.
  var anim_speed_curve: Curve

  ## Maximum particle animation speed. Animation speed of `1` means that the particles will make full `0` to `1` offset cycle during lifetime, `2` means `2` cycles etc.
  var anim_speed_max: float

  ## Minimum equivalent of `anim_speed_max`.
  var anim_speed_min: float

  ## Each particle's initial color. If `texture` is defined, it will be multiplied by this color.
  var color: Color

  ## Each particle's initial color will vary along this `Gradient` (multiplied with `color`).
  var color_initial_ramp: Gradient

  ## Each particle's color will vary along this `Gradient` over its lifetime (multiplied with `color`).
  var color_ramp: Gradient

  ## Damping will vary along this `Curve`. Should be a unit `Curve`.
  var damping_curve: Curve

  ## The maximum rate at which particles lose velocity. For example value of `100` means that the particle will go from `100` velocity to `0` in `1` second.
  var damping_max: float

  ## Minimum equivalent of `damping_max`.
  var damping_min: float

  ## Unit vector specifying the particles' emission direction.
  var direction: Vector2

  ## Particle draw order.
  var draw_order: int

  ## Sets the `Color`s to modulate particles by when using `EMISSION_SHAPE_POINTS` or `EMISSION_SHAPE_DIRECTED_POINTS`.
  var emission_colors: PackedColorArray

  ## Sets the direction the particles will be emitted in when using `EMISSION_SHAPE_DIRECTED_POINTS`.
  var emission_normals: PackedVector2Array

  ## Sets the initial positions to spawn particles when using `EMISSION_SHAPE_POINTS` or `EMISSION_SHAPE_DIRECTED_POINTS`.
  var emission_points: PackedVector2Array

  ## The rectangle's extents if `emission_shape` is set to `EMISSION_SHAPE_RECTANGLE`.
  var emission_rect_extents: Vector2

  ## The ring's inner radius if `emission_shape` is set to `EMISSION_SHAPE_RING`.
  var emission_ring_inner_radius: float

  ## The ring's outer radius if `emission_shape` is set to `EMISSION_SHAPE_RING`.
  var emission_ring_radius: float

  ## Particles will be emitted inside this region.
  var emission_shape: int

  ## The sphere's radius if `emission_shape` is set to `EMISSION_SHAPE_SPHERE`.
  var emission_sphere_radius: float

  ## If `true`, particles are being emitted. `emitting` can be used to start and stop particles from emitting. However, if `one_shot` is `true` setting `emitting` to `true` will not restart the emission cycle until after all active particles finish processing. You can use the `finished` signal to be notified once all active particles finish processing.
  var emitting: bool

  ## How rapidly particles in an emission cycle are emitted. If greater than `0`, there will be a gap in emissions before the next cycle begins.
  var explosiveness: float

  ## The particle system's frame rate is fixed to a value. For example, changing the value to 2 will make the particles render at 2 frames per second. Note this does not slow down the simulation of the particle system itself.
  var fixed_fps: int

  ## If `true`, results in fractional delta calculation which has a smoother particles display effect.
  var fract_delta: bool

  ## Gravity applied to every particle.
  var gravity: Vector2

  ## Each particle's hue will vary along this `Curve`. Should be a unit `Curve`.
  var hue_variation_curve: Curve

  ## Maximum initial hue variation applied to each particle. It will shift the particle color's hue.
  var hue_variation_max: float

  ## Minimum equivalent of `hue_variation_max`.
  var hue_variation_min: float

  ## Maximum initial velocity magnitude for each particle. Direction comes from `direction` and `spread`.
  var initial_velocity_max: float

  ## Minimum equivalent of `initial_velocity_max`.
  var initial_velocity_min: float

  ## Amount of time each particle will exist.
  var lifetime: float

  ## Particle lifetime randomness ratio.
  var lifetime_randomness: float

  ## Each particle's linear acceleration will vary along this `Curve`. Should be a unit `Curve`.
  var linear_accel_curve: Curve

  ## Maximum linear acceleration applied to each particle in the direction of motion.
  var linear_accel_max: float

  ## Minimum equivalent of `linear_accel_max`.
  var linear_accel_min: float

  ## If `true`, particles use the parent node's coordinate space (known as local coordinates). This will cause particles to move and rotate along the `CPUParticles2D` node (and its parents) when it is moved or rotated. If `false`, particles use global coordinates; they will not move or rotate along the `CPUParticles2D` node (and its parents) when it is moved or rotated.
  var local_coords: bool

  ## If `true`, only one emission cycle occurs. If set `true` during a cycle, emission will stop at the cycle's end.
  var one_shot: bool

  ## Each particle's orbital velocity will vary along this `Curve`. Should be a unit `Curve`.
  var orbit_velocity_curve: Curve

  ## Maximum orbital velocity applied to each particle. Makes the particles circle around origin. Specified in number of full rotations around origin per second.
  var orbit_velocity_max: float

  ## Minimum equivalent of `orbit_velocity_max`.
  var orbit_velocity_min: float

  ## Align Y axis of particle with the direction of its velocity.
  var particle_flag_align_y: bool

  ## Overrides `Node.physics_interpolation_mode` on `CPUParticles2D`. Defaults to `2`.
  var physics_interpolation_mode: int

  ## Particle system starts as if it had already run for this many seconds.
  var preprocess: float

  ## Each particle's radial acceleration will vary along this `Curve`. Should be a unit `Curve`.
  var radial_accel_curve: Curve

  ## Maximum radial acceleration applied to each particle. Makes particle accelerate away from the origin or towards it if negative.
  var radial_accel_max: float

  ## Minimum equivalent of `radial_accel_max`.
  var radial_accel_min: float

  ## Emission lifetime randomness ratio.
  var randomness: float

  ## Each particle's scale will vary along this `Curve`. Should be a unit `Curve`.
  var scale_amount_curve: Curve

  ## Maximum initial scale applied to each particle.
  var scale_amount_max: float

  ## Minimum equivalent of `scale_amount_max`.
  var scale_amount_min: float

  ## Each particle's horizontal scale will vary along this `Curve`. Should be a unit `Curve`.
  var scale_curve_x: Curve

  ## Each particle's vertical scale will vary along this `Curve`. Should be a unit `Curve`.
  var scale_curve_y: Curve

  ## Sets the random seed used by the particle system. Only effective if `use_fixed_seed` is `true`.
  var seed: int

  ## Particle system's running speed scaling ratio. A value of `0` can be used to pause the particles.
  var speed_scale: float

  ## If `true`, the scale curve will be split into x and y components. See `scale_curve_x` and `scale_curve_y`.
  var split_scale: bool

  ## Each particle's initial direction range from `+spread` to `-spread` degrees.
  var spread: float

  ## Each particle's tangential acceleration will vary along this `Curve`. Should be a unit `Curve`.
  var tangential_accel_curve: Curve

  ## Maximum tangential acceleration applied to each particle. Tangential acceleration is perpendicular to the particle's velocity giving the particles a swirling motion.
  var tangential_accel_max: float

  ## Minimum equivalent of `tangential_accel_max`.
  var tangential_accel_min: float

  ## Particle texture. If `null`, particles will be squares.
  var texture: Texture2D

  ## If `true`, particles will use the same seed for every simulation using the seed defined in `seed`. This is useful for situations where the visual outcome should be consistent across replays, for example when using Movie Maker mode.
  var use_fixed_seed: bool

  ## Particles are drawn in the order emitted.
  const DRAW_ORDER_INDEX = 0

  ## Particles are drawn in order of remaining lifetime. In other words, the particle with the highest lifetime is drawn at the front.
  const DRAW_ORDER_LIFETIME = 1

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

  ## Present for consistency with 3D particle nodes, not used in 2D.
  const PARTICLE_FLAG_ROTATE_Y = 1

  ## Present for consistency with 3D particle nodes, not used in 2D.
  const PARTICLE_FLAG_DISABLE_Z = 2

  ## Represents the size of the `ParticleFlags` enum.
  const PARTICLE_FLAG_MAX = 3

  ## All particles will be emitted from a single point.
  const EMISSION_SHAPE_POINT = 0

  ## Particles will be emitted in the volume of a sphere flattened to two dimensions.
  const EMISSION_SHAPE_SPHERE = 1

  ## Particles will be emitted on the surface of a sphere flattened to two dimensions.
  const EMISSION_SHAPE_SPHERE_SURFACE = 2

  ## Particles will be emitted in the area of a rectangle.
  const EMISSION_SHAPE_RECTANGLE = 3

  ## Particles will be emitted at a position chosen randomly among `emission_points`. Particle color will be modulated by `emission_colors`.
  const EMISSION_SHAPE_POINTS = 4

  ## Particles will be emitted at a position chosen randomly among `emission_points`. Particle velocity and rotation will be set based on `emission_normals`. Particle color will be modulated by `emission_colors`.
  const EMISSION_SHAPE_DIRECTED_POINTS = 5

  ## Particles will be emitted in the area of a ring parameterized by its outer and inner radius.
  const EMISSION_SHAPE_RING = 6

  ## Represents the size of the `EmissionShape` enum.
  const EMISSION_SHAPE_MAX = 7
