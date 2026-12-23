// `gg.canvas` draws 2D shapes using Skia Graphite's rendering algorithms through `gg`/sokol, without linking Skia. It supports Metal on macOS and OpenGL 4.3 or newer on Linux. The Metal backend targets bit-for-bit agreement with Graphite on the same GPU, for example when comparing a browser engine against Chromium screenshots. The Linux backend uses the same geometry, paint records and shader formulas through OpenGL; pixel identity across graphics backends or GPUs is not guaranteed.
module canvas

  // ClipOp combines a clip shape with the current clip, like SkClipOp.
  pub enum ClipOp

  // Corner indexes radii in clockwise order, starting at the top-left corner.
  pub enum Corner
  // Select one of the font edging alternatives in `gg.canvas`. Use the named variants when matching a value.
  pub enum FontEdging
  // Select one of the font hinting alternatives in `gg.canvas`. Use the named variants when matching a value.
  pub enum FontHinting
  // Select one of the gradient kind alternatives in `gg.canvas`. Use the named variants when matching a value.
  pub enum GradientKind
  // Select one of the paint style alternatives in `gg.canvas`. Use the named variants when matching a value.
  pub enum PaintStyle
  // Select one of the path convexity alternatives in `gg.canvas`. Returned by `canvas.Path.convexity()`.
  pub enum PathConvexity
  // Select one of the path direction alternatives in `gg.canvas`. Pass to `canvas.PathBuilder.add_oval()` and `canvas.PathBuilder.add_rect()`.
  pub enum PathDirection
  // Select one of the path fill type alternatives in `gg.canvas`. Pass to `canvas.PathBuilder.set_fill_type()`.
  pub enum PathFillType
  // Select one of the path verb alternatives in `gg.canvas`. Use the named variants when matching a value.
  pub enum PathVerb

  // RRectType classifies a rounded rectangle exactly like SkRRect::Type.
  pub enum RRectType
  // Select one of the stroke cap alternatives in `gg.canvas`. Use the named variants when matching a value.
  pub enum StrokeCap
  // Select one of the stroke join alternatives in `gg.canvas`. Use the named variants when matching a value.
  pub enum StrokeJoin
  // Select one of the tile mode alternatives in `gg.canvas`. Use the named variants when matching a value.
  pub enum TileMode

  // TransformType classifies a transform like skgpu::graphite::Transform::Type.
  pub enum TransformType
  // Test whether the receiver is opaque for `Color4f`.
  pub fn (s Color4f) is_opaque() bool

  // premul returns the premultiplied color, `{r * a, g * a, b * a, a}`.
  pub fn (s Color4f) premul() Color4f

  // to_rgba8 converts to 8-bit components like Sk4f_toL32: scale, add 0.5, pin
  // and truncate.
  pub fn (s Color4f) to_rgba8() [4]u8

  // to_sk_color converts to an 0xAARRGGBB SkColor like SkColor4f::toSkColor().
  // Components outside [0, 1] do not fit the 8-bit blitters and are rejected.
  pub fn (s Color4f) to_sk_color() !u32

  // free releases the context's GPU resources, and shuts sokol.gfx down if the
  // context set it up.
  pub fn (s GpuContext) free()

  // new_document_leaf_surface is new_surface() for a leaf the caller releases
  // with release_document_leaf_surface(). It may reuse the render targets of a
  // released surface of the same size and sample count, whose pixels are
  // then those of the earlier leaf until the caller writes or clears them.
  pub fn (s GpuContext) new_document_leaf_surface(width int, height int, sample_count int) !&GpuSurface

  // Graphite image-filter devices use the same approximate backing allocation
  // as save-layer devices. Its viewport still clips to the logical dimensions.
  pub fn (s GpuContext) new_filter_surface(width int, height int) !&GpuSurface

  // new_surface creates an offscreen surface, initially transparent black.
  pub fn (s GpuContext) new_surface(cfg GpuSurfaceConfig) !&GpuSurface

  // precompile creates every shader and pipeline that solid-color draws may
  // use, so later draws compile nothing. Embedders whose allocations are scoped
  // can call it where long-lived allocations belong. Gradient pipelines, of
  // which a program usually needs few, are created on first use; the caches
  // have room for every pipeline, so that never reallocates them.
  pub fn (s GpuContext) precompile()

  // clear discards pending draws and fills the surface with `color`.
  pub fn (s GpuSurface) clear(color Color4f)

  // clip_path clips later draws to a path, like SkCanvas::clipPath() on a
  // Graphite device: rect and oval paths under axis-aligned transforms clip as
  // rects and rrects; other paths become path elements, which Graphite draws
  // into the depth attachment regardless of `anti_alias`. Paths of 50 or more
  // verbs are not supported yet.
  pub fn (s GpuSurface) clip_path(path Path, op ClipOp, anti_alias bool) !

  // clip_rect clips later draws to `r` in local coordinates, like
  // SkCanvas::clipRect() on a Graphite device.
  pub fn (s GpuSurface) clip_rect(r Rect, op ClipOp, anti_alias bool) !

  // clip_rrect clips later draws to a rounded rectangle, like
  // SkCanvas::clipRRect() on a Graphite device.
  pub fn (s GpuSurface) clip_rrect(rr RRect, op ClipOp, anti_alias bool) !

  // concat multiplies the current matrix by the affine matrix `m`, like
  // SkCanvas::concat(SkM44): the product is rounded like SkM44::setConcat().
  pub fn (s GpuSurface) concat(m Matrix)

  // draw_alpha_mask shades an A8 coverage mask with the paint's floating-point
  // color, then applies the surface clip. Keep color multiplication in the GPU
  // draw: storing a low-opacity colored RGBA bitmap first loses coverage bits.
  pub fn (s GpuSurface) draw_alpha_mask(mask []u8, width int, height int, paint Paint) !
  // Draw document color RGBA using the current graphics context. Issue the call while recording the frame.
  pub fn (s GpuSurface) draw_document_color_rgba(levels [][]u8, width int, height int, natural_width int, natural_height int, x f32, y f32, destination_width f32, destination_height f32, color_transform DocumentImageColorTransform, destination_frame bool) !
  // Draw document color RGBA subset using the current graphics context. Issue the call while recording the frame.
  pub fn (s GpuSurface) draw_document_color_rgba_subset(levels [][]u8, width int, height int, natural_width int, natural_height int, x f32, y f32, destination_width f32, destination_height f32, color_transform DocumentImageColorTransform, destination_frame bool, subset [4]f32, origin [2]f32) !

  // Fractional JPEG RGB must reach the image shader without an RGBA8 store.
  pub fn (s GpuSurface) draw_document_float_rgba(pixels []f32, width int, height int, x f32, y f32) !

  // Pattern coordinates retain the natural image frame; the hardware sampler
  // interpolates across repeated edges instead of clamping each materialized tile.
  pub fn (s GpuSurface) draw_document_repeated_rgba(pixels []u8, width int, height int, x f32, y f32, bounds Rect) !

  // Draw a small document image through the texture shader. Source texels are
  // straight RGBA8; the sampled texture owns their premultiplied BGRA8 form.
  pub fn (s GpuSurface) draw_document_rgba(pixels []u8, width int, height int, x f32, y f32) !
  // Draw document scaled float RGBA using the current graphics context. Issue the call while recording the frame.
  pub fn (s GpuSurface) draw_document_scaled_float_rgba(levels [][]f32, width int, height int, natural_width int, natural_height int, x f32, y f32, destination_width f32, destination_height f32) !

  // Decoded document pixels are already premultiplied. The ordinary image
  // shader performs the final bilinear sample and destination blend once.
  pub fn (s GpuSurface) draw_document_scaled_rgba(levels [][]u8, width int, height int, natural_width int, natural_height int, x f32, y f32, destination_width f32, destination_height f32) !

  // draw_drrect fills the area between two rounded rectangles, like
  // SkCanvas::drawDRRect() on a Graphite device.
  pub fn (s GpuSurface) draw_drrect(outer RRect, inner RRect, paint Paint) !

  // draw_float_alpha_mask_texture shades the R32Float coverage of a Metal texture with the
  // paint's color. Metal samples the R32Float coverage as (r, r, r, r). Sokol keeps the
  // borrowed texture alive through the queued draw and surface readback.
  pub fn (s GpuSurface) draw_float_alpha_mask_texture(texture voidptr, width int, height int, paint Paint) !

  // draw_line strokes a line like SkCanvas::drawLine(): drawPoints() in lines
  // mode with the paint as a stroke (or hairline) style.
  pub fn (s GpuSurface) draw_line(x0 f32, y0 f32, x1 f32, y1 f32, paint Paint) !

  // A resolved filter layer retains its affine transform until this draw.
  pub fn (s GpuSurface) draw_linear_alpha_mask(mask []u8, width int, height int, paint Paint) !

  // Keep a filter's RGBA resolve separate from its final affine sample.
  pub fn (s GpuSurface) draw_linear_premultiplied_layer(bgra []u8, width int, height int, anti_alias bool) !

  // draw_msaa_trigger records the effects of the draw that makes Graphite render
  // a pass with 4x MSAA: a tiny transparent path at the origin, drawn with the
  // stencil-and-cover path renderer, like `force_msaa_render_pass()` in Vox's
  // native Graphite backend. It covers no samples, so it is not rendered, but
  // it takes the next depth, an order, cache entries and bounds that change how
  // the later draws are sorted and batched. Use it on 4x MSAA surfaces where
  // the reproduced renderer drew that path.
  pub fn (s GpuSurface) draw_msaa_trigger()

  // draw_oval draws an ellipse inscribed in `r`, like SkCanvas::drawOval().
  pub fn (s GpuSurface) draw_oval(r Rect, paint Paint) !

  // draw_path draws a path like SkCanvas::drawPath() on a Graphite device.
  // Paths that Graphite draws as rects, ovals or double rects use those
  // renderers; other filled paths use the MSAA tessellation renderers (convex
  // wedges, or stencil-and-cover wedges, with an inverse cover for inverse
  // fills). It returns an error for draws that need renderers which are not
  // ported yet (inverse strokes, large complex paths).
  pub fn (s GpuSurface) draw_path(path Path, paint Paint) !

  // draw_rect draws a rectangle like SkCanvas::drawRect() on a Graphite device.
  // It returns an error for draws that need renderers which are not ported yet.
  pub fn (s GpuSurface) draw_rect(r Rect, paint Paint) !

  // draw_rrect draws a rounded rectangle like SkCanvas::drawRRect() on a
  // Graphite device.
  pub fn (s GpuSurface) draw_rrect(rr RRect, paint Paint) !

  // flush renders the pending draws.
  pub fn (s GpuSurface) flush() !
  // Release the storage owned by this instance. Discard outstanding views into its data before freeing it.
  pub fn (s GpuSurface) free()

  // read_document_region renders the pending draws like read_pixels() and
  // copies one rectangle of the surface into BGRA8 premultiplied `pixels`,
  // whose rows are `pitch` bytes apart.
  pub fn (s GpuSurface) read_document_region(pixels voidptr, pitch int, x int, y int, width int, height int) !

  // read_pixels renders the pending draws and copies the surface into BGRA8
  // premultiplied `pixels` with a row stride of `pitch` bytes.
  pub fn (s GpuSurface) read_pixels(pixels voidptr, pitch int) !

  // release_document_leaf_surface frees the surface like free(), keeping its
  // render targets for a later leaf surface. A surface with an open layer, or
  // one that is a layer, is freed.
  pub fn (s GpuSurface) release_document_leaf_surface()

  // restore mirrors SkCanvas::restore(): it restores the matrix and the clip
  // of the matching save, recording the depth-only draws of the removed
  // elements. Restoring the save of save_layer() draws the layer.
  pub fn (s GpuSurface) restore()

  // save mirrors SkCanvas::save(): the matrix and the clip can be restored
  // later.
  pub fn (s GpuSurface) save()

  // save_layer mirrors SkCanvas::saveLayer() without a paint: later draws go
  // to a transparent layer covering the device clip bounds (intersected with
  // `bounds`, in local coordinates), which the matching restore() draws onto
  // the device through the clip of the save.
  pub fn (s GpuSurface) save_layer(bounds ?Rect) !

  // set_matrix replaces the local to device transform of later draws.
  pub fn (s GpuSurface) set_matrix(m Matrix)

  // take_document_image flushes a surface and transfers ownership of its color
  // attachment. Free the surface before sampling the image and destroy the image
  // after its queued draws have been submitted.
  pub fn (s GpuSurface) take_document_image() !gfx.Image

  // write_document_region replaces one rectangle of the surface with BGRA8
  // premultiplied pixels and discards pending draws, like write_pixels() for
  // that rectangle. `pixels` addresses the rectangle's first pixel and its rows
  // are `pitch` bytes apart. Pixels outside the rectangle keep their previous
  // contents, which are undefined on a new surface: use it only when the later
  // draws and read_document_region() stay inside the rectangle.
  pub fn (s GpuSurface) write_document_region(pixels voidptr, pitch int, x int, y int, width int, height int) !

  // write_pixels replaces the surface contents with BGRA8 premultiplied pixels,
  // discarding pending draws.
  pub fn (s GpuSurface) write_pixels(pixels voidptr, pitch int) !

  // bounds mirrors SkPath::getBounds(): the bounds of the points, ignoring a
  // trailing move unless it is the only verb.
  pub fn (s Path) bounds() Rect

  // convexity mirrors SkPathPriv::ComputeConvexity().
  pub fn (s Path) convexity() PathConvexity
  // Test whether the receiver is convex for `Path`.
  pub fn (s Path) is_convex() bool
  // Test whether the collection contains no entries. This is independent of allocated capacity.
  pub fn (s Path) is_empty() bool

  // is_even_odd reports whether the fill rule, ignoring inversion, is even-odd.
  pub fn (s Path) is_even_odd() bool
  // Test whether the receiver is finite for `Path`.
  pub fn (s Path) is_finite() bool
  // Test whether the receiver is inverse fill for `Path`.
  pub fn (s Path) is_inverse_fill() bool
  // Test whether the receiver is last contour closed for `Path`.
  pub fn (s Path) is_last_contour_closed() bool

  // is_line mirrors SkPath::isLine().
  pub fn (s Path) is_line() ?(Point, Point)

  // is_oval mirrors SkPath::isOval(): only paths made by addOval alone.
  pub fn (s Path) is_oval() ?Rect

  // is_rect mirrors SkPath::isRect(): the rectangle and whether it is closed.
  pub fn (s Path) is_rect() ?(Rect, bool)

  // add_oval mirrors SkPathBuilder::addOval(oval, dir, index).
  pub fn (s PathBuilder) add_oval(r Rect, dir PathDirection, start int)

  // add_rect mirrors SkPathBuilder::addRect(rect, dir, index); SkPathBuilder's
  // default start index is 0.
  pub fn (s PathBuilder) add_rect(r Rect, dir PathDirection, start int)

  // add_rrect mirrors SkPathBuilder::addRRect(rrect, dir, index): rects and
  // ovals become those contours. SkPathBuilder's default start index is 6 for
  // clockwise and 7 for counter-clockwise contours.
  pub fn (s PathBuilder) add_rrect(rr RRect, dir PathDirection, start int)

  // arc_to_svg mirrors SkPathBuilder::arcTo(SkPoint rad, angle, arcLarge,
  // arcSweep, endPt): an SVG elliptical arc from the last point, added as
  // conics.
  pub fn (s PathBuilder) arc_to_svg(rad_x f32, rad_y f32, angle f32, large bool, sweep PathDirection, x f32, y f32)
  // Finish using the underlying resource and release its handle.
  pub fn (s PathBuilder) close()
  // Conic to using the `gg.canvas` API. Use `PathBuilder.conic_to` with the path builder state.
  pub fn (s PathBuilder) conic_to(x1 f32, y1 f32, x2 f32, y2 f32, w f32)
  // Cubic to using the `gg.canvas` API. Use `PathBuilder.cubic_to` with the path builder state.
  pub fn (s PathBuilder) cubic_to(x1 f32, y1 f32, x2 f32, y2 f32, x3 f32, y3 f32)

  // detach returns the path and resets the builder, like SkPathBuilder::detach().
  pub fn (s PathBuilder) detach() Path
  // Line to using the `gg.canvas` API. Use `PathBuilder.line_to` with the path builder state.
  pub fn (s PathBuilder) line_to(x f32, y f32)
  // Move to using the `gg.canvas` API. Use `PathBuilder.move_to` with the path builder state.
  pub fn (s PathBuilder) move_to(x f32, y f32)
  // Quad to using the `gg.canvas` API. Use `PathBuilder.quad_to` with the path builder state.
  pub fn (s PathBuilder) quad_to(x1 f32, y1 f32, x2 f32, y2 f32)
  // Change the fill type for `PathBuilder`.
  pub fn (s PathBuilder) set_fill_type(ft PathFillType)
  // Bounds using the `gg.canvas` API. Use `RRect.bounds` with the r rect state.
  pub fn (s RRect) bounds() Rect

  // inset mirrors SkRRect::inset(): the rectangle is inset by (dx, dy) and
  // every non-zero radius shrinks by the same amount. Negative amounts outset.
  pub fn (s RRect) inset(dx f32, dy f32) RRect
  // Test whether the collection contains no entries. This is independent of allocated capacity.
  pub fn (s RRect) is_empty() bool
  // Test whether the receiver is oval for `RRect`.
  pub fn (s RRect) is_oval() bool
  // Test whether the receiver is rect for `RRect`.
  pub fn (s RRect) is_rect() bool

  // is_simple reports SkRRect::isSimple(): all corners share one radius pair.
  pub fn (s RRect) is_simple() bool

  // outset mirrors SkRRect::outset().
  pub fn (s RRect) outset(dx f32, dy f32) RRect
  // Radius using the `gg.canvas` API. Use `RRect.radius` with the r rect state.
  pub fn (s RRect) radius(corner Corner) Point

  // clear fills the surface with a premultiplied 0xAARRGGBB value.
  pub fn (s RasterSurface) clear(pm_color u32)

  // draw_glyphs draws positioned glyphs: glyph i is placed at `origin + positions[i]`.
  // Text drawing and typeface/cache cleanup must run serially.
  pub fn (s RasterSurface) draw_glyphs(font Font, glyphs []u16, positions []Point, origin Point, paint Paint) !
  // Change the matrix for `RasterSurface`.
  pub fn (s RasterSurface) set_matrix(m Matrix)
  // Area using the `gg.canvas` API. Use `Rect.area` with the rect state.
  pub fn (s Rect) area() f32
  // Bottom using the `gg.canvas` API. Use `Rect.bottom` with the rect state.
  pub fn (s Rect) bottom() f32

  // center returns `(left * 0.5 + right * 0.5, top * 0.5 + bottom * 0.5)`.
  pub fn (s Rect) center() Point
  // Test whether the supplied value occurs in the input.
  pub fn (s Rect) contains(o Rect) bool
  // Height using the `gg.canvas` API. Use `Rect.height` with the rect state.
  pub fn (s Rect) height() f32
  // Inset using the `gg.canvas` API. Use `Rect.inset` with the rect state.
  pub fn (s Rect) inset(d f32) Rect
  // Intersect using the `gg.canvas` API. Use `Rect.intersect` with the rect state.
  pub fn (s Rect) intersect(o Rect) Rect

  // intersects reports a positive-area overlap, like Graphite's Rect::intersects().
  pub fn (s Rect) intersects(o Rect) bool

  // is_empty_negative_or_nan reports a non-positive width or height, or NaN.
  pub fn (s Rect) is_empty_negative_or_nan() bool
  // Test whether the receiver is finite for `Rect`.
  pub fn (s Rect) is_finite() bool
  // Join using the `gg.canvas` API. Use `Rect.join` with the rect state.
  pub fn (s Rect) join(o Rect) Rect
  // Left using the `gg.canvas` API. Use `Rect.left` with the rect state.
  pub fn (s Rect) left() f32
  // Nearly equals using the `gg.canvas` API. Use `Rect.nearly_equals` with the rect state.
  pub fn (s Rect) nearly_equals(o Rect, epsilon f32) bool
  // Outset using the `gg.canvas` API. Use `Rect.outset` with the rect state.
  pub fn (s Rect) outset(d f32) Rect
  // Right using the `gg.canvas` API. Use `Rect.right` with the rect state.
  pub fn (s Rect) right() f32

  // round rounds each edge with `floor(x + 0.5)`, like SkRect::round().
  pub fn (s Rect) round() Rect

  // round_out returns the smallest integer rectangle containing `r`.
  pub fn (s Rect) round_out() Rect

  // sorted swaps inverted edges.
  pub fn (s Rect) sorted() Rect
  // Top using the `gg.canvas` API. Use `Rect.top` with the rect state.
  pub fn (s Rect) top() f32

  // width returns `-(left + -right)`, which equals Skia's `right - left`.
  pub fn (s Rect) width() f32

  // inverse_map_rect maps a device-space rectangle back to local space. Like
  // Graphite it classifies the inverse with the forward transform's type.
  pub fn (s Transform) inverse_map_rect(r Rect) Rect

  // local_aa_radius returns the local-space distance that maps to at least one
  // device pixel, like Transform::localAARadius() for non-perspective matrices.
  pub fn (s Transform) local_aa_radius() f32

  // map_rect maps a rectangle to device space.
  pub fn (s Transform) map_rect(r Rect) Rect
  // Valid using the `gg.canvas` API. Use `Transform.valid` with the transform state.
  pub fn (s Transform) valid() bool

  // free releases this face's font bytes, FreeType resources and cached strikes.
  // It is idempotent; drawing and cleanup must be serial, and drawing after free fails.
  pub fn (s Typeface) free()

  // Color4f.from_rgba8 converts 8-bit components exactly like SkColor4f::FromColor().
  pub fn Color4f.from_rgba8(r u8, g u8, b u8, a u8) Color4f

  // Gradient.two_point_conical mirrors the shader that
  // SkShaders::TwoPointConicalGradient() makes for `g`'s colors: concentric
  // gradients that start at a point are radial gradients. Expanding concentric
  // gradients also support repeat and mirror tiling with a focal radius.
  // Off-center gradients can expand from a contained or internally tangent
  // focal circle. Tangent repeat with a point focus follows SVG's edge rule.
  pub fn Gradient.two_point_conical(start Point, start_radius f32, end Point, end_radius f32, g Gradient) !Gradient

  // Return the identity transform. Applying it leaves point coordinates unchanged.
  pub fn Matrix.identity() Matrix

  // Scale horizontal coordinates by `sx` and vertical coordinates by `sy`.
  pub fn Matrix.scale(sx f32, sy f32) Matrix

  // Translate points by `dx` horizontally and `dy` vertically.
  pub fn Matrix.translate(dx f32, dy f32) Matrix

  // Matrix.values creates a matrix from nine row-major values, like SkMatrix::set9().
  pub fn Matrix.values(values [9]f32) Matrix

  // Paint.rgba8 creates a fill paint from 8-bit components, like SkPaint::setColor().
  pub fn Paint.rgba8(r u8, g u8, b u8, a u8) Paint

  // RRect.from_rect returns a rectangle without rounded corners.
  pub fn RRect.from_rect(rect Rect) RRect

  // RRect.oval returns the ellipse inscribed in `rect`, like SkRRect::setOval().
  pub fn RRect.oval(rect Rect) RRect

  // RRect.rect_radii mirrors SkRRect::setRectRadii(). `radii` lists the x/y
  // radius pairs of the four corners in clockwise order from the top left.
  pub fn RRect.rect_radii(rect Rect, radii [4]Point) RRect

  // Rect.infinite_inverted returns `[inf, inf, -inf, -inf]`, the identity for
  // `join`.
  pub fn Rect.infinite_inverted() Rect

  // Rect.ltrb creates a rectangle from its edges.
  pub fn Rect.ltrb(left f32, top f32, right f32, bottom f32) Rect

  // Rect.xywh creates a rectangle from its origin and size.
  pub fn Rect.xywh(x f32, y f32, width f32, height f32) Rect

  // Create a canvas transform from the supplied matrix.
  pub fn Transform.new(matrix Matrix) Transform

  // Typeface.from_ct_font wraps (and retains) an existing CTFontRef, like
  // SkMakeTypefaceFromCTFont(). Glyphs are sized from copies of this font.
  pub fn Typeface.from_ct_font(ct_font voidptr) !&Typeface

  // Typeface.from_data loads the first face of TrueType/OpenType font data.
  // The face owns a copy of the bytes; the caller can release or reuse its array.
  pub fn Typeface.from_data(data []u8) !&Typeface

  // Typeface.from_file is unsupported without a native text backend.
  pub fn Typeface.from_file(path string) !&Typeface

  // clear_text_cache releases cached glyph masks and each backend's strike resources.
  // Call serially with text drawing; live typefaces remain usable afterwards.
  pub fn clear_text_cache()

  // Document tiles share multisampling with clips that need the path renderer.
  pub fn document_image_clip_requires_msaa(rect Rect, radii [4]Point) bool
  // Document image srgb gamut supported using the `gg.canvas` API. Import `gg.canvas` and call `canvas.document_image_srgb_gamut_supported`.
  pub fn document_image_srgb_gamut_supported() bool

  // Reused and newly created leaf surface targets in this process.
  pub fn document_leaf_surface_statistics() (u64, u64)

  // new_gpu_context creates a context for GPU rendering using Metal on macOS,
  // OpenGL 4.3 on Linux, or an initialized D3D11 or OpenGL 4.3 context on
  // Windows. It borrows initialized Sokol contexts and creates an offscreen
  // device on macOS or Linux when needed. Use and free it on the
  // thread where it was created, after freeing its surfaces.
  pub fn new_gpu_context() !&GpuContext
  // New raster surface using the `gg.canvas` API. Handle failure with `or { ... }` or propagate it with `!`.
  pub fn new_raster_surface(cfg RasterSurfaceConfig) !RasterSurface

  // Lazy embedded resources retain their byte cache. The owner calls this with
  // its persistent arena active before any paint scope can load the shared file.
  pub fn prepare_document_shader_resources()

  // Color4f is an sRGB color with float components, not premultiplied unless
  // stated otherwise.
  pub struct Color4f {
  pub:
    // Alpha channel controlling transparency of `Color4f`. Used by `premul()` and `is_opaque()`.
    a f32
    // Blue color channel of `Color4f`. Used by `premul()` and `to_rgba8()`.
    b f32
    // Green color channel of `Color4f`. Used by `premul()` and `to_rgba8()`.
    g f32
    // Red color channel of `Color4f`. Used by `premul()` and `to_rgba8()`.
    r f32
  }

  // Power transfer followed by a column-major linear-light gamut transform.
  // Zero gamma retains the ordinary image shader. Negative gamma selects the
  // standard piecewise sRGB curve before converting into the destination gamut.
  pub struct DocumentImageColorTransform {
  pub:
    // Gamma used by `DocumentImageColorTransform` when rendering with `gg.canvas`. Pass to `canvas.GpuSurface.draw_document_color_rgba()` and `canvas.GpuSurface.draw_document_color_rgba_subset()`.
    gamma f32
    // Gamut used by `DocumentImageColorTransform` when rendering with `gg.canvas`. Pass to `canvas.GpuSurface.draw_document_color_rgba()` and `canvas.GpuSurface.draw_document_color_rgba_subset()`.
    gamut [9]f32
    // Flag indicating image quad coords for `DocumentImageColorTransform`. Pass to `canvas.GpuSurface.draw_document_color_rgba()` and `canvas.GpuSurface.draw_document_color_rgba_subset()`.
    image_quad_coords bool
    // Flag indicating yuv420 atlas for `DocumentImageColorTransform`. Pass to `canvas.GpuSurface.draw_document_color_rgba()` and `canvas.GpuSurface.draw_document_color_rgba_subset()`.
    yuv420_atlas bool

    // Strict source-subset bounds in luma coordinates. The YUV variant uses
    // the otherwise inactive gamut payload for these four values.
    yuv_chroma_bounds [4]f32
    // Flag indicating yuv JPEG full for `DocumentImageColorTransform`. Pass to `canvas.GpuSurface.draw_document_color_rgba()` and `canvas.GpuSurface.draw_document_color_rgba_subset()`.
    yuv_jpeg_full bool
    // Flag indicating yuv rec601 limited for `DocumentImageColorTransform`. Pass to `canvas.GpuSurface.draw_document_color_rgba()` and `canvas.GpuSurface.draw_document_color_rgba_subset()`.
    yuv_rec601_limited bool
  }

  // Font holds the settings of an SkFont. The defaults are SkFont's.
  pub struct Font {
  pub:

    // Defaults to `true` when omitted from the `Font` initializer.
    baseline_snap bool
    // Edging used by `Font` when rendering with `gg.canvas`. Defaults to `.antialias`.
    edging FontEdging
    // Flag indicating embedded bitmaps for `Font`. Pass to `canvas.RasterSurface.draw_glyphs()`.
    embedded_bitmaps bool
    // Flag indicating embolden for `Font`. Example initializer: `embolden: true`.
    embolden bool
    // Hinting used by `Font` when rendering with `gg.canvas`. Defaults to `.normal`.
    hinting FontHinting
    // Flag indicating linear metrics for `Font`. Example initializer: `linear_metrics: true`.
    linear_metrics bool

    // Defaults to `1` when omitted from the `Font` initializer.
    scale_x f32

    // Defaults to `12` when omitted from the `Font` initializer.
    size f32
    // Skew x used by `Font` when rendering with `gg.canvas`. Used by `draw_glyphs()`.
    skew_x f32
    // Flag indicating subpixel for `Font`. Example initializer: `subpixel: true`.
    subpixel bool
    // Typeface used by `Font` when rendering with `gg.canvas`. Defaults to `unsafe { nil }`.
    typeface &Typeface
  }

  // GpuContext owns the GPU resources shared by all surfaces: shaders,
  // pipelines and the static vertex data of the render steps. It uses the
  // application's sokol.gfx context, or sets up a headless Metal (macOS) or
  // OpenGL 4.3 (Linux) context when sokol.gfx is not initialized yet.
  pub struct GpuContext {
  }

  // GpuSurface records draws using Skia Graphite's render steps. Pixel transfers
  // use premultiplied BGRA8 on both backends; Metal rendering matches Graphite's
  // Metal output, while OpenGL uses the same geometry and paint algorithms.
  pub struct GpuSurface {
  pub:
    // Vertical extent of `GpuSurface`. Example initializer: `height: 48`. Used by `release_document_leaf_surface()` and `draw_msaa_trigger()`.
    height int
    // Sample count used by `GpuSurface` when rendering with `gg.canvas`. Example initializer: `sample_count: 1`. Used by `release_document_leaf_surface()` and `flush()`.
    sample_count int
    // Horizontal extent of `GpuSurface`. Example initializer: `width: 64`. Used by `release_document_leaf_surface()` and `draw_msaa_trigger()`.
    width int
  }

  // GpuSurfaceConfig selects the size and sample count of a surface.
  pub struct GpuSurfaceConfig {
  pub:
    // Vertical extent of `GpuSurfaceConfig`. Used by `new_surface()`.
    height int

    // 4 renders with 4x MSAA like a Graphite pass that contains an MSAA draw;
    // 1 renders single-sampled.
    sample_count int
    // Horizontal extent of `GpuSurfaceConfig`. Used by `new_surface()`.
    width int
  }

  // Gradient is a linear or radial gradient shader, like
  // SkShaders::LinearGradient() and SkShaders::RadialGradient() with colors in
  // sRGB, interpolated in the destination color space.
  pub struct Gradient {
  pub:

    // Unpremultiplied colors, and their positions in [0, 1]; without
    // positions the colors are evenly spaced.
    colors []Color4f
    // Kind used by `Gradient` when rendering with `gg.canvas`. Example initializer: `kind: .radial`.
    kind GradientKind
    // Local matrix used by `Gradient` when rendering with `gg.canvas`. Defaults to `Matrix.identity()`.
    local_matrix Matrix

    // The start and end points of a linear gradient, or the center of a
    // radial gradient in `p0`.
    p0 Point
    // P1 used by `Gradient` when rendering with `gg.canvas`. Gradient is a linear or radial gradient shader, like SkShaders::LinearGradient() and SkShaders::RadialGradient() with colors in sRGB, interpolated in the destination color space.
    p1 Point
    // Positions used by `Gradient` when rendering with `gg.canvas`. Iterate over `obj.positions` or inspect `obj.positions.len` before indexing.
    positions []f32

    // Interpolates premultiplied colors, like
    // SkGradient::Interpolation::InPremul::kYes.
    premul bool
    // Flag indicating radial average for `Gradient`.
    radial_average bool
    // Radial bias used by `Gradient` when rendering with `gg.canvas`. Gradient is a linear or radial gradient shader, like SkShaders::LinearGradient() and SkShaders::RadialGradient() with colors in sRGB, interpolated in the destination color space.
    radial_bias f32
    // Radial focus used by `Gradient` when rendering with `gg.canvas`. Gradient is a linear or radial gradient shader, like SkShaders::LinearGradient() and SkShaders::RadialGradient() with colors in sRGB, interpolated in the destination color space.
    radial_focus f32
    // Flag indicating radial tangent for `Gradient`. Example initializer: `radial_tangent: true`.
    radial_tangent bool
    // Radial unit used by `Gradient` when rendering with `gg.canvas`. Match the option or use `or { ... }` when the field is absent.
    radial_unit ?Matrix
    // Distance from the center to the perimeter of `Gradient`.
    radius f32
    // Tile mode used by `Gradient` when rendering with `gg.canvas`. Gradient is a linear or radial gradient shader, like SkShaders::LinearGradient() and SkShaders::RadialGradient() with colors in sRGB, interpolated in the destination color space.
    tile_mode TileMode
  }

  // Matrix is a 3x3 transform in SkMatrix's row-major order:
  // `[scale_x, skew_x, trans_x, skew_y, scale_y, trans_y, persp_0, persp_1, persp_2]`.
  //
  // Create matrices with the constructors; the zero value `Matrix{}` is not a
  // valid transform.
  pub struct Matrix {
  pub:
    // M used by `Matrix` when rendering with `gg.canvas`. Used by `Transform()`.
    m [9]f32
  }

  // Paint holds the color, shader and style of a draw, like SkPaint.
  pub struct Paint {
  pub:
    // Flag indicating anti alias for `Paint`. Example initializer: `anti_alias: true`. Used by `draw_path()` and `draw_float_alpha_mask_texture()`.
    anti_alias bool
    // Cap used by `Paint` when rendering with `gg.canvas`. Example initializer: `cap: .square`.
    cap StrokeCap
    // Color applied when rendering of `Paint`. Defaults to `Color4f{0, 0, 0, 1}`. Used by `draw_float_alpha_mask_texture()`.
    color Color4f

    // Dither the shading, like SkPaint::setDither(); gradients require it.
    dither bool

    // A gradient shades the draw instead of the color, whose alpha would
    // modulate it (only opaque colors are supported).
    gradient ?Gradient
    // Join used by `Paint` when rendering with `gg.canvas`. Pass to `canvas.GpuSurface.draw_alpha_mask()` and `canvas.GpuSurface.draw_drrect()`.
    join StrokeJoin

    // Defaults to `4` when omitted from the `Paint` initializer.
    miter_limit f32
    // Stroke width used by `Paint` when rendering with `gg.canvas`. Example initializer: `stroke_width: 4`.
    stroke_width f32
    // Style used by `Paint` when rendering with `gg.canvas`. Example initializer: `style: .stroke`. Used by `draw_path()` and `draw_rect()`.
    style PaintStyle
  }

  // Path is an immutable SkPath.
  pub struct Path {
  pub:
    // Fill type used by `Path` when rendering with `gg.canvas`. Used by `draw_path()` and `is_inverse_fill()`.
    fill_type PathFillType
    // Points used by `Path` when rendering with `gg.canvas`. Used by `bounds()` and `is_finite()`.
    points []Point
    // Verbs used by `Path` when rendering with `gg.canvas`. Used by `clip_path()` and `is_empty()`.
    verbs []PathVerb
    // Weights used by `Path` when rendering with `gg.canvas`. Iterate over `obj.weights` or inspect `obj.weights.len` before indexing.
    weights []f32
  }

  // PathBuilder mirrors SkPathBuilder for the verbs gg.canvas supports.
  pub struct PathBuilder {
  }

  // Point is a 2D point or vector.
  pub struct Point {
  pub:
    // Horizontal coordinate of `Point`. Used by `Gradient()` and `draw_glyphs()`.
    x f32
    // Vertical coordinate of `Point`. Used by `Gradient()` and `draw_glyphs()`.
    y f32
  }

  // RRect is a rectangle with elliptical corners. Construction normalizes the
  // radii exactly like SkRRect (clamping, proportional scaling and type
  // classification), because renderers depend on the resulting values.
  pub struct RRect {
  pub:
    // Radii used by `RRect` when rendering with `gg.canvas`. Used by `radius()` and `inset()`.
    radii [4]Point
    // Rect used by `RRect` when rendering with `gg.canvas`. Used by `clip_rrect()` and `draw_rrect()`.
    rect Rect
    // Typ used by `RRect` when rendering with `gg.canvas`. Example initializer: `typ: .empty`. Used by `draw_rrect()` and `is_rect()`.
    typ RRectType
  }

  // RasterSurface is a CPU pixel buffer in BGRA8 premultiplied order (each u32
  // is 0xAARRGGBB, Skia's kN32 SkPMColor on little-endian platforms)
  // that draws like an SkCanvas over SkSurfaces::WrapPixels() with an sRGB
  // color space.
  pub struct RasterSurface {
  pub:
    // Vertical extent of `RasterSurface`. Returned by `canvas.new_raster_surface()`.
    height int
    // Matrix used by `RasterSurface` when rendering with `gg.canvas`. Defaults to `Matrix.identity()`. Used by `set_matrix()` and `draw_glyphs()`.
    matrix Matrix
    // Pixels used by `RasterSurface` when rendering with `gg.canvas`. Used by `clear()`.
    pixels []u32
    // Props used by `RasterSurface` when rendering with `gg.canvas`. Used by `draw_glyphs()`.
    props SurfaceProps
    // Horizontal extent of `RasterSurface`. Returned by `canvas.new_raster_surface()`.
    width int
  }
  // Options for raster surface in `gg.canvas`. Pass to `canvas.new_raster_surface()`.
  pub struct RasterSurfaceConfig {
  pub:
    // Vertical extent of `RasterSurfaceConfig`. Used by `new_raster_surface()`.
    height int
    // Set props when constructing `RasterSurfaceConfig`. Used by `new_raster_surface()`.
    props SurfaceProps
    // Horizontal extent of `RasterSurfaceConfig`. Used by `new_raster_surface()`.
    width int
  }

  // Rect is an axis-aligned rectangle. Like Skia Graphite's geometry Rect it
  // stores `[left, top, -right, -bottom]`, so that the derived values (width,
  // center, intersections, ...) are computed with the same floating-point
  // operations and therefore round identically.
  pub struct Rect {
  pub:
    // Vals used by `Rect` when rendering with `gg.canvas`. Used by `left()` and `top()`.
    vals [4]f32
  }

  // SurfaceProps mirrors the text-related parts of SkSurfaceProps. Only an
  // unknown pixel geometry is supported (no LCD masks).
  pub struct SurfaceProps {
  pub:

    // Defaults to `0.5` when omitted from the `SurfaceProps` initializer.
    text_contrast f32
    // Text gamma used by `SurfaceProps` when rendering with `gg.canvas`. Example initializer: `text_gamma: 1`.
    text_gamma f32
  }

  // Transform caches the classification, inverse and scale factors of a local to
  // device matrix, like Graphite's Transform for an SkM44 created from an SkMatrix.
  pub struct Transform {
  pub:

    // The inverse, for types up to `.affine`.
    inverse Matrix
    // Matrix used by `Transform` when rendering with `gg.canvas`. Used by `map_rect()`.
    matrix Matrix
    // Maximum scale used by `Transform` when rendering with `gg.canvas`. Example initializer: `max_scale: 1`.
    max_scale f32
    // Minimum scale used by `Transform` when rendering with `gg.canvas`. Example initializer: `min_scale: 1`. Used by `local_aa_radius()`.
    min_scale f32
    // Typ used by `Transform` when rendering with `gg.canvas`. Example initializer: `typ: .perspective`. Used by `valid()` and `map_rect()`.
    typ TransformType
  }

  // Typeface owns a native font face loaded through CoreText on macOS or
  // FreeType on Linux. Drawing and cleanup must run serially on the drawing thread.
  pub struct Typeface {
  pub:
    // Identifier used to distinguish this `Typeface` from other entries. Used by `free()`.
    id u32
  }
