/// Creates a new spot colorant.
#let colorant(name, fallback) = colorant

/// A curve consisting of movements, lines, and Bézier segments.
/// ```typst
/// #curve(
/// fill: blue.lighten(80%),
/// stroke: blue,
/// curve.move((0pt, 50pt)),
/// curve.line((100pt, 50pt)),
/// curve.cubic(none, (90pt, 0pt), (50pt, 0pt)),
/// curve.close(),
/// )
/// ```
#let curve(fill: fill, fill-rule: fill-rule, stroke: stroke, ..components) = content

/// A raster or vector graphic.
/// ```typst
/// #figure(
/// image("molecular.jpg", width: 80%),
/// caption: [
/// A step in the molecular testing
/// pipeline of our lab.
/// ],
/// )
/// ```
#let image(source, format: format, width: width, height: height, alt: alt, page: page, fit: fit, scaling: scaling, icc: icc) = content

/// A line from one point to another.
/// ```typst
/// #set page(height: 100pt)
///
/// #line(length: 100%)
/// #line(end: (50%, 50%))
/// #line(
/// length: 4cm,
/// stroke: 2pt + maroon,
/// )
/// ```
#let line(start: start, end: end, length: length, angle: angle, stroke: stroke) = content

/// A closed polygon.
/// ```typst
/// #polygon(
/// fill: blue.lighten(80%),
/// stroke: blue,
/// (20%, 0pt),
/// (60%, 0pt),
/// (80%, 2cm),
/// (0%,  2cm),
/// )
/// ```
#let polygon(fill: fill, fill-rule: fill-rule, stroke: stroke, ..vertices) = content

/// A rectangle with optional content.
/// ```typst
/// // Without content.
/// #rect(width: 35%, height: 30pt)
///
/// // With content.
/// #rect[
/// Automatically sized \
/// to fit the content.
/// ]
/// ```
#let rect(width: width, height: height, fill: fill, stroke: stroke, radius: radius, inset: inset, outset: outset, body) = content

/// A square with optional content.
/// ```typst
/// // Without content.
/// #square(size: 40pt)
///
/// // With content.
/// #square[
/// Automatically \
/// sized to fit.
/// ]
/// ```
#let square(size: size, width: width, height: height, fill: fill, stroke: stroke, radius: radius, inset: inset, outset: outset, body) = content

/// An ellipse with optional content.
/// ```typst
/// // Without content.
/// #ellipse(width: 35%, height: 30pt)
///
/// // With content.
/// #ellipse[
/// #set align(center)
/// Automatically sized \
/// to fit the content.
/// ]
/// ```
#let ellipse(width: width, height: height, fill: fill, stroke: stroke, inset: inset, outset: outset, body) = content

/// A circle with optional content.
/// ```typst
/// // Without content.
/// #circle(radius: 25pt)
///
/// // With content.
/// #circle[
/// #set align(center + horizon)
/// Automatically \
/// sized to fit.
/// ]
/// ```
#let circle(radius: radius, width: width, height: height, fill: fill, stroke: stroke, inset: inset, outset: outset, body) = content

/// Converts a value to a stroke or constructs a stroke with the given parameters.
#let stroke(paint: paint, thickness: thickness, cap: cap, join: join, dash: dash, miter-limit: miter-limit) = stroke

/// Construct a new tiling.
#let tiling(size: size, spacing: spacing, offset: offset, angle: angle, relative: relative, body) = tiling
