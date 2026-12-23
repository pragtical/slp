## A 3D particle emitter.
class GPUParticles3D extends GeometryInstance3D:

  ## Returns the axis-aligned bounding box that contains all the particles that are active in the current frame.
  func capture_aabb() -> AABB: pass

  ## Sets this node's properties to match a given `CPUParticles3D` node.
  func convert_from_particles(particles: Node) -> void: pass

  ## Emits a single particle. Whether `xform`, `velocity`, `color` and `custom` are applied depends on the value of `flags`. See `EmitFlags`.
  func emit_particle(xform: Transform3D, velocity: Vector3, color: Color, custom: Color, flags: int) -> void: pass

  ## Returns the `Mesh` that is drawn at index `pass`.
  func get_draw_pass_mesh(pass: int) -> Mesh: pass

  ## Requests the particles to process for extra process time during a single frame.
  func request_particles_process(process_time: float, process_time_residual: float = 0.0) -> void: pass

  ## Restarts the particle emission cycle, clearing existing particles. To avoid particles vanishing from the viewport, wait for the `finished` signal before calling.
  func restart(keep_seed: bool = false) -> void: pass

  ## Sets the `Mesh` that is drawn at index `pass`.
  func set_draw_pass_mesh(pass: int, mesh: Mesh) -> void: pass

  ## Emitted when all active particles have finished processing. To immediately restart the emission cycle, call `restart`.
  signal finished()

  ## The number of particles to emit in one emission cycle. The effective emission rate is `(amount * amount_ratio) / lifetime` particles per second. Higher values will increase GPU requirements, even if not all particles are visible at a given time or if `amount_ratio` is decreased.
  var amount: int

  ## The ratio of particles that should actually be emitted. If set to a value lower than `1.0`, this will set the amount of emitted particles throughout the lifetime to `amount * amount_ratio`. Unlike changing `amount`, changing `amount_ratio` while emitting does not affect already-emitted particles and doesn't cause the particle system to restart. `amount_ratio` can be used to create effects that make the number of emitted particles vary over time.
  var amount_ratio: float

  ## The base diameter for particle collision in meters. If particles appear to sink into the ground when colliding, increase this value. If particles appear to float when colliding, decrease this value. Only effective if `ParticleProcessMaterial.collision_mode` is `ParticleProcessMaterial.COLLISION_RIGID` or `ParticleProcessMaterial.COLLISION_HIDE_ON_CONTACT`.
  var collision_base_size: float

  ## Particle draw order.
  var draw_order: int

  ## `Mesh` that is drawn for the first draw pass.
  var draw_pass_1: Mesh

  ## `Mesh` that is drawn for the second draw pass.
  var draw_pass_2: Mesh

  ## `Mesh` that is drawn for the third draw pass.
  var draw_pass_3: Mesh

  ## `Mesh` that is drawn for the fourth draw pass.
  var draw_pass_4: Mesh

  ## The number of draw passes when rendering particles.
  var draw_passes: int

  ## Defines a skin to use with particle trails when `trail_enabled` is enabled. It will apply this skin to a skinned mesh assigned as a draw pass. This should be left empty if using `RibbonTrailMesh` or `TubeTrailMesh`.
  var draw_skin: Skin

  ## If `true`, particles are being emitted. `emitting` can be used to start and stop particles from emitting. However, if `one_shot` is `true` setting `emitting` to `true` will not restart the emission cycle unless all active particles have finished processing. Use the `finished` signal to be notified once all active particles finish processing.
  var emitting: bool

  ## Time ratio between each emission. If `0`, particles are emitted continuously. If `1`, all particles are emitted simultaneously.
  var explosiveness: float

  ## The particle system's frame rate is fixed to a value. For example, changing the value to 2 will make the particles render at 2 frames per second. Note this does not slow down the simulation of the particle system itself.
  var fixed_fps: int

  ## If `true`, results in fractional delta calculation which has a smoother particles display effect.
  var fract_delta: bool

  ## Causes all the particles in this node to interpolate towards the end of their lifetime.
  var interp_to_end: float

  ## Enables particle interpolation, which makes the particle movement smoother when their `fixed_fps` is lower than the screen refresh rate.
  var interpolate: bool

  ## The amount of time each particle will exist (in seconds). The effective emission rate is `(amount * amount_ratio) / lifetime` particles per second.
  var lifetime: float

  ## If `true`, particles use the parent node's coordinate space (known as local coordinates). This will cause particles to move and rotate along the `GPUParticles3D` node (and its parents) when it is moved or rotated. If `false`, particles use global coordinates; they will not move or rotate along the `GPUParticles3D` node (and its parents) when it is moved or rotated.
  var local_coords: bool

  ## If `true`, only the number of particles equal to `amount` will be emitted.
  var one_shot: bool

  ## Amount of time to preprocess the particles before animation starts. Lets you start the animation some time after particles have started emitting.
  var preprocess: float

  ## `Material` for processing particles. Can be a `ParticleProcessMaterial` or a `ShaderMaterial`.
  var process_material: Material

  ## Emission randomness ratio.
  var randomness: float

  ## Sets the random seed used by the particle system. Only effective if `use_fixed_seed` is `true`.
  var seed: int

  ## Speed scaling ratio. A value of `0` can be used to pause the particles.
  var speed_scale: float

  ## Path to another `GPUParticles3D` node that will be used as a subemitter (see `ParticleProcessMaterial.sub_emitter_mode`). Subemitters can be used to achieve effects such as fireworks, sparks on collision, bubbles popping into water drops, and more.
  var sub_emitter: NodePath

  ## If `true`, enables particle trails using a mesh skinning system. Designed to work with `RibbonTrailMesh` and `TubeTrailMesh` or with a custom skinned mesh if `draw_skin` is set.
  var trail_enabled: bool

  ## The amount of time the particle's trail should represent (in seconds). Only effective if `trail_enabled` is `true`.
  var trail_lifetime: float

  ## The alignment of particles. Use this for billboarding and aligning to velocity.
  var transform_align: int

  ## When using transform align local billboard, which axis to use for the billboarding. Supports only X or Y.
  var transform_align_axis: int

  ## In the case of billboarded particles, which custom channel to read from to calculate their angle.
  var transform_align_channel_filter: int

  ## If `true`, particles will use the same seed for every simulation using the seed defined in `seed`. This is useful for situations where the visual outcome should be consistent across replays, for example when using Movie Maker mode.
  var use_fixed_seed: bool

  ## The `AABB` that determines the node's region which needs to be visible on screen for the particle system to be active. `GeometryInstance3D.extra_cull_margin` is added on each of the AABB's axes. Particle collisions and attraction will only occur within this area.
  var visibility_aabb: AABB

  ## Particles are drawn in the order emitted.
  const DRAW_ORDER_INDEX = 0

  ## Particles are drawn in order of remaining lifetime. In other words, the particle with the highest lifetime is drawn at the front.
  const DRAW_ORDER_LIFETIME = 1

  ## Particles are drawn in reverse order of remaining lifetime. In other words, the particle with the lowest lifetime is drawn at the front.
  const DRAW_ORDER_REVERSE_LIFETIME = 2

  ## Particles are drawn in order of depth.
  const DRAW_ORDER_VIEW_DEPTH = 3

  ## Particle starts at the specified position.
  const EMIT_FLAG_POSITION = 1

  ## Particle starts with specified rotation and scale.
  const EMIT_FLAG_ROTATION_SCALE = 2

  ## Particle starts with the specified velocity vector, which defines the emission direction and speed.
  const EMIT_FLAG_VELOCITY = 4

  ## Particle starts with specified color.
  const EMIT_FLAG_COLOR = 8

  ## Particle starts with specified `CUSTOM` data.
  const EMIT_FLAG_CUSTOM = 16

  ## Maximum number of draw passes supported.
  const MAX_DRAW_PASSES = 4

  ## Do not align particle transforms relative to the camera or velocity.
  const TRANSFORM_ALIGN_DISABLED = 0

  ## Align each particle's Z axis to face the camera.
  const TRANSFORM_ALIGN_Z_BILLBOARD = 1

  ## Align each particle's Y axis to the velocity vector.
  const TRANSFORM_ALIGN_Y_TO_VELOCITY = 2

  ## Align each particle's Z axis to face the camera and Y axis to the velocity vector.
  const TRANSFORM_ALIGN_Z_BILLBOARD_Y_TO_VELOCITY = 3

  ## Align each particle's Z axis to face the camera, while preserving a given axis (X or Y).
  const TRANSFORM_ALIGN_LOCAL_BILLBOARD = 4
