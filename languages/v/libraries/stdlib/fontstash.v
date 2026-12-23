// `fontstash` is a thin wrapper over <https://github.com/memononen/fontstash>, which in turn is a light-weight online font texture atlas builder written in C. It uses stb_truetype to render fonts on demand to a texture atlas.
module fontstash

  // #flag -lfreetype
  pub const invalid
  // Select one of the align alternatives in `fontstash`. Pass to `fontstash.Context.set_alignment()`.
  pub enum Align
  // Select one of the error code alternatives in `fontstash`. Use the named variants when matching a value.
  pub enum ErrorCode
  // Select one of the flags alternatives in `fontstash`. Use the named variants when matching a value.
  pub enum Flags

  // add_fallback_font adds a fallback font to the `base` font id in the Context.
  // `fallback` is expected to be the id of a previous, successfully, added font.
  // add_fallback_font returns `1` on success, `0` otherwise.
  pub fn (s Context) add_fallback_font(base int, fallback int) int

  // add_font_mem adds the font data located in memory to the Context.
  // `name` is the human readable name for the font.
  // `free_data` indicates if `data` should be freed after the font is added.
  // The function returns the id of the font on success, `fontstash.invalid` otherwise.
  pub fn (s Context) add_font_mem(name string, data []u8, free_data bool) int

  // clear_state clears the current state.
  //
  // See also: push_state
  // See also: pop_state
  pub fn (s Context) clear_state()

  // draw_debug draws the stash texture for debugging.
  pub fn (s Context) draw_debug(x f32, y f32)

  // draw_text draws the `text` string at position `x`,`y`.
  // The function returns the `x` coordinate of the resulting render.
  pub fn (s Context) draw_text(x f32, y f32, text string) f32

  // expand_atlas expands the font texture atlas size to `width` x `height`.
  pub fn (s Context) expand_atlas(width int, height int) int

  // get_atlas_size returns the current size of the texture atlas which
  // the font is rendered to.
  pub fn (s Context) get_atlas_size() (int, int)

  // get_font_by_name returns the id of the font with `name` or
  // `fontstash.invalid` if no font with `name` could be found.
  pub fn (s Context) get_font_by_name(name string) int

  // get_texture_data returns the current Context's raw texture data.
  // `width` and `height` is assigned the size of the texture dimensions.
  pub fn (s Context) get_texture_data(width &int, height &int) &u8

  // line_bounds fills `miny` and `maxy` with the values of the `minimum`
  // and `maximum` line bounds respectively.
  pub fn (s Context) line_bounds(y f32, miny &f32, maxy &f32)

  // pop_state pops the current state from the state stack.
  //
  // See also: push_state
  // See also: clear_state
  pub fn (s Context) pop_state()

  // push_state pushes a new state on the state stack.
  // A state holds the current attributes of the rendering,
  // attributes are things like color, size, the font in use, blur effect etc.
  //
  // See also: pop_state
  // See also: clear_state
  // See also: set_size
  // See also: set_color
  // See also: set_spacing
  // See also: set_blur
  // See also: set_align
  // See also: set_font
  pub fn (s Context) push_state()

  // reset_atlas resets `width` x `height` of the font texture atlas.
  pub fn (s Context) reset_atlas(width int, height int) int

  // set_align sets the font aligning to `align` on the active state.
  //
  // See also: push_state
  // See also: pop_state
  // See also: clear_state
  pub fn (s Context) set_align(align int)

  // set_alignment sets the font aligning to the `align` flags.
  //
  // See also: push_state
  // See also: pop_state
  // See also: clear_state
  pub fn (s Context) set_alignment(align Align)

  // set_blur sets the font blur effect to `blur` on the active state.
  //
  // See also: push_state
  // See also: pop_state
  // See also: clear_state
  pub fn (s Context) set_blur(blur f32)

  // set_color sets the font color to `color` on the active state.
  //
  // See also: push_state
  // See also: pop_state
  // See also: clear_state
  pub fn (s Context) set_color(color u32)

  // set_error_callback sets `callback` as a function to be called if fontstash
  // encounter any errors. `uptr` can be used to pass custom userdata.
  pub fn (s Context) set_error_callback(callback fn (voidptr, i32, i32), uptr voidptr)

  // set_font sets the font used for this render on the active state.
  // `font_id` is the id of the loaded font.
  //
  // See also: push_state
  // See also: pop_state
  // See also: clear_state
  pub fn (s Context) set_font(font_id int)

  // set_size sets the font size to `size` on the active state.
  //
  // See also: push_state
  // See also: pop_state
  // See also: clear_state
  pub fn (s Context) set_size(size f32)

  // set_spacing sets the font spacing to `spacing` on the active state.
  //
  // See also: push_state
  // See also: pop_state
  // See also: clear_state
  pub fn (s Context) set_spacing(spacing f32)

  // text_bounds fills the `bounds` argument with the pixel dimensions
  // of the rendered `text` at position `x`,`y`.
  //
  // `bounds` is expected to be of type `mut bounds := [4]f32{}`.
  // Call example: `ctx.text_bounds(0, 0, 'example', &bounds[0])`.
  // `bounds[0]` is the `x` coordinate of the top-left point.
  // `bounds[1]` is the `y` coordinate of the top-left point.
  // `bounds[2]` is the `x` coordinate of the bottom-right point.
  // `bounds[3]` is the `y` coordinate of the bottom-right point.
  pub fn (s Context) text_bounds(x f32, y f32, text string, bounds &f32) f32

  // text_iter_init initializes the text iterator `iter`.
  pub fn (s Context) text_iter_init(iter &C.FONStextIter, x f32, y f32, str &char, end &char) int

  // text_iter_next advances `iter` to the next `quad`.
  pub fn (s Context) text_iter_next(iter &C.FONStextIter, quad &C.FONSquad) int

  // validate_texture fills the `dirty` argument with the pixel dimensions
  // of the dirty rectangle of the Context's raw texture, if any.
  //
  // `dirty` is expected to be of type `mut dirty := [4]int{}`.
  // Call example: `is_dirty := ctx.validate_texture(&dirty[0])`.
  // The function returns `1` if the texture has a dirty rectangle, `0` otherwise.
  pub fn (s Context) validate_texture(dirty &int) int

  // vert_metrics assigns the respective values of `ascender`, `descender` and `lineh`.
  pub fn (s Context) vert_metrics(ascender &f32, descender &f32, lineh &f32)

  // create_internal returns a fontstash Context allocated on the heap.
  //
  // See also: delete_internal
  pub fn create_internal(params &C.FONSparams) &Context

  // delete_internal deletes and free memory of `s` fontstash Context.
  //
  // See also: create_internal
  pub fn delete_internal(s &Context)
  // Represents c in `fontstash`. Inspect `ith`, `itw` and `params` on an instance.
  pub struct C {
  pub:
    // Ith of `C`.
    ith f32
    // Itw of `C`.
    itw f32
    // Params associated with `C`.
    params C.FONSparams
    // Tex data referenced by `C`. Ensure the referenced value remains valid while this field is in use. Defaults to `unsafe { nil }`.
    texData &u8
  }
  // Represents context in `fontstash`. Pass to `fontstash.delete_internal()`.
  pub type Context
