// initializes or resets the physical world, gravity typically [0, -10].
def ph.initialize(gravityvector: float2):

// creates a physical box shape in the world at position, with size the half-extends around the center, offset from the center if needed, at a particular rotation (in degrees). attachto is a previous physical object to attach this one to, to become a combined physical body.
def ph.create_box(position: float2, size: float2, offset: float2 = nil, rotation: float = 0.000000, attachto: resource<fixture> = nil) -> resource<fixture>:

// creates a physical circle shape in the world at position, with the given radius, offset from the center if needed. attachto is a previous physical object to attach this one to, to become a combined physical body.
def ph.create_circle(position: float2, radius: float, offset: float2 = nil, attachto: resource<fixture> = nil) -> resource<fixture>:

// creates a polygon circle shape in the world at position, with the given list of vertices. attachto is a previous physical object to attach this one to, to become a combined physical body.
def ph.create_polygon(position: float2, vertices: [float2], attachto: resource<fixture> = nil) -> resource<fixture>:

// makes a shape dynamic (on = true) or not.
def ph.dynamic(shape: resource<fixture>, on: bool):

// sets the linear velocity of a shape's center of mass.
def ph.set_linear_velocity(id: resource<fixture>, velocity: float2):

// applies a linear impulse to a shape at its center of mass.
def ph.apply_linear_impulse_to_center(id: resource<fixture>, impulse: float2):

// sets a shape (or nil for particles) to be rendered with a particular color.
def ph.set_color(id: resource<fixture>, color: float4):

// sets a shape (or nil for particles) to be rendered with a particular shader.
def ph.set_shader(id: resource<fixture>, shadername: string):

// sets a shape (or nil for particles) to be rendered with a particular texture (assigned to a texture unit, default 0).
def ph.set_texture(id: resource<fixture>, tex: resource<texture>, texunit: int = 0):

// gets a shape's position.
def ph.get_position(id: resource<fixture>) -> float2:

// gets a shape's mass.
def ph.get_mass(id: resource<fixture>) -> float:

// creates an individual particle. For flags, see include/physics.lobster
def ph.create_particle(position: float2, velocity: float2, color: float4, flags: int = 0) -> int:

// creates a circle filled with particles. For flags, see include/physics.lobster
def ph.create_particle_circle(position: float2, radius: float, color: float4, flags: int = 0):

// initializes the particle system with a given particle radius.
def ph.initialize_particles(radius: float):

// simulates the physical world for the given period (try: gl.delta_time()). You can specify the amount of velocity/position iterations per step, more means more accurate but also more expensive computationally (try 8 and 3).
def ph.step(seconds: float, viter: int, piter: int):

// gets the particle indices that are currently contacting a giving physics object. Call after step(). Indices may be invalid after next step().
def ph.particle_contacts(id: resource<fixture>) -> [int]:

// returns a vector of the first n particle ids that intersect a ray from p1 to p2, not including particles that overlap p1.
def ph.raycast(p1: float2, p2: float2, n: int) -> [int]:

// deletes given particle. Deleting particles causes indices to be invalidated at next step().
def ph.delete_particle(i: int):

// gets a particle's position, or 0 if there is no such particle.
def ph.getparticle_position(i: int) -> float2:

// renders all rigid body objects.
def ph.render():

// render all particles, with the given scale.
def ph.render_particles(scale: float):
