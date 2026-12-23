// initializes a new, empty 3D cube block. 1 byte per cell, careful with big sizes :) returns the block
def cg.init(size: int3) -> resource<voxels>:

// returns the current block size
def cg.size(block: resource<voxels>) -> int3:

// returns the current block name
def cg.name(block: resource<voxels>) -> string:

// returns the current block offset
def cg.offset(block: resource<voxels>) -> int3:

// sets a range of cubes to palette index. index 0 is considered empty space.Coordinates automatically clipped to the size of the grid
def cg.set(block: resource<voxels>, pos: int3, size: int3, paletteindex: int):

// returns the palette index of a single cube. index 0 is considered empty space. coordinates outside of the grid also read as 0, which allows callers to sample neighbours without having to bounds check themselves
def cg.get(block: resource<voxels>, pos: int3) -> int:

// copy a range of cubes from pos to dest. flip can be 1 (regular copy), or -1 (mirror)for each component, indicating the step from dest. Coordinates automatically clipped to the size of the grid
def cg.copy(block: resource<voxels>, pos: int3, size: int3, dest: int3, flip: int3):

// copy a range of solid cubes from src to dst starting at src_pos and dst_pos, respectively. flip can be 1 (regular copy), or -1 (mirror)for each component, indicating the step from dest. Coordinates automatically clipped to the size of the grids
def cg.blit(dst: resource<voxels>, src: resource<voxels>, dst_pos: int3, src_pos: int3, size: int3, flip: int3):

// clone a range of cubes from pos to a new block. Coordinates automatically clipped to the size of the grid
def cg.clone(block: resource<voxels>, pos: int3, size: int3) -> resource<voxels>:

// converts a color to a palette index. alpha < 0.5 is considered empty space. note: this is fast for the default palette, slow otherwise.
def cg.color_to_palette(block: resource<voxels>, color: float4) -> int:

// converts a palette index to a color. empty space (index 0) will have 0 alpha
def cg.palette_to_color(block: resource<voxels>, paletteindex: int) -> float4:

// Call `cg.get_palette(world: resource<voxels>)` from the cubegen built-ins.
def cg.get_palette(world: resource<voxels>) -> int:

// Call `cg.set_palette(world: resource<voxels>, palette_idx: int)` from the cubegen built-ins.
def cg.set_palette(world: resource<voxels>, palette_idx: int):

// Call `cg.load_palette(act_palette_file: string)` from the cubegen built-ins.
def cg.load_palette(act_palette_file: string) -> int:

// Create a new palette from 256 float4 color values.
def cg.new_palette(palette: [float4]) -> int:

// Call `cg.get_palette_color(palette_idx: int, entry: int)` from the cubegen built-ins.
def cg.get_palette_color(palette_idx: int, entry: int) -> float4:

// Call `cg.sample_down(scale: int, world: resource<voxels>, alpha_threshold: float)` from the cubegen built-ins.
def cg.sample_down(scale: int, world: resource<voxels>, alpha_threshold: float) -> resource<voxels>:

// Call `cg.scale_up(scale: int, world: resource<voxels>)` from the cubegen built-ins.
def cg.scale_up(scale: int, world: resource<voxels>) -> resource<voxels>:

// Call `cg.stretch(newsize: int3, world: resource<voxels>)` from the cubegen built-ins.
def cg.stretch(newsize: int3, world: resource<voxels>) -> resource<voxels>:

// converts block to a mesh
def cg.create_mesh(block: resource<voxels>) -> resource<mesh>:

// returns the new texture, for format, pass flags you want in addition to 3d|single_channel|has_mips
def cg.create_3d_texture(block: resource<voxels>, textureformat: int, monochrome: int = 0) -> resource<texture>:

// loads a .vox file (supports both MagicaVoxel or VoxLap formats). if material_palette is true the alpha channel will contain material flags. if file_contents is non-nil, it contains the file already loaded. if remap_palettes is true, then the palette will be remapped to match the MagicaVoxel UI if necessary. returns vector of blocks or empty if file failed to load, and error string if any
def cg.load_vox(name: string, material_palette: bool = false, file_contents: string = nil, remap_palettes: bool = false) -> [resource<voxels>], string?:

// loads a MagicaVoxel .vox file, and returns its contained sub model names.
def cg.load_vox_names(name: string) -> [string], string?:

// creates a file in the .vox format (MagicaVoxel) and returns its contents as a string, or nil if any of the blocks is bigger than 256^3. names must contain a sub model name for each block, or be empty (only allowed for a single block) to write a file without name information. named models are laid out in rows on the X/Y plane in the scene. all blocks must use the same palette. flags: bit 1: if on, only save palette, no blocks
def cg.save_vox(blocks: [resource<voxels>], names: [string], flags: int = 0) -> string?:

// Call `cg.chunks_skipped(block: resource<voxels>)` from the cubegen built-ins.
def cg.chunks_skipped(block: resource<voxels>) -> int:

// returns the data as a string of all palette indices, in z-major order
def cg.get_buf(block: resource<voxels>) -> string:

// sets the data as a string of all palette indices, in z-major order
def cg.set_buf(block: resource<voxels>, indices: string, offset: int3, size: int3):

// Call `cg.average_surface_color(world: resource<voxels>)` from the cubegen built-ins.
def cg.average_surface_color(world: resource<voxels>) -> float3, int, int, int3, int3:

// returns a vector of 8 elements with 4 floats per face: color and alpha.last element contains the total average color and the average + max alpha in the last channel
def cg.average_face_colors(world: resource<voxels>) -> [float]:

// Call `cg.num_solid(world: resource<voxels>)` from the cubegen built-ins.
def cg.num_solid(world: resource<voxels>) -> int:

// returns a new block rotated by n 90 degree steps from the input
def cg.rotate(block: resource<voxels>, n: int) -> resource<voxels>:

// Call `cg.simplex(block: resource<voxels>, pos: int3, size: int3, spos: float3, ssize: float3, octaves: int, scale: float, persistence: float, solidcol: int, zscale: float, zbias: float)` from the cubegen built-ins.
def cg.simplex(block: resource<voxels>, pos: int3, size: int3, spos: float3, ssize: float3, octaves: int, scale: float, persistence: float, solidcol: int, zscale: float, zbias: float):

// Call `cg.bounding_box(world: resource<voxels>, minsolids: float)` from the cubegen built-ins.
def cg.bounding_box(world: resource<voxels>, minsolids: float) -> int3, int3:

// Call `cg.randomize(world: resource<voxels>, rnd_range: int, cutoff: int, paletteindex: int, filter: int)` from the cubegen built-ins.
def cg.randomize(world: resource<voxels>, rnd_range: int, cutoff: int, paletteindex: int, filter: int):

// Call `cg.erode(world: resource<voxels>, minsolid: int, maxsolid: int)` from the cubegen built-ins.
def cg.erode(world: resource<voxels>, minsolid: int, maxsolid: int) -> resource<voxels>:

// creates a new block with normal indices based on voxel surface shape.the indices refer to the associated pallette.empty voxels will have a 0 length normal.2 is a good radius that balances speed/quality, use 1 for speed, 3 for max quality
def cg.normal_indices(block: resource<voxels>, radius: int, adjacents: [float]) -> resource<voxels>:

// loads an image file (same formats as gl.load_texture) and turns it into blocks. returns blocks or [] if file failed to load
def cg.load_image(name: string, depth: int, edge: int, numtiles: int2) -> [resource<voxels>]:

// Call `cg.palette_storage_index(block: resource<voxels>)` from the cubegen built-ins.
def cg.palette_storage_index(block: resource<voxels>) -> int:

// Call `cg.get_palette_storage_len()` from the cubegen built-ins.
def cg.get_palette_storage_len() -> int:

// Call `cg.get_palette_storage_buf()` from the cubegen built-ins.
def cg.get_palette_storage_buf() -> string:
