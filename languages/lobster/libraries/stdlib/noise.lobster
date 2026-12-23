// returns a simplex noise value [-1..1] given a 2D/3D location, the number of octaves (try 6), a scale (try 0.01), and persistence from one octave to the next (try 0.5). This function is the same as calling fast_noise with simplex/fbm flags.
def simplex(pos: float2, octaves: int, scale: float, persistence: float) -> float:

// returns a simplex noise value [-1..1] given a 2D/3D location, the number of octaves (try 6), a scale (try 0.01), and persistence from one octave to the next (try 0.5). This function is the same as calling fast_noise with simplex/fbm flags.
def simplex(pos: float3, octaves: int, scale: float, persistence: float) -> float:

// returns a simplex noise value [-1..1] given a 2D/3D location
def simplex_raw(pos: float2) -> float:

// returns a simplex noise value [-1..1] given a 2D/3D location
def simplex_raw(pos: float3) -> float:

// returns a noise value [-1..1] given a 2D/3Dlocation, the number of octaves (try 6), a scale (try 0.01), and persistence from one octave to the next (try 0.5). see noise.lobster for constants for the type params.
def fast_noise(pos: float2, octaves: int, scale: float, persistence: float, noise_type: int, fractal_type: int) -> float:

// returns a noise value [-1..1] given a 2D/3Dlocation, the number of octaves (try 6), a scale (try 0.01), and persistence from one octave to the next (try 0.5). see noise.lobster for constants for the type params.
def fast_noise(pos: float3, octaves: int, scale: float, persistence: float, noise_type: int, fractal_type: int) -> float:
