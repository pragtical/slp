// `resize` scales any `image.Image` using bilinear interpolation by default, or nearest-neighbor sampling with `interpolation: .nearest_neighbor`. Bilinear sampling respects premultiplied alpha. See image for an image-file resizing example.
module draw

  // Interpolation chooses the sampling method used by resize.
  pub enum Interpolation

  // resize scales src to width by height, preserving alpha and respecting source bounds.
  pub fn resize(src image.Image, width int, height int, options ResizeOptions) !image.NRGBA

  // ResizeOptions selects resize interpolation, defaulting to bilinear.
  pub struct ResizeOptions {
  pub:
    // Set interpolation when constructing `ResizeOptions`. Defaults to `.bilinear`. Used by `resize()`.
    interpolation Interpolation
  }
