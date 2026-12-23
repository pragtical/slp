// V implementation of sokol-gl for gg.
module render
  // Matrixmode modelview constant used by `gg.render`. Refer to the named constant so the value follows the selected target.
  pub const matrixmode_modelview
  // Matrixmode projection constant used by `gg.render`. Refer to the named constant so the value follows the selected target.
  pub const matrixmode_projection
  // Matrixmode texture constant used by `gg.render`. Refer to the named constant so the value follows the selected target.
  pub const matrixmode_texture

  // Use `render.max_stack_depth` for the declared value `32`.
  pub const max_stack_depth

  // Use `render.num_primitive_types` for the declared value `6`.
  pub const num_primitive_types
  // Select one of the blend mode alternatives in `gg.render`. Use the named variants when matching a value.
  pub enum BlendMode
  // Select one of the command kind alternatives in `gg.render`. Use the named variants when matching a value.
  pub enum CommandKind
  // Select one of the error alternatives in `gg.render`. Returned by `render.Context.error()`.
  pub enum Error
  // Select one of the primitive alternatives in `gg.render`. Pass to `render.Context.begin()`.
  pub enum Primitive
  // Begin using the `gg.render` API. Use `Context.begin` with the context state.
  pub fn (s Context) begin(mode Primitive)
  // Begin line strip using the `gg.render` API. Use `Context.begin_line_strip` with the context state.
  pub fn (s Context) begin_line_strip()
  // Begin lines using the `gg.render` API. Use `Context.begin_lines` with the context state.
  pub fn (s Context) begin_lines()
  // Begin points using the `gg.render` API. Use `Context.begin_points` with the context state.
  pub fn (s Context) begin_points()
  // Begin quads using the `gg.render` API. Use `Context.begin_quads` with the context state.
  pub fn (s Context) begin_quads()
  // Begin triangle strip using the `gg.render` API. Use `Context.begin_triangle_strip` with the context state.
  pub fn (s Context) begin_triangle_strip()
  // Begin triangles using the `gg.render` API. Use `Context.begin_triangles` with the context state.
  pub fn (s Context) begin_triangles()
  // C1i using the `gg.render` API. Use `Context.c1i` with the context state.
  pub fn (s Context) c1i(rgba u32)
  // C3b using the `gg.render` API. Use `Context.c3b` with the context state.
  pub fn (s Context) c3b(r u8, g u8, b u8)
  // C3f using the `gg.render` API. Use `Context.c3f` with the context state.
  pub fn (s Context) c3f(r f32, g f32, b f32)
  // C4b using the `gg.render` API. Use `Context.c4b` with the context state.
  pub fn (s Context) c4b(r u8, g u8, b u8, a u8)
  // C4f using the `gg.render` API. Use `Context.c4f` with the context state.
  pub fn (s Context) c4f(r f32, g f32, b f32, a f32)

  // current_pipeline returns the pipeline selected for subsequent drawing.
  pub fn (s Context) current_pipeline() Pipeline
  // Defaults using the `gg.render` API. Use `Context.defaults` with the context state.
  pub fn (s Context) defaults()
  // Deg using the `gg.render` API. Use `Context.deg` with the context state.
  pub fn (s Context) deg(rad f32) f32

  // destroy releases the context's graphics resources and CPU-side image copies.
  // It must be called before `gfx.shutdown()`. Pipelines created with
  // `make_pipeline` are owned by the caller and stay alive until
  // `destroy_pipeline` is called for them.
  pub fn (s Context) destroy()
  // Destroy pipeline using the `gg.render` API. Use `Context.destroy_pipeline` with the context state.
  pub fn (s Context) destroy_pipeline(p Pipeline)
  // Disable texture using the `gg.render` API. Use `Context.disable_texture` with the context state.
  pub fn (s Context) disable_texture()
  // Draw using the `gg.render` API. Use `Context.draw` with the context state.
  pub fn (s Context) draw()
  // Enable texture using the `gg.render` API. Use `Context.enable_texture` with the context state.
  pub fn (s Context) enable_texture()
  // End using the `gg.render` API. Use `Context.end` with the context state.
  pub fn (s Context) end()
  // Error using the `gg.render` API. Use `Context.error` with the context state.
  pub fn (s Context) error() Error
  // Frustum using the `gg.render` API. Use `Context.frustum` with the context state.
  pub fn (s Context) frustum(l f32, r f32, b f32, t f32, n f32, f f32)

  // is_image_registered reports whether a CPU-side copy of `id` already exists.
  pub fn (s Context) is_image_registered(id int) bool
  // Layer using the `gg.render` API. Use `Context.layer` with the context state.
  pub fn (s Context) layer(id int)
  // Load default pipeline using the `gg.render` API. Use `Context.load_default_pipeline` with the context state.
  pub fn (s Context) load_default_pipeline()
  // Replace the current transform with the identity matrix, resetting prior translations, rotations and scaling.
  pub fn (s Context) load_identity()
  // Load matrix using the `gg.render` API. Use `Context.load_matrix` with the context state.
  pub fn (s Context) load_matrix(m []f32)
  // Load pipeline using the `gg.render` API. Use `Context.load_pipeline` with the context state.
  pub fn (s Context) load_pipeline(p Pipeline)
  // Load transpose matrix using the `gg.render` API. Use `Context.load_transpose_matrix` with the context state.
  pub fn (s Context) load_transpose_matrix(m []f32)
  // Lookat using the `gg.render` API. Use `Context.lookat` with the context state.
  pub fn (s Context) lookat(eye_x f32, eye_y f32, eye_z f32, center_x f32, center_y f32, center_z f32, up_x f32, up_y f32, up_z f32)
  // Make pipeline using the `gg.render` API. Use `Context.make_pipeline` with the context state.
  pub fn (s Context) make_pipeline(desc gfx.PipelineDesc) Pipeline

  // make_pipeline_with_shader builds a pipeline around `shader` instead of the
  // shared sgl shader. The text atlas needs this: its fragment stage treats the
  // single-channel atlas's red channel as alpha, which the generic shader's
  // plain `texture * color` multiply renders as red glyphs and black quads.
  // Explicit context formats override the recipe to match the render target.
  pub fn (s Context) make_pipeline_with_shader(desc gfx.PipelineDesc, shader gfx.Shader) Pipeline
  // Matrix mode modelview using the `gg.render` API. Use `Context.matrix_mode_modelview` with the context state.
  pub fn (s Context) matrix_mode_modelview()
  // Matrix mode projection using the `gg.render` API. Use `Context.matrix_mode_projection` with the context state.
  pub fn (s Context) matrix_mode_projection()
  // Matrix mode texture using the `gg.render` API. Use `Context.matrix_mode_texture` with the context state.
  pub fn (s Context) matrix_mode_texture()
  // Mult matrix using the `gg.render` API. Use `Context.mult_matrix` with the context state.
  pub fn (s Context) mult_matrix(m []f32)
  // Mult transpose matrix using the `gg.render` API. Use `Context.mult_transpose_matrix` with the context state.
  pub fn (s Context) mult_transpose_matrix(m []f32)

  // num_commands returns the number of commands recorded since the last commit
  // or rewind, like sgl_num_commands.
  pub fn (s Context) num_commands() int

  // num_vertices returns the number of vertices recorded since the last commit
  // or rewind, like sgl_num_vertices.
  pub fn (s Context) num_vertices() int
  // Ortho using the `gg.render` API. Use `Context.ortho` with the context state.
  pub fn (s Context) ortho(l f32, r f32, b f32, t f32, n f32, f f32)
  // Perspective using the `gg.render` API. Use `Context.perspective` with the context state.
  pub fn (s Context) perspective(fov_y f32, aspect f32, z_near f32, z_far f32)
  // Point size using the `gg.render` API. Use `Context.point_size` with the context state.
  pub fn (s Context) point_size(s f32)
  // Pop matrix using the `gg.render` API. Use `Context.pop_matrix` with the context state.
  pub fn (s Context) pop_matrix()
  // Pop pipeline using the `gg.render` API. Use `Context.pop_pipeline` with the context state.
  pub fn (s Context) pop_pipeline()
  // Push matrix using the `gg.render` API. Use `Context.push_matrix` with the context state.
  pub fn (s Context) push_matrix()
  // Push pipeline using the `gg.render` API. Use `Context.push_pipeline` with the context state.
  pub fn (s Context) push_pipeline()
  // Rad using the `gg.render` API. Use `Context.rad` with the context state.
  pub fn (s Context) rad(deg f32) f32
  // Register image using the `gg.render` API. Use `Context.register_image` with the context state.
  pub fn (s Context) register_image(id int, data voidptr, width int, height int, channels int, filter int)
  // Render CPU using the `gg.render` API. Use `Context.render_cpu` with the context state.
  pub fn (s Context) render_cpu(width int, height int, clear u32) Frame

  // rewind discards this context's recording before draw(), without committing
  // a graphics frame. It preserves drawing state, resets the layer to zero,
  // and leaves other contexts and the frame index unchanged.
  pub fn (s Context) rewind()
  // Rotate using the `gg.render` API. Use `Context.rotate` with the context state.
  pub fn (s Context) rotate(angle f32, x f32, y f32, z f32)
  // Scale using the `gg.render` API. Use `Context.scale` with the context state.
  pub fn (s Context) scale(x f32, y f32, z f32)
  // Scissor rect using the `gg.render` API. Use `Context.scissor_rect` with the context state.
  pub fn (s Context) scissor_rect(x int, y int, w int, h int, origin_top_left bool)
  // Scissor rectf using the `gg.render` API. Use `Context.scissor_rectf` with the context state.
  pub fn (s Context) scissor_rectf(x f32, y f32, w f32, h f32, origin_top_left bool)
  // Setup using the `gg.render` API. Use `Context.setup` with the context state.
  pub fn (s Context) setup(desc Desc)
  // T2f using the `gg.render` API. Use `Context.t2f` with the context state.
  pub fn (s Context) t2f(u f32, v f32)
  // Texture using the `gg.render` API. Use `Context.texture` with the context state.
  pub fn (s Context) texture(img gfx.Image, smp gfx.Sampler)
  // Translate using the `gg.render` API. Use `Context.translate` with the context state.
  pub fn (s Context) translate(x f32, y f32, z f32)

  // update_image_region refreshes a sub-rectangle of an already registered image.
  // Only the CPU rasterizer uses the registry, so callers should skip this on the
  // GPU path. It avoids copying a whole atlas for every small dirty rectangle.
  pub fn (s Context) update_image_region(id int, data voidptr, x int, y int, w int, h int, channels int)
  // Submit a 2D vertex to the current draw command. Supply the position in the order shown.
  pub fn (s Context) v2f(x f32, y f32)
  // Submit a 2D vertex to the current draw command. Supply the position and color components in the order shown.
  pub fn (s Context) v2f_c1i(x f32, y f32, rgba u32)
  // Submit a 2D vertex to the current draw command. Supply the position and color components in the order shown.
  pub fn (s Context) v2f_c3b(x f32, y f32, r u8, g u8, b u8)
  // Submit a 2D vertex to the current draw command. Supply the position and color components in the order shown.
  pub fn (s Context) v2f_c3f(x f32, y f32, r f32, g f32, b f32)
  // Submit a 2D vertex to the current draw command. Supply the position and color components in the order shown.
  pub fn (s Context) v2f_c4b(x f32, y f32, r u8, g u8, b u8, a u8)
  // Submit a 2D vertex to the current draw command. Supply the position and color components in the order shown.
  pub fn (s Context) v2f_c4f(x f32, y f32, r f32, g f32, b f32, a f32)
  // Submit a 2D vertex to the current draw command. Supply the position, texture coordinates in the order shown.
  pub fn (s Context) v2f_t2f(x f32, y f32, u f32, v f32)
  // Submit a 2D vertex to the current draw command. Supply the position, texture coordinates and color components in the order shown.
  pub fn (s Context) v2f_t2f_c1i(x f32, y f32, u f32, v f32, rgba u32)
  // Submit a 2D vertex to the current draw command. Supply the position, texture coordinates and color components in the order shown.
  pub fn (s Context) v2f_t2f_c3b(x f32, y f32, u f32, v f32, r u8, g u8, b u8)
  // Submit a 2D vertex to the current draw command. Supply the position, texture coordinates and color components in the order shown.
  pub fn (s Context) v2f_t2f_c3f(x f32, y f32, u f32, v f32, r f32, g f32, b f32)
  // Submit a 2D vertex to the current draw command. Supply the position, texture coordinates and color components in the order shown.
  pub fn (s Context) v2f_t2f_c4b(x f32, y f32, u f32, v f32, r u8, g u8, b u8, a u8)
  // Submit a 2D vertex to the current draw command. Supply the position, texture coordinates and color components in the order shown.
  pub fn (s Context) v2f_t2f_c4f(x f32, y f32, u f32, v f32, r f32, g f32, b f32, a f32)
  // Submit a 3D vertex to the current draw command. Supply the position in the order shown.
  pub fn (s Context) v3f(x f32, y f32, z f32)
  // Submit a 3D vertex to the current draw command. Supply the position and color components in the order shown.
  pub fn (s Context) v3f_c1i(x f32, y f32, z f32, rgba u32)
  // Submit a 3D vertex to the current draw command. Supply the position and color components in the order shown.
  pub fn (s Context) v3f_c3b(x f32, y f32, z f32, r u8, g u8, b u8)
  // Submit a 3D vertex to the current draw command. Supply the position and color components in the order shown.
  pub fn (s Context) v3f_c3f(x f32, y f32, z f32, r f32, g f32, b f32)
  // Submit a 3D vertex to the current draw command. Supply the position and color components in the order shown.
  pub fn (s Context) v3f_c4b(x f32, y f32, z f32, r u8, g u8, b u8, a u8)
  // Submit a 3D vertex to the current draw command. Supply the position and color components in the order shown.
  pub fn (s Context) v3f_c4f(x f32, y f32, z f32, r f32, g f32, b f32, a f32)
  // Submit a 3D vertex to the current draw command. Supply the position, texture coordinates in the order shown.
  pub fn (s Context) v3f_t2f(x f32, y f32, z f32, u f32, v f32)
  // Submit a 3D vertex to the current draw command. Supply the position, texture coordinates and color components in the order shown.
  pub fn (s Context) v3f_t2f_c1i(x f32, y f32, z f32, u f32, v f32, rgba u32)
  // Submit a 3D vertex to the current draw command. Supply the position, texture coordinates and color components in the order shown.
  pub fn (s Context) v3f_t2f_c3b(x f32, y f32, z f32, u f32, v f32, r u8, g u8, b u8)
  // Submit a 3D vertex to the current draw command. Supply the position, texture coordinates and color components in the order shown.
  pub fn (s Context) v3f_t2f_c3f(x f32, y f32, z f32, u f32, v f32, r f32, g f32, b f32)
  // Submit a 3D vertex to the current draw command. Supply the position, texture coordinates and color components in the order shown.
  pub fn (s Context) v3f_t2f_c4b(x f32, y f32, z f32, u f32, v f32, r u8, g u8, b u8, a u8)
  // Submit a 3D vertex to the current draw command. Supply the position, texture coordinates and color components in the order shown.
  pub fn (s Context) v3f_t2f_c4f(x f32, y f32, z f32, u f32, v f32, r f32, g f32, b f32, a f32)
  // Viewport using the `gg.render` API. Use `Context.viewport` with the context state.
  pub fn (s Context) viewport(x int, y int, w int, h int, origin_top_left bool)
  // Viewportf using the `gg.render` API. Use `Context.viewportf` with the context state.
  pub fn (s Context) viewportf(x f32, y f32, w f32, h f32, origin_top_left bool)
  // Save ppm using the `gg.render` API. Use `Frame.save_ppm` with the frame state.
  pub fn (s Frame) save_ppm(path string)
  // Frustum using the `gg.render` API. Use `Mat4.frustum` with the mat4 state.
  pub fn (s Mat4) frustum(l f32, r f32, b f32, t f32, n f32, f f32)
  // Lookat using the `gg.render` API. Use `Mat4.lookat` with the mat4 state.
  pub fn (s Mat4) lookat(eye_x f32, eye_y f32, eye_z f32, center_x f32, center_y f32, center_z f32, up_x f32, up_y f32, up_z f32)
  // Ortho using the `gg.render` API. Use `Mat4.ortho` with the mat4 state.
  pub fn (s Mat4) ortho(l f32, r f32, b f32, t f32, n f32, f f32)
  // Perspective using the `gg.render` API. Use `Mat4.perspective` with the mat4 state.
  pub fn (s Mat4) perspective(fovy f32, aspect f32, znear f32, zfar f32)
  // Rotate using the `gg.render` API. Use `Mat4.rotate` with the mat4 state.
  pub fn (s Mat4) rotate(angle f32, x0 f32, y0 f32, z0 f32)
  // Scale using the `gg.render` API. Use `Mat4.scale` with the mat4 state.
  pub fn (s Mat4) scale(x f32, y f32, z f32)
  // To array using the `gg.render` API. Use `Mat4.to_array` with the mat4 state.
  pub fn (s Mat4) to_array() [16]f32
  // Translate using the `gg.render` API. Use `Mat4.translate` with the mat4 state.
  pub fn (s Mat4) translate(x f32, y f32, z f32)

  // make_font_shader builds the shader the text atlas is drawn with: identical
  // vertex stage, fragment stage rewritten so a single-channel atlas's red
  // channel acts as alpha coverage.
  pub fn make_font_shader() gfx.Shader
  // Make shader using the `gg.render` API. Import `gg.render` and call `render.make_shader`.
  pub fn make_shader() gfx.Shader
  // Mat4 from array using the `gg.render` API. Import `gg.render` and call `render.mat4_from_array`.
  pub fn mat4_from_array(arr []f32) Mat4
  // Mat4 identity using the `gg.render` API. Import `gg.render` and call `render.mat4_identity`.
  pub fn mat4_identity() Mat4
  // Mat4 mul using the `gg.render` API. Import `gg.render` and call `render.mat4_mul`.
  pub fn mat4_mul(a Mat4, b Mat4) Mat4

  // new_context creates a drawing context with pipelines compatible with desc's render target.
  pub fn new_context(desc Desc) &Context
  // Represents command in `gg.render`. Inspect `base_vertex`, `blend_mode` and `h` on an instance.
  pub struct Command {
  pub:
    // Base vertex used by `Command` when rendering with `gg.render`.
    base_vertex int
    // Blend mode used by `Command` when rendering with `gg.render`.
    blend_mode BlendMode
    // H used by `Command` when rendering with `gg.render`.
    h int
    // Image used by `Command` when rendering with `gg.render`.
    image gfx.Image
    // Kind used by `Command` when rendering with `gg.render`. Example initializer: `kind: .draw`.
    kind CommandKind
    // Layer ID used by `Command` when rendering with `gg.render`.
    layer_id int
    // Number of vertices used by `Command` when rendering with `gg.render`.
    num_vertices int
    // Flag indicating origin top left for `Command`.
    origin_top_left bool
    // Pipeline used by `Command` when rendering with `gg.render`.
    pipeline gfx.Pipeline
    // Primitive used by `Command` when rendering with `gg.render`.
    primitive Primitive
    // Sampler used by `Command` when rendering with `gg.render`.
    sampler gfx.Sampler
    // Uniform index used by `Command` when rendering with `gg.render`.
    uniform_index int
    // W used by `Command` when rendering with `gg.render`.
    w int
    // Horizontal coordinate of `Command`.
    x int
    // Vertical coordinate of `Command`.
    y int
  }
  // Represents context in `gg.render`. Returned by `render.new_context()`.
  pub struct Context {
  }
  // Represents desc in `gg.render`. Pass to `render.Context.setup()` and `render.new_context()`.
  pub struct Desc {
  pub:

    // Explicit formats match the render target; ._default uses the graphics defaults.
    color_format gfx.PixelFormat
    // Depth format used by `Desc` when rendering with `gg.render`. Used by `new_context()`.
    depth_format gfx.PixelFormat
    // Face winding used by `Desc` when rendering with `gg.render`. Defaults to `.ccw`. Used by `new_context()`.
    face_winding gfx.FaceWinding
    // Maximum commands used by `Desc` when rendering with `gg.render`. Used by `new_context()`.
    max_commands int
    // Maximum vertices used by `Desc` when rendering with `gg.render`. Used by `new_context()`.
    max_vertices int

    // sample_count must match the render pass the context draws into: the window's
    // framebuffer sample count for the default pass (0 falls back to 1).
    sample_count int
  }
  // Represents frame in `gg.render`. Returned by `render.Context.render_cpu()`.
  pub struct Frame {
  pub:
    // Vertical extent of `Frame`. Used by `save_ppm()` and `frame_diff_percent()`.
    height int
    // Pixels used by `Frame` when rendering with `gg.render`. Used by `save_ppm()` and `frame_diff_percent()`.
    pixels []u32
    // Horizontal extent of `Frame`. Used by `save_ppm()` and `frame_diff_percent()`.
    width int
  }
  // Represents image data in `gg.render`. Inspect `channels`, `data` and `filter` on an instance.
  pub struct ImageData {
  pub:
    // Channels used by `ImageData` when rendering with `gg.render`.
    channels int
    // Data used by `ImageData` when rendering with `gg.render`.
    data voidptr
    // Filter used by `ImageData` when rendering with `gg.render`.
    filter int
    // Vertical extent of `ImageData`.
    height int
    // Pixels used by `ImageData` when rendering with `gg.render`. Iterate over `obj.pixels` or inspect `obj.pixels.len` before indexing.
    pixels []u8
    // Horizontal extent of `ImageData`.
    width int
  }
  // Represents mat4 in `gg.render`. Pass to `render.mat4_mul()`.
  pub struct Mat4 {
  pub:
    // V used by `Mat4` when rendering with `gg.render`. Used by `mat4_mul()` and `translate()`.
    v [4][4]f32
  }
  // Represents matrix mode in `gg.render`. Inspect `value` on an instance.
  pub struct MatrixMode {
  pub:
    // Value used by `MatrixMode` when rendering with `gg.render`. Example initializer: `value: 0`.
    value int
  }
  // Represents pipeline in `gg.render`. Pass to `render.Context.destroy_pipeline()` and `render.Context.load_pipeline()`.
  pub struct Pipeline {
  pub:
    // Blend mode used by `Pipeline` when rendering with `gg.render`. Example initializer: `blend_mode: .multiply`.
    blend_mode BlendMode
    // Identifier used to distinguish this `Pipeline` from other entries. Example initializer: `id: 42`.
    id int
    // Pips used by `Pipeline` when rendering with `gg.render`. Used by `destroy_pipeline()`.
    pips [num_primitive_types]gfx.Pipeline
  }
  // Represents state in `gg.render`. Inspect `base_vertex`, `bindings` and `color_format` on an instance.
  pub struct State {
  pub:
    // Base vertex used by `State` when rendering with `gg.render`.
    base_vertex int
    // Bindings used by `State` when rendering with `gg.render`.
    bindings gfx.Bindings
    // Color format used by `State` when rendering with `gg.render`.
    color_format gfx.PixelFormat
    // Commands used by `State` when rendering with `gg.render`. Iterate over `obj.commands` or inspect `obj.commands.len` before indexing.
    commands []Command
    // Commands count used by `State` when rendering with `gg.render`.
    commands_count int
    // Cur img used by `State` when rendering with `gg.render`.
    cur_img gfx.Image
    // Cur matrix mode used by `State` when rendering with `gg.render`.
    cur_matrix_mode MatrixMode
    // Cur prim used by `State` when rendering with `gg.render`.
    cur_prim Primitive
    // Cur smp used by `State` when rendering with `gg.render`.
    cur_smp gfx.Sampler
    // Def img used by `State` when rendering with `gg.render`.
    def_img gfx.Image
    // Def pip used by `State` when rendering with `gg.render`.
    def_pip Pipeline
    // Def smp used by `State` when rendering with `gg.render`.
    def_smp gfx.Sampler
    // Depth format used by `State` when rendering with `gg.render`.
    depth_format gfx.PixelFormat
    // Failure information returned for this `State` operation. Check it before relying on the associated data.
    error Error
    // Face winding used by `State` when rendering with `gg.render`.
    face_winding gfx.FaceWinding
    // Frame ID used by `State` when rendering with `gg.render`.
    frame_id int
    // Image data used by `State` when rendering with `gg.render`. Look up individual entries by key or iterate over key-value pairs.
    image_data map[int]ImageData
    // Flag indicating in begin for `State`.
    in_begin bool
    // Layer ID used by `State` when rendering with `gg.render`.
    layer_id int

    // Defaults to `true` when omitted from the `State` initializer.
    matrix_dirty bool
    // Matrix stack used by `State` when rendering with `gg.render`.
    matrix_stack [3][max_stack_depth]Mat4
    // Matrix tos used by `State` when rendering with `gg.render`.
    matrix_tos [3]int
    // Maximum commands used by `State` when rendering with `gg.render`.
    max_commands int
    // Maximum vertices used by `State` when rendering with `gg.render`.
    max_vertices int

    // Defaults to `1` when omitted from the `State` initializer.
    next_pipeline_id int
    // Pip stack used by `State` when rendering with `gg.render`.
    pip_stack [max_stack_depth]Pipeline
    // Pip tos used by `State` when rendering with `gg.render`.
    pip_tos int

    // Defaults to `1.0` when omitted from the `State` initializer.
    point_size f32

    // Defaults to `0xffffffff` when omitted from the `State` initializer.
    rgba u32

    // Defaults to `1` when omitted from the `State` initializer.
    sample_count int
    // Shader used by `State` when rendering with `gg.render`.
    shader gfx.Shader
    // Flag indicating texturing enabled for `State`.
    texturing_enabled bool
    // U used by `State` when rendering with `gg.render`.
    u f32
    // Uniforms used by `State` when rendering with `gg.render`. Iterate over `obj.uniforms` or inspect `obj.uniforms.len` before indexing.
    uniforms []Uniform
    // Uniforms count used by `State` when rendering with `gg.render`.
    uniforms_count int

    // Defaults to `-1` when omitted from the `State` initializer.
    update_frame_id int
    // Vbuf used by `State` when rendering with `gg.render`.
    vbuf gfx.Buffer
    // Vertex count used by `State` when rendering with `gg.render`.
    vertex_count int
    // Verts used by `State` when rendering with `gg.render`. Iterate over `obj.verts` or inspect `obj.verts.len` before indexing.
    verts []Vertex
    // Vtx count used by `State` when rendering with `gg.render`.
    vtx_count int
    // Vv used by `State` when rendering with `gg.render`.
    vv f32
  }
  // Represents uniform in `gg.render`. Inspect `mvp` and `tm` on an instance.
  pub struct Uniform {
  pub:
    // Mvp used by `Uniform` when rendering with `gg.render`.
    mvp Mat4
    // Tm used by `Uniform` when rendering with `gg.render`.
    tm Mat4
  }
  // Represents vertex in `gg.render`. Inspect `psize`, `rgba` and `u` on an instance.
  pub struct Vertex {
  pub:
    // Psize used by `Vertex` when rendering with `gg.render`.
    psize f32
    // RGBA used by `Vertex` when rendering with `gg.render`.
    rgba u32
    // U used by `Vertex` when rendering with `gg.render`. Example initializer: `u: 1`.
    u f32
    // V used by `Vertex` when rendering with `gg.render`. Example initializer: `v: 0`.
    v f32
    // Horizontal coordinate of `Vertex`. Example initializer: `x: 4`.
    x f32
    // Vertical coordinate of `Vertex`. Example initializer: `y: 0`.
    y f32
    // Depth coordinate of `Vertex`. Example initializer: `z: 0.0`.
    z f32
  }
