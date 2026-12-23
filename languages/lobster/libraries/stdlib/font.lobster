// sets a freetype/OTF/TTF font as current (and loads it from disk the first time). returns true if success.
def gl.set_font_name(filename: string) -> int:

// sets the font for rendering into this fontsize (in pixels). caches into a texture first time this size is used, flushes from cache if this size is not used an entire frame. font rendering will look best if using 1:1 pixels (careful with gl.scale/gl.translate). an optional outlinesize will give the font an outline. make sure to call this every frame. returns true if success
def gl.set_font_size(size: int, outlinesize: float = 0.000000, outlinecolor: float4 = nil) -> int:

// sets the max font size to render to bitmaps. any sizes specified over that by setfontsize will still work but cause scaled rendering. default 256
def gl.set_max_font_size(size: int):

// the current font size
def gl.get_font_size() -> int:

// the current font size
def gl.get_outline_size() -> float:

// renders a text with the current font (at the current coordinate origin)
def gl.text(text: string) -> string:

// the x/y size in pixels the given text would need
def gl.text_size(text: string) -> int2:

// the name of a glyph index, or empty string if the font doesn't have names
def gl.get_glyph_name(i: int) -> string:

// the char code of a glyph by specifying its name, or 0 if it can not be found (or if the font doesn't have names)
def gl.get_char_code(name: string) -> int:

// by default set_font_name sets the use of the "textured" shader. With this function you can turn that on/off to use a current shader instead.
def gl.use_default_font_shader(on: bool):
