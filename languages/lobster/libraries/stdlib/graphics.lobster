// opens a window for OpenGL rendering. returns error string if any problems, nil otherwise. For flags, see modules/gl.lobster
def gl.window(title: string, xs: int, ys: int, flags: int = 0, samples: int = 1) -> string?:

// Call this before gl.window to request a certain version of OpenGL context. Currently only works on win/nix, minimum is 3.2.
def gl.require_version(major: int, minor: int):

// loads an additional materials file (data/shaders/default.materials is already loaded by default by gl.window()). if inline is true, materialdefs is not a filename, but the actual materials. prefix will be added to all shader names allowing you to compile the same shaders multiple times. returns error string if any problems, nil otherwise.
def gl.load_materials(materialdefs: string, inline: int = 0, prefix: string = nil) -> string?:

// Sets the scissor testing, so only the pixels in the given rectangle canbe written. Returns the previous value of the scissor rectangle.
def gl.scissor(top_left: int2, size: int2) -> int2, int2:

// advances rendering by one frame, swaps buffers, and collects new input events. returns false if the closebutton on the window was pressed
def gl.frame() -> int:

// gl.frame advances the frame counter by 1, which affects features like member_frame. this function allows you insert extra frames or remove them
def gl.frame_counter(delta: int):

// shuts down the OpenGL window. you only need to call this function if you wish to close it before the end of the program
def gl.shutdown():

// changes the window title.
def gl.window_title(title: string) -> string:

// >0 to maximize, <0 to minimize or 0 to restore.
def gl.window_min_max(dir: int):

// use window_init enum flags from gl module
def gl.fullscreen(mode: int):

// Call `gl.window_size(size: int2)` from the graphics built-ins.
def gl.window_size(size: int2):

// checks if the window is currently visible (not minimized, or on mobile devices, in the foreground). If false, you should not render anything, nor run the frame's code.
def gl.visible() -> int:

// default the cursor is visible, turn off for implementing FPS like control schemes. return whether it was on before this call.
def gl.cursor(on: bool) -> int:

// grabs the mouse when the window is active. return whether it's on.
def gl.grab(on: bool) -> int:

// returns the number of frames a key/mousebutton/finger has been down. went down this frame: == 1, is already down: >= 1, not down: == 0. the second return value is the same, but for the up direction: went up this frame: == 1, is already up: >= 1, not up: == 0. it is possible both happen inside one frame, i.e. down==1 and up==1! for name, pass a string like mouse1/mouse2/mouse3/escape/space/up/down/a/b/f1/joy1 etc. mouse11 and on are additional fingers
def gl.button(name: string) -> int, int:

// returns if a key was a key repeat (went down, or is down with a key repeat)
def gl.key_repeat(name: string) -> int:

// if name refers to a scancode key, returns the virtual key name, otherwise just the original name. Useful for showing users with non-US keyboards what keys to press
def gl.user_key(name: string) -> string:

// starts text input. unlike gl.button which gets you keyboard keys, this is for input of strings, that can deal with unicode IME etc. pos & size are a hint where the string being edited is being displayed, such that an IME can popup a box next to it, if needed.
def gl.start_text_input(pos: int2, size: int2):

// returns the string that has been input since text input started, followed by any candinate text (partial characters in case of IME editing), and the cursor & selection size for it
def gl.text_input_state() -> string, string, int, int:

// overwrites the current text string being accumulated
def gl.set_text_input(text: string):

// stops accumulating text input
def gl.end_text_input():

// whether a you're getting input from a touch screen (as opposed to mouse & keyboard)
def gl.touchscreen() -> int:

// the DPI of the screen. always returns a value for screen 0, any other screens may return 0 to indicate the screen doesn't exist
def gl.dpi(screen: int) -> int:

// a vector representing the size (in pixels) of the window, changes when the user resizes
def gl.window_size() -> int2:

// the current mouse/finger position in pixels, pass a value other than 0 to read additional fingers (for touch screens only if the corresponding gl.isdown is true)
def gl.mouse_pos(i: int) -> int2:

// number of pixels the mouse/finger has moved since the last frame. use this instead of substracting positions to correctly deal with lifted fingers and FPS mode (gl.cursor(0))
def gl.mouse_delta(i: int) -> int2:

// the current mouse/finger position local to the current transform (gl.translate etc) (for touch screens only if the corresponding gl.isdown is true)
def gl.local_mouse_pos(i: int) -> float2:

// position (in pixels) key/mousebutton/finger last went down (true) or up (false)
def gl.last_pos(name: string, down: int) -> int2:

// position (local to the current transform) key/mousebutton/finger last went down (true) or up (false)
def gl.local_last_pos(name: string, down: int) -> float2:

// amount the mousewheel scrolled this frame, in number of notches
def gl.mousewheel_delta() -> int:

// the current joystick orientation for axis i, as -1 to 1 value. this gives you raw joystick values, prefer to use controller_axis()
def gl.joy_axis(i: int) -> float:

// the current controller orientation for axis i, as -1 to 1 value. the axes are (from 0): leftx, lefty, rightx, righty, triggerleft, triggerright. down/right have positive values. make sure to call gl.init_controller_database()
def gl.controller_axis(i: int) -> float:

// seconds since the last frame, updated only once per frame
def gl.delta_time() -> float:

// seconds since the last frame, updated only once per frame, as a rolling average over the last N frames (max 64)
def gl.delta_time_rolling(n: int) -> float:

// attempt to run at no more than the given delta_time (framerate cap). By default uncapped (only capped by vsync)
def gl.set_target_delta_time(delta_time: float):

// seconds since the start of the OpenGL subsystem, updated only once per frame (use seconds_elapsed() for continuous timing)
def gl.time() -> float:

// time key/mousebutton/finger last went down (true) or up (false)
def gl.last_time(name: string, down: int) -> float:

// clears the framebuffer (and depth buffer) to the given color
def gl.clear(col: float4):

// sets the current color, returns previous one
def gl.color(col: float4) -> float4:

// renders a polygon using the list of points given. warning: gl.polygon creates a new mesh every time, gl.new_poly/gl.render_mesh is faster.
def gl.polygon(vertlist: [floatN]):

// renders a rounded rectangle, try segments 50, corner_ratio 0.2
def gl.rounded_rectangle(size: float2, segments: int, corner_ratio: float):

// renders a rounded rectangle border, try segments 50, corner_ratio 0.2
def gl.rounded_rectangle_border(size: float2, segments: int, corner_ratio: float, border_thickness: float):

// renders a circle
def gl.circle(radius: float, segments: int):

// renders a circle that is open on the inside. thickness is the fraction of the radius that is filled, try e.g. 0.2
def gl.open_circle(radius: float, segments: int, thickness: float):

// renders a unit cube (0,0,0) - (1,1,1). optionally pass true to have it rendered inside out
def gl.unit_cube(insideout: int = 0):

// rotates the yz plane around the x axis, using a 2D vector normalized vector as angle
def gl.rotate_x(vec: float2):

// rotates the xz plane around the y axis, using a 2D vector normalized vector as angle
def gl.rotate_y(angle: float2):

// rotates the xy plane around the z axis (used in 2D), using a 2D vector normalized vector as angle
def gl.rotate_z(angle: float2):

// translates the current coordinate system along a vector
def gl.translate(vec: float2):

// translates the current coordinate system along a vector
def gl.translate(vec: float3):

// translates the current coordinate system along a vector
def gl.translate(vec: int2):

// translates the current coordinate system along a vector
def gl.translate(vec: int3):

// scales the current coordinate system using a numerical factor
def gl.scale(factor: float):

// scales the current coordinate system using a vector
def gl.scale(factor: float2):

// scales the current coordinate system using a vector
def gl.scale(factor: float3):

// returns a vector representing the current transform origin in pixels. only makes sense in 2D mode (no gl.perspective called).
def gl.origin() -> float2:

// returns a vector representing the current transform scale in pixels. only makes sense in 2D mode (no gl.perspective called).
def gl.scaling() -> float2:

// returns a vector representing the current model view projection matrix (16 elements)
def gl.model_view_projection() -> [float]:

// returns a vector representing the current model view matrix (16 elements)
def gl.model_view() -> [float]:

// returns a vector representing the current projection matrix (16 elements)
def gl.projection() -> [float]:

// save the current state of the model view matrix (gl.translate, gl.rotate etc)
def gl.push_model_view():

// restore a previous state of the model view matrix. returns false if none
def gl.pop_model_view() -> int:

// sets the current scaling factor for point sprites. this can be what the current gl.scale is, or different, depending on the desired visuals. the ideal size may also be FOV dependent.
def gl.point_scale(factor: float):

// set line mode (true == on), returns previous mode
def gl.line_mode(on: int) -> int:

// set culling front (true) or back (false), returns previous value.
def gl.cull_front(on: bool) -> int:

// whether the mouse/finger is inside of the rectangle specified in terms of the current transform (for touch screens only if the corresponding gl.isdown is true). Only true if the last rectangle for which gl.hit was true last frame is of the same size as this one (allows you to safely test in most cases of overlapping rendering)
def gl.hit(vec: float2, i: int) -> int:

// whether the mouse/finger is inside of the rectangle specified in terms of the current transform (for touch screens only if the corresponding gl.isdown is true). Only true if the last rectangle for which gl.hit was true last frame is of the same size as this one (allows you to safely test in most cases of overlapping rendering)
def gl.hit(vec: float3, i: int) -> int:

// renders a rectangle (0,0)..(1,1) (or (-1,-1)..(1,1) when centered), scaled by the given size.
def gl.rect(size: float2, centered: int = 0):

// Like gl.rect renders a sized quad, but allows you to specify texture coordinates and optionally colors (empty list for all white). Slow.
def gl.rect_tc_col(size: float2, tc: float2, tcsize: float2, cols: [float4]):

// renders a square (0,0)..(1,1) (or (-1,-1)..(1,1) when centered)
def gl.unit_square(centered: int = 0):

// renders a line with the given thickness
def gl.line(start: float2, end: float2, thickness: float):

// renders a line with the given thickness
def gl.line(start: float3, end: float3, thickness: float):

// changes from 2D mode (default) to 3D right handed perspective mode with vertical fov (try 60), far plane (furthest you want to be able to render, try 1000) and near plane (try 1). Optionally specify a framebuffer size to override the current gl.framebuffer_size
def gl.perspective(fovy: float, znear: float, zfar: float, frame_buffer_size: int2 = nil, frame_buffer_offset: int2 = nil, nodepth: int = 0):

// changes back to 2D mode rendering with a coordinate system from (0,0) top-left to the screen size in pixels bottom right. this is the default at the start of a frame, use this call to get back to that after gl.perspective. Pass true to rh have (0,0) bottom-left instead. Pass true to depth to have depth testing/writing on.
def gl.ortho(rh: int = 0, depth: int = 0):

// sets a custom ortho projection as 3D projection.
def gl.ortho3d(center: float3, extends: float3):

// creates a mesh out of a loop of points, much like gl.polygon. gl.line_mode determines how this gets drawn (fan or loop). automatically generates texcoords and normals. returns mesh id
def gl.new_poly(positions: [floatN]) -> resource<mesh>:

// creates a new vertex buffer and returns an integer id (1..) for it. format must be made up of characters P (position), C (color), T (texcoord), N (normal). indices may be []. positions is obligatory. you may specify [] for any of the other attributes if not required by format, or to get defaults for colors (white) / texcoords (position x & y) / normals (generated from adjacent triangles).
def gl.new_mesh(format: string, positions: [float3], colors: [float4], normals: [float3], texcoords1: [float2], texcoords2: [float2], indices: [int] = nil) -> resource<mesh>:

// load a .iqm file into a mesh, returns mesh or nil on failure to load.
def gl.new_mesh_iqm(filename: string) -> resource<mesh>?:

// returns an array of names of all parts of mesh m (names may be empty)
def gl.mesh_parts(m: resource<mesh>) -> [string]:

// returns the number of verts in this mesh
def gl.mesh_size(m: resource<mesh>) -> int:

// returns the min and max vert dimensions of this mesh
def gl.mesh_bounds(m: resource<mesh>) -> float3, float3:

// return names of animations
def gl.mesh_animations(m: resource<mesh>) -> [string]:

// given name, return animation's first frame, number of frames and framerate, or '-1, -1, 0.0' if name is invalid
def gl.mesh_animation_frames(m: resource<mesh>, name: string) -> int, int, float:

// set the frame for animated mesh m
def gl.animate_mesh(m: resource<mesh>, frame: float):

// set the blending frames for animated mesh m
def gl.animate_mesh_blend(m: resource<mesh>, frame1: float, frame2: float, blending: float):

// renders the specified mesh
def gl.render_mesh(m: resource<mesh>):

// saves the mesh to a file in the specified format (ply by default). for other supported formats, see modules/gl.lobster. warning: when using iqm format, make sure vertex format is 'PNC', which is being used by meshgen and cubegen. returns error string if any problems, nil otherwise.
def gl.save_mesh(m: resource<mesh>, name: string, format: int = 0) -> string?:

// sets the pointsize for this mesh. the mesh must have been created with indices = nil for point rendering to be used. you also want to use a shader that works with points, such as color_attr_particle.
def gl.mesh_pointsize(m: resource<mesh>, pointsize: float):

// changes the current shader. shaders must reside in the shaders folder, builtin ones are: color / textured / phong
def gl.set_shader(shader: string):

// changes the current shader from a value received from gl.get_shader
def gl.set_shader(shader: resource<shader>):

// gets a shader by name, for use with gl.set_shader
def gl.get_shader(shader: string) -> resource<shader>:

// set a uniform on the current shader. size of the vector must match the size of the uniform in the shader. returns false on error.
def gl.set_uniform(name: string, value: float2) -> int:

// set a uniform on the current shader. size of the vector must match the size of the uniform in the shader. returns false on error.
def gl.set_uniform(name: string, value: float3) -> int:

// set a uniform on the current shader. size of the vector must match the size of the uniform in the shader. returns false on error.
def gl.set_uniform(name: string, value: float4) -> int:

// set a uniform on the current shader. uniform in the shader must be a single float. returns false on error.
def gl.set_uniform(name: string, value: float) -> int:

// set a uniform on the current shader. size of the vector must match the size of the uniform in the shader. returns false on error.
def gl.set_uniform(name: string, value: int2) -> int:

// set a uniform on the current shader. size of the vector must match the size of the uniform in the shader. returns false on error.
def gl.set_uniform(name: string, value: int3) -> int:

// set a uniform on the current shader. size of the vector must match the size of the uniform in the shader. returns false on error.
def gl.set_uniform(name: string, value: int4) -> int:

// set a uniform on the current shader. uniform in the shader must be a single int. returns false on error.
def gl.set_uniform(name: string, value: int) -> int:

// set a uniform on the current shader. uniform in the shader must be an array of vec4. returns false on error.
def gl.set_uniform_array(name: string, value: [float4]) -> int:

// set a uniform on the current shader. pass a vector of 4/6/9/12/16 floats to set a mat2/mat3x2/mat3/mat4x3/mat4 respectively. pass true for morerows to get mat2x3/mat3x4. returns false on error.
def gl.set_uniform_matrix(name: string, value: [float], morerows: bool = false) -> int:

// creates a uniform buffer object ssbo indicates if you want a shader storage block instead. returns buffer resource or nil on error.
def gl.update_buffer_object(value: string, ssbo: int, offset: int, existing: resource<bufferobject>, dyn: bool) -> resource<bufferobject>?:

// attaches an existing bo to the current shader at the given uniform block name. uniforms in the shader can be any type, as long as it matches the data layout in the string buffer. returns false for error.
def gl.bind_buffer_object(name: string, bo: resource<bufferobject>) -> int:

// copies the source buffer object into the destination buffer object
def gl.copy_buffer_object(source: resource<bufferobject>, destination: resource<bufferobject>, srcoffset: int, dstoffset: int, length: int):

// Bind the vertex data of a mesh to a SSBO binding of a compute shader. Pass a nil mesh to unbind.
def gl.bind_mesh_to_compute(mesh: resource<mesh>, name: string):

// dispatches the currently set compute shader in groups of sizes of the specified x/y/z values.
def gl.dispatch_compute(groups: int3):

// whether a full memory barrier is issued after every dispatch_compute (default true). Apps that know their dependencies can turn this off and call gl.compute_barrier explicitly before each consumer instead, letting independent dispatches overlap.
def gl.auto_compute_barrier(on: bool):

// makes imageStore/SSBO writes of preceding dispatches visible to subsequent commands. Only needed with gl.auto_compute_barrier(false).
def gl.compute_barrier():

// Dumps the compiled (binary) version of the current shader to a file. Contents are driver dependent. On Nvidia hardware it contains the assembly version of the shader as text, pass true for stripnonascii if you're only interested in that part.
def gl.dump_shader(filename: string, stripnonascii: bool) -> int:

// changes the blending mode (use blending constants from texture.lobster), returns old mode
def gl.blend(on: int) -> int:

// returns texture if succesfully loaded from file name, otherwise nil. see texture.lobster for texture format. If textureformat includes cubemap, will load 6 images with "_ft" etc inserted before the "." in the filename. Uses stb_image internally (see http://nothings.org/), loads JPEG Baseline, subsets of PNG, TGA, BMP, PSD, GIF, HDR, PIC.
def gl.load_texture(name: string, textureformat: int = 0) -> resource<texture>?:

// saves the texture in .png format, returns true if succesful
def gl.save_texture(tex: resource<texture>, filename: string, flip: bool = false) -> int:

// sets texture unit i to texture (for use with rect/circle/polygon/line). if texture flags are given, sets those on the texture also
def gl.set_primitive_texture(i: int, tex: resource<texture>, tf: int = 0):

// sets texture unit i to texture for a mesh and part (0 if not a multi-part mesh)
def gl.set_mesh_texture(mesh: resource<mesh>, part: int, i: int, texture: resource<texture>):

// sets image unit i to texture (for use with compute). optionally specify writeonly/readwrite flags.
def gl.set_image_texture(i: int, tex: resource<texture>, level: int, accessflags: int = 0):

// unbinds all textures set thru any set texture calls. typically not needed to call this manually, but may sometimes be needed when reusing textures across draw/compute calls
def gl.unbind_all_textures():

// creates a texture from a 2d array of color vectors. see texture.lobster for texture format. for a cubemap, pass an array that is 6x as big on x than y
def gl.create_texture(matrix: [[float4]], textureformat: int = 0) -> resource<texture>:

// creates a texture from a 2d array of float vectors. see texture.lobster for texture format. for a cubemap, pass an array that is 6x as big on x than y
def gl.create_texture_single_channel(matrix: [[float]], textureformat: int = 0) -> resource<texture>:

// creates a blank texture (for use as frame buffer or with compute shaders). see texture.lobster for texture format
def gl.create_blank_texture(size: int3, textureformat: int = 0) -> resource<texture>:

// creates a colored texture (for use as frame buffer or with compute shaders). see texture.lobster for texture format
def gl.create_colored_texture(size: int3, color: float4, textureformat: int = 0) -> resource<texture>:

// returns the size of a texture
def gl.texture_size(tex: resource<texture>) -> int2:

// read back RGBA texture data into a string or nil on failure
def gl.read_texture(tex: resource<texture>) -> string?:

// generate mipmaps for the specified texture
def gl.generate_texture_mipmap(tex: resource<texture> = nil):

// switches to a new framebuffer, that renders into the given texture. also allocates a depth buffer for it if depth is true. pass the multisample flags that was used for this texture. pass a resolve texture if the base texture is multisample. pass your own depth texture if desired. pass a nil texture to switch back to the original framebuffer. performance note: do not recreate texture passed in unless necessary.
def gl.switch_to_framebuffer(tex: resource<texture> = nil, hasdepth: int = 0, multisampleformat: int = 0, resolvetex: resource<texture> = nil, depthtex: resource<texture> = nil) -> int:

// a vector representing the size (in pixels) of the framebuffer, according to the last call to gl.switch_to_framebuffer, or same as gl.window_size otherwise
def gl.framebuffer_size() -> int2:

// sets up a light at the given position for this frame. make sure to call this after your camera transforms but before any object transforms (i.e. defined in "worldspace"). params contains specular exponent in x (try 32/64/128 for different material looks) and the specular scale in y (try 1 for full intensity)
def gl.light(pos: float3, params: float2):

// Renders a list of tiles from a tilemap. Each tile rendered is 0.5 in radius (1x1 square around pos) unless the optional sizes vector is specified (may be empty). Positions may be anywhere. tilecoords are indices into the map (0..mapsize-1), mapsize is the amount of tiles in the texture. rotations are optional (may be empty, faster if not specified). Tiles may overlap, they are drawn in order. Before calling this, make sure to have the texture set and a textured shader. If you want tile to use top-left as position, wrap this call in gl.translate float2_h:
def gl.render_tiles(positions: [float2], tilecoords: [int2], mapsize: int2, sizes: [float], rotations: [float]):

// renders a grid in space for debugging purposes. num is the number of lines in all 3 directions, and dist their spacing. thickness of the lines in the same units
def gl.debug_grid(num: int3, dist: float3, thickness: float):

// saves a screenshot in .png format, returns true if succesful. resolution optionally gives a target size to resize the screenshot to; (0,0) or the current window size means no resizing
def gl.screenshot(filename: string, resolution: int2 = nil) -> int:

// Get a string describing the renderer, typically OpenGL vendor - renderer - version
def gl.get_renderer_info_string() -> string:

// if a file was dropped on the window this frame, the filename, otherwise empty
def gl.dropped_file() -> string:

// creates a time query object used for profiling GPU events
def gl.create_time_query() -> resource<timequery>:

// starts the time query
def gl.start_time_query(tq: resource<timequery> = nil):

// stops the time query and returns the result
def gl.stop_time_query(tq: resource<timequery> = nil) -> float:

// loads the controller database if you want your game to support controllers. typically the argument should be: pakfile "data/controllers/gamecontrollerdb.txt". returns error if something went wrong
def gl.init_controller_database(filename: string) -> string?:

// Opens a URL in the system browser, returns true if successful
def gl.open_url(url: string) -> int:

// Set the contents of the system clipboard
def gl.set_clipboard(contents: string):

// Get the contents of the system clipboard
def gl.get_clipboard() -> string:
