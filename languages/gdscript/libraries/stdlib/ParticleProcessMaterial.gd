## Holds a particle configuration for `GPUParticles2D` or `GPUParticles3D` nodes.
class ParticleProcessMaterial extends Material:

  ## Returns the minimum and maximum values of the given `param` as a vector.
  func get_param(param: int) -> Vector2: pass

  ## Returns the maximum value range for the given parameter.
  func get_param_max(param: int) -> float: pass

  ## Returns the minimum value range for the given parameter.
  func get_param_min(param: int) -> float: pass

  ## Returns the `Texture2D` used by the specified parameter.
  func get_param_texture(param: int) -> Texture2D: pass

  ## Returns `true` if the specified particle flag is enabled.
  func get_particle_flag(particle_flag: int) -> bool: pass

  ## Sets the minimum and maximum values of the given `param`.
  func set_param(param: int, value: Vector2) -> void: pass

  ## Sets the maximum value range for the given parameter.
  func set_param_max(param: int, value: float) -> void: pass

  ## Sets the minimum value range for the given parameter.
  func set_param_min(param: int, value: float) -> void: pass

  ## Sets the `Texture2D` for the specified `Parameter`.
  func set_param_texture(param: int, texture: Texture2D) -> void: pass

  ## Sets the `particle_flag` to `enable`.
  func set_particle_flag(particle_flag: int, enable: bool) -> void: pass

  ## Emitted when this material's emission shape is changed in any way. This includes changes to `emission_shape`, `emission_shape_scale`, or `emission_sphere_radius`, and any other property that affects the emission shape's offset, size, scale, or orientation.
  signal emission_shape_changed()

  ## The alpha value of each particle's color will be multiplied by this `CurveTexture` over its lifetime.
  var alpha_curve: Texture2D

  ## Each particle's rotation will be animated along this `CurveTexture`.
  var angle_curve: Texture2D

  ## Maximum initial rotation applied to each particle, in degrees.
  var angle_max: float

  ## Minimum equivalent of `angle_max`.
  var angle_min: float

  ## Each particle's angular velocity (rotation speed) will vary along this `CurveTexture` over its lifetime.
  var angular_velocity_curve: Texture2D

  ## Maximum initial angular velocity (rotation speed) applied to each particle in degrees per second.
  var angular_velocity_max: float

  ## Minimum equivalent of `angular_velocity_max`.
  var angular_velocity_min: float

  ## Each particle's animation offset will vary along this `CurveTexture`.
  var anim_offset_curve: Texture2D

  ## Maximum animation offset that corresponds to frame index in the texture. `0` is the first frame, `1` is the last one. See `CanvasItemMaterial.particles_animation`.
  var anim_offset_max: float

  ## Minimum equivalent of `anim_offset_max`.
  var anim_offset_min: float

  ## Each particle's animation speed will vary along this `CurveTexture`.
  var anim_speed_curve: Texture2D

  ## Maximum particle animation speed. Animation speed of `1` means that the particles will make full `0` to `1` offset cycle during lifetime, `2` means `2` cycles etc.
  var anim_speed_max: float

  ## Minimum equivalent of `anim_speed_max`.
  var anim_speed_min: float

  ## If `true`, interaction with particle attractors is enabled. In 3D, attraction only occurs within the area defined by the `GPUParticles3D` node's `GPUParticles3D.visibility_aabb`.
  var attractor_interaction_enabled: bool

  ## The particles' bounciness. Values range from `0` (no bounce) to `1` (full bounciness). Only effective if `collision_mode` is `COLLISION_RIGID`.
  var collision_bounce: float

  ## The particles' friction. Values range from `0` (frictionless) to `1` (maximum friction). Only effective if `collision_mode` is `COLLISION_RIGID`.
  var collision_friction: float

  ## The particles' collision mode.
  var collision_mode: int

  ## If `true`, `GPUParticles3D.collision_base_size` is multiplied by the particle's effective scale (see `scale_min`, `scale_max`, `scale_curve`, and `scale_over_velocity_curve`).
  var collision_use_scale: bool

  ## Each particle's initial color. If the `GPUParticles2D`'s `texture` is defined, it will be multiplied by this color.
  var color: Color

  ## Each particle's initial color will vary along this `GradientTexture1D` (multiplied with `color`).
  var color_initial_ramp: Texture2D

  ## Each particle's color will vary along this `GradientTexture1D` over its lifetime (multiplied with `color`).
  var color_ramp: Texture2D

  ## Damping will vary along this `CurveTexture`.
  var damping_curve: Texture2D

  ## The maximum rate at which particles lose velocity. For example value of `100` means that the particle will go from `100` velocity to `0` in `1` second.
  var damping_max: float

  ## Minimum equivalent of `damping_max`.
  var damping_min: float

  ## Unit vector specifying the particles' emission direction.
  var direction: Vector3

  ## A curve that specifies the velocity along each of the axes of the particle system along its lifetime.
  var directional_velocity_curve: Texture2D

  ## Maximum directional velocity value, which is multiplied by `directional_velocity_curve`.
  var directional_velocity_max: float

  ## Minimum directional velocity value, which is multiplied by `directional_velocity_curve`.
  var directional_velocity_min: float

  ## The box's extents if `emission_shape` is set to `EMISSION_SHAPE_BOX`.
  var emission_box_extents: Vector3

  ## Particle color will be modulated by color determined by sampling this texture at the same point as the `emission_point_texture`.
  var emission_color_texture: Texture2D

  ## Each particle's color will be multiplied by this `CurveTexture` over its lifetime.
  var emission_curve: Texture2D

  ## Particle velocity and rotation will be set by sampling this texture at the same point as the `emission_point_texture`. Used only in `EMISSION_SHAPE_DIRECTED_POINTS`. Can be created automatically from mesh or node by selecting "Create Emission Points from Mesh/Node" under the "Particles" tool in the toolbar.
  var emission_normal_texture: Texture2D

  ## The number of emission points if `emission_shape` is set to `EMISSION_SHAPE_POINTS` or `EMISSION_SHAPE_DIRECTED_POINTS`.
  var emission_point_count: int

  ## Particles will be emitted at positions determined by sampling this texture at a random position. Used with `EMISSION_SHAPE_POINTS` and `EMISSION_SHAPE_DIRECTED_POINTS`. Can be created automatically from mesh or node by selecting "Create Emission Points from Mesh/Node" under the "Particles" tool in the toolbar.
  var emission_point_texture: Texture2D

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

  ## The offset for the `emission_shape`, in local space.
  var emission_shape_offset: Vector3

  ## The scale of the `emission_shape`, in local space.
  var emission_shape_scale: Vector3

  ## The sphere's radius if `emission_shape` is set to `EMISSION_SHAPE_SPHERE`.
  var emission_sphere_radius: float

  ## Amount of `spread` along the Y axis.
  var flatness: float

  ## Gravity applied to every particle.
  var gravity: Vector3

  ## Each particle's hue will vary along this `CurveTexture`.
  var hue_variation_curve: Texture2D

  ## Maximum initial hue variation applied to each particle. It will shift the particle color's hue.
  var hue_variation_max: float

  ## Minimum equivalent of `hue_variation_max`.
  var hue_variation_min: float

  ## Percentage of the velocity of the respective `GPUParticles2D` or `GPUParticles3D` inherited by each particle when spawning.
  var inherit_velocity_ratio: float

  ## Maximum initial velocity magnitude for each particle. Direction comes from `direction` and `spread`.
  var initial_velocity_max: float

  ## Minimum equivalent of `initial_velocity_max`.
  var initial_velocity_min: float

  ## Particle lifetime randomness ratio. The equation for the lifetime of a particle is `lifetime * (1.0 - randf() * lifetime_randomness)`. For example, a `lifetime_randomness` of `0.4` scales the lifetime between `0.6` to `1.0` of its original value.
  var lifetime_randomness: float

  ## Each particle's linear acceleration will vary along this `CurveTexture`.
  var linear_accel_curve: Texture2D

  ## Maximum linear acceleration applied to each particle in the direction of motion.
  var linear_accel_max: float

  ## Minimum equivalent of `linear_accel_max`.
  var linear_accel_min: float

  ## Each particle's orbital velocity will vary along this `CurveTexture`.
  var orbit_velocity_curve: Texture2D

  ## Maximum orbital velocity applied to each particle. Makes the particles circle around origin. Specified in number of full rotations around origin per second.
  var orbit_velocity_max: float

  ## Minimum equivalent of `orbit_velocity_max`.
  var orbit_velocity_min: float

  ## Align Y axis of particle with the direction of its velocity.
  var particle_flag_align_y: bool

  ## Changes the behavior of the damping properties from a linear deceleration to a deceleration based on speed percentage.
  var particle_flag_damping_as_friction: bool

  ## If `true`, particles will not move on the z axis.
  var particle_flag_disable_z: bool

  ## If `true`, particles will inherit the scale of the emitter.
  var particle_flag_inherit_emitter_scale: bool

  ## If `true`, preserves the color given by manual emission. To use when using `GPUParticles3D.emit_particle` or when working with subemitters.
  var particle_flag_preserve_color: bool

  ## If `true`, particles rotate around Y axis by `angle_min`.
  var particle_flag_rotate_y: bool

  ## Each particle's radial acceleration will vary along this `CurveTexture`.
  var radial_accel_curve: Texture2D

  ## Maximum radial acceleration applied to each particle. Makes particle accelerate away from the origin or towards it if negative.
  var radial_accel_max: float

  ## Minimum equivalent of `radial_accel_max`.
  var radial_accel_min: float

  ## A `CurveTexture` that defines the velocity over the particle's lifetime away (or toward) the `velocity_pivot`.
  var radial_velocity_curve: Texture2D

  ## Maximum radial velocity applied to each particle. Makes particles move away from the `velocity_pivot`, or toward it if negative.
  var radial_velocity_max: float

  ## Minimum radial velocity applied to each particle. Makes particles move away from the `velocity_pivot`, or toward it if negative.
  var radial_velocity_min: float

  ## The maximum 3D orientation, in degrees. Works only in 3D and if `use_rotation_3d` is enabled.
  var rotation_3d_max: Vector3

  ## The minimum 3D orientation, in degrees. Works only in 3D and if `use_rotation_3d` is enabled.
  var rotation_3d_min: Vector3

  ## Rotation velocity curve over lifetime, per-axis. Enable `use_rotation_velocity_3d` to use this.
  var rotation_velocity_3d_curve: Texture2D

  ## Maximum 3D rotation velocity on the particle's local axis. Enable `use_rotation_velocity_3d` to use this.
  var rotation_velocity_3d_max: Vector3

  ## Minimum 3D rotation velocity on the particle's local axis. Enable `use_rotation_velocity_3d` to use this.
  var rotation_velocity_3d_min: Vector3

  ## The maximum value of the random scale vector for each particle.
  var scale_3d_max: Vector3

  ## The minimum value of the random scale vector for each particle.
  var scale_3d_min: Vector3

  ## Each particle's scale will vary along this `CurveTexture` over its lifetime. If a `CurveXYZTexture` is supplied instead, the scale will be separated per-axis.
  var scale_curve: Texture2D

  ## Maximum initial scale applied to each particle.
  var scale_max: float

  ## Minimum equivalent of `scale_max`.
  var scale_min: float

  ## Either a `CurveTexture` or a `CurveXYZTexture` that scales each particle based on its velocity.
  var scale_over_velocity_curve: Texture2D

  ## Maximum velocity value reference for `scale_over_velocity_curve`.
  var scale_over_velocity_max: float

  ## Minimum velocity value reference for `scale_over_velocity_curve`.
  var scale_over_velocity_min: float

  ## Each particle's initial direction range from `+spread` to `-spread` degrees.
  var spread: float

  ## The amount of particles to spawn from the subemitter node when a collision occurs. When combined with `COLLISION_HIDE_ON_CONTACT` on the main particles material, this can be used to achieve effects such as raindrops hitting the ground.
  var sub_emitter_amount_at_collision: int

  ## The amount of particles to spawn from the subemitter node when the particle expires.
  var sub_emitter_amount_at_end: int

  ## The amount of particles to spawn from the subemitter node when the particle spawns.
  var sub_emitter_amount_at_start: int

  ## The frequency at which particles should be emitted from the subemitter node. One particle will be spawned every `sub_emitter_frequency` seconds.
  var sub_emitter_frequency: float

  ## If `true`, the subemitter inherits the parent particle's velocity when it spawns.
  var sub_emitter_keep_velocity: bool

  ## The particle subemitter mode (see `GPUParticles2D.sub_emitter` and `GPUParticles3D.sub_emitter`).
  var sub_emitter_mode: int

  ## Each particle's tangential acceleration will vary along this `CurveTexture`.
  var tangential_accel_curve: Texture2D

  ## Maximum tangential acceleration applied to each particle. Tangential acceleration is perpendicular to the particle's velocity giving the particles a swirling motion.
  var tangential_accel_max: float

  ## Minimum equivalent of `tangential_accel_max`.
  var tangential_accel_min: float

  ## If `true`, enables turbulence for the particle system. Turbulence can be used to vary particle movement according to its position (based on a 3D noise pattern). In 3D, `GPUParticlesAttractorVectorField3D` with `NoiseTexture3D` can be used as an alternative to turbulence that works in world space and with multiple particle systems reacting in the same way.
  var turbulence_enabled: bool

  ## Maximum turbulence influence on each particle.
  var turbulence_influence_max: float

  ## Minimum turbulence influence on each particle.
  var turbulence_influence_min: float

  ## Each particle's amount of turbulence will be influenced along this `CurveTexture` over its life time.
  var turbulence_influence_over_life: Texture2D

  ## Maximum displacement of each particle's spawn position by the turbulence.
  var turbulence_initial_displacement_max: float

  ## Minimum displacement of each particle's spawn position by the turbulence.
  var turbulence_initial_displacement_min: float

  ## This value controls the overall scale/frequency of the turbulence noise pattern.
  var turbulence_noise_scale: float

  ## A scrolling velocity for the turbulence field. This sets a directional trend for the pattern to move in over time.
  var turbulence_noise_speed: Vector3

  ## The in-place rate of change of the turbulence field. This defines how quickly the noise pattern varies over time.
  var turbulence_noise_speed_random: float

  ## The turbulence noise strength. Increasing this will result in a stronger, more contrasting, flow pattern.
  var turbulence_noise_strength: float

  ## Enable the usage of `rotation_3d_min` and `rotation_3d_max`.
  var use_rotation_3d: bool

  ## Enable 3D rotation velocity.
  var use_rotation_velocity_3d: bool

  ## Enable the usage of `scale_3d_min` and `scale_3d_max`.
  var use_scale_3d: bool

  ## A `CurveTexture` that defines the maximum velocity of a particle during its lifetime.
  var velocity_limit_curve: Texture2D

  ## A pivot point used to calculate radial and orbital velocity of particles.
  var velocity_pivot: Vector3

  ## Use with `set_param_min`, `set_param_max`, and `set_param_texture` to set initial velocity properties.
  const PARAM_INITIAL_LINEAR_VELOCITY = 0

  ## Use with `set_param_min`, `set_param_max`, and `set_param_texture` to set angular velocity properties.
  const PARAM_ANGULAR_VELOCITY = 1

  ## Use with `set_param_min`, `set_param_max`, and `set_param_texture` to set orbital velocity properties.
  const PARAM_ORBIT_VELOCITY = 2

  ## Use with `set_param_min`, `set_param_max`, and `set_param_texture` to set linear acceleration properties.
  const PARAM_LINEAR_ACCEL = 3

  ## Use with `set_param_min`, `set_param_max`, and `set_param_texture` to set radial acceleration properties.
  const PARAM_RADIAL_ACCEL = 4

  ## Use with `set_param_min`, `set_param_max`, and `set_param_texture` to set tangential acceleration properties.
  const PARAM_TANGENTIAL_ACCEL = 5

  ## Use with `set_param_min`, `set_param_max`, and `set_param_texture` to set damping properties.
  const PARAM_DAMPING = 6

  ## Use with `set_param_min`, `set_param_max`, and `set_param_texture` to set angle properties.
  const PARAM_ANGLE = 7

  ## Use with `set_param_min`, `set_param_max`, and `set_param_texture` to set scale properties.
  const PARAM_SCALE = 8

  ## Use with `set_param_min`, `set_param_max`, and `set_param_texture` to set hue variation properties.
  const PARAM_HUE_VARIATION = 9

  ## Use with `set_param_min`, `set_param_max`, and `set_param_texture` to set animation speed properties.
  const PARAM_ANIM_SPEED = 10

  ## Use with `set_param_min`, `set_param_max`, and `set_param_texture` to set animation offset properties.
  const PARAM_ANIM_OFFSET = 11

  ## Use with `set_param_min`, `set_param_max`, and `set_param_texture` to set radial velocity properties.
  const PARAM_RADIAL_VELOCITY = 15

  ## Use with `set_param_min`, `set_param_max`, and `set_param_texture` to set directional velocity properties.
  const PARAM_DIRECTIONAL_VELOCITY = 16

  ## Use with `set_param_min`, `set_param_max`, and `set_param_texture` to set scale over velocity properties.
  const PARAM_SCALE_OVER_VELOCITY = 17

  ## Represents the size of the `Parameter` enum.
  const PARAM_MAX = 18

  ## Use with `set_particle_flag` to set `particle_flag_align_y`.
  const PARTICLE_FLAG_ALIGN_Y_TO_VELOCITY = 0

  ## Use with `set_particle_flag` to set `particle_flag_rotate_y`.
  const PARTICLE_FLAG_ROTATE_Y = 1

  ## Use with `set_particle_flag` to set `particle_flag_disable_z`.
  const PARTICLE_FLAG_DISABLE_Z = 2

  ## Use with `set_particle_flag` to set `particle_flag_damping_as_friction`.
  const PARTICLE_FLAG_DAMPING_AS_FRICTION = 3

  ## Use with `set_particle_flag` to set `particle_flag_inherit_emitter_scale`.
  const PARTICLE_FLAG_INHERIT_EMITTER_SCALE = 4

  ## Use with `set_particle_flag` to set `particle_flag_preserve_color`.
  const PARTICLE_FLAG_PRESERVE_COLOR = 5

  ## Represents the size of the `ParticleFlags` enum.
  const PARTICLE_FLAG_MAX = 6

  ## All particles will be emitted from a single point.
  const EMISSION_SHAPE_POINT = 0

  ## Particles will be emitted in the volume of a sphere.
  const EMISSION_SHAPE_SPHERE = 1

  ## Particles will be emitted on the surface of a sphere.
  const EMISSION_SHAPE_SPHERE_SURFACE = 2

  ## Particles will be emitted in the volume of a box.
  const EMISSION_SHAPE_BOX = 3

  ## Particles will be emitted at a position determined by sampling a random point on the `emission_point_texture`. Particle color will be modulated by `emission_color_texture`.
  const EMISSION_SHAPE_POINTS = 4

  ## Particles will be emitted at a position determined by sampling a random point on the `emission_point_texture`. Particle velocity and rotation will be set based on `emission_normal_texture`. Particle color will be modulated by `emission_color_texture`.
  const EMISSION_SHAPE_DIRECTED_POINTS = 5

  ## Particles will be emitted in a ring or cylinder.
  const EMISSION_SHAPE_RING = 6

  ## Represents the size of the `EmissionShape` enum.
  const EMISSION_SHAPE_MAX = 7

  ## Use with `set_param_min` and `set_param_max` to set the turbulence minimum und maximum influence on each particles velocity.
  const PARAM_TURB_VEL_INFLUENCE = 13

  ## Use with `set_param_min` and `set_param_max` to set the turbulence minimum and maximum displacement of the particles spawn position.
  const PARAM_TURB_INIT_DISPLACEMENT = 14

  ## Use with `set_param_texture` to set the turbulence influence over the particles life time.
  const PARAM_TURB_INFLUENCE_OVER_LIFE = 12

  ## The subemitter is disabled.
  const SUB_EMITTER_DISABLED = 0

  ## The submitter is emitted on the constant interval defined by `sub_emitter_frequency`.
  const SUB_EMITTER_CONSTANT = 1

  ## The subemitter is emitted at the end of the particle's lifetime.
  const SUB_EMITTER_AT_END = 2

  ## The subemitter is emitted when the particle collides.
  const SUB_EMITTER_AT_COLLISION = 3

  ## The subemitter is emitted when the particle spawns.
  const SUB_EMITTER_AT_START = 4

  ## Represents the size of the `SubEmitterMode` enum.
  const SUB_EMITTER_MAX = 5

  ## No collision for particles. Particles will go through `GPUParticlesCollision3D` nodes.
  const COLLISION_DISABLED = 0

  ## `RigidBody3D`-style collision for particles using `GPUParticlesCollision3D` nodes.
  const COLLISION_RIGID = 1

  ## Hide particles instantly when colliding with a `GPUParticlesCollision3D` node. This can be combined with a subemitter that uses the `COLLISION_RIGID` collision mode to "replace" the parent particle with the subemitter on impact.
  const COLLISION_HIDE_ON_CONTACT = 2

  ## Represents the size of the `CollisionMode` enum.
  const COLLISION_MAX = 3
