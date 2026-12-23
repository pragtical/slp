// a sphere
def mg.sphere(radius: float):

// a cube (extents are size from center)
def mg.cube(extents: float3):

// a unit cylinder (height is from center)
def mg.cylinder(radius: float, height: float):

// a cyclinder where you specify the top and bottom radius (height is from center)
def mg.tapered_cylinder(bot: float, top: float, height: float):

// a super quadric. specify an exponent of 2 for spherical, higher values for rounded squares
def mg.superquadric(exponents: float3, scale: float3):

// a superquadric that allows you to specify exponents and sizes in all 6 directions independently for maximum modelling possibilities
def mg.superquadric_non_uniform(posexponents: float3, negexponents: float3, posscale: float3, negscale: float3):

// a super toroid. R is the distance from the origin to the center of the ring.
def mg.supertoroid(R: float, exponents: float3):

// a simplex landscape of unit size
def mg.landscape(zscale: float, xyscale: float):

// controls the polygon reduction algorithm. set polyreductionpasses to 0 for off, 100 for max compression, or low values for generation speed or to keep the mesh uniform. epsilon determines how flat adjacent triangles must be to be reduced, use 0.98 as a good tradeoff, lower to get more compression. maxtricornerdot avoid very thin triangles, use 0.95 as a good tradeoff, up to 0.99 to get more compression
def mg.set_polygon_reduction(polyreductionpasses: int, epsilon: float, maxtricornerdot: float):

// applies simplex noise to the colors of the model. try 0.3 for intensity. stretch scales the pattern over the model
def mg.set_color_noise(noiseintensity: float, noisestretch: float):

// randomizes all verts produced to give a more organic look and to hide the inherent messy polygons produced by the algorithm. try 0.15. note that any setting other than 0 will likely counteract the polygon reduction algorithm
def mg.set_vertex_randomize(factor: float):

// generates a point mesh instead of polygons
def mg.set_point_mode(on: bool):

// returns a generated mesh from past mg commands. subdiv determines detail and number of polygons (relative to the largest dimension of the model), try 30.. 300 depending on the subject. values much higher than that will likely make you run out of memory (or take very long).
def mg.polygonize(subdiv: int) -> resource<mesh>:

// returns a cubegen block (see cg_ functions) from past mg commands. subdiv determines detail and number of cubes (relative to the largest dimension of the model).
def mg.convert_to_cubes(subdiv: int, zoffset: int) -> resource<voxels>:

// translates the current coordinate system along a vector
def mg.translate(vec: float3):

// scales the current coordinate system by the given factor
def mg.scale(f: float):

// non-unimformly scales the current coordinate system using individual factors per axis
def mg.scale_vec(vec: float3):

// rotates using axis/angle
def mg.rotate(axis: float3, angle: float):

// sets the color, where an alpha of 1 means to add shapes to the scene (union), and 0 substracts them (carves)
def mg.color(color: float4):

// sets the smoothness in terms of the range of distance from the shape smoothing happens, defaults to 1.0
def mg.smooth(smooth: float):

// save the current state of the transform
def mg.push_transform():

// restore a previous state of the transform
def mg.pop_transform():
