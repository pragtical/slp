#' R standard package `grid`. Qualify exported names with `grid::`.
`grid` <- new.env()

  #' This function converts a unit object into absolute units. Absolute units are unaffected, but non-absolute units are converted into "null" units.
  absolute.size <- function(unit) NULL

  #' Add a grob to a gTree or a descendant of a gTree.
  addGrob <- function(gTree, child, gPath = NULL, strict = FALSE, grep = FALSE, global = FALSE, warn = TRUE) NULL

  #' These functions create and draw a curve from one location to another.
  arcCurvature <- function(theta) NULL

  #' Produces a description of what arrows to add to a line. The result can be passed to a function that draws a line, e.g., grid.lines.
  arrow <- function(angle = 30, length = unit(0.25, "inches"), ends = "last", type = "open") NULL

  #' Define either an alpha mask or a luminance mask, based on a grob.
  as.mask <- function(x, type=c("alpha", "luminance")) NULL

  #' These functions stroke (draw a line along the border) or fill (or both) a path, where the path is defined by a grob.
  as.path <- function(x, gp=gpar(), rule=c("winding", "evenodd")) NULL

  #' These functions create and draw Bezier Curves (a curve drawn relative to 4 control points).
  bezierGrob <- function(x = c(0, 0.5, 1, 0.5), y = c(0.5, 1, 0.5, 0), id = NULL, id.lengths = NULL, default.units = "npc", arrow = NULL, name = NULL, gp = gpar(), vp = NULL) NULL

  #' This function returns the ascent, descent, and width metric information for a character or expression vector.
  calcStringMetric <- function(text) NULL

  #' Creating grid graphical objects, short (“grob”s).
  childNames <- function(gTree) NULL

  #' Functions to create and draw a circle.
  circleGrob <- function(x=0.5, y=0.5, r=0.5, default.units="npc", name=NULL, gp=gpar(), vp=NULL) NULL

  #' These functions set the clipping region within the current viewport without altering the current coordinate system.
  clipGrob <- function(x = unit(0.5, "npc"), y = unit(0.5, "npc"), width = unit(1, "npc"), height = unit(1, "npc"), just = "centre", hjust = NULL, vjust = NULL, default.units = "npc", name = NULL, vp = NULL) NULL

  #' These functions take a unit object and convert it to an equivalent unit object in a different coordinate system.
  convertHeight <- function(x, unitTo, valueOnly = FALSE) NULL

  #' These functions take a unit object and convert it to an equivalent unit object in a different coordinate system.
  convertUnit <- function(x, unitTo, axisFrom = "x", typeFrom = "location", axisTo = axisFrom, typeTo = typeFrom, valueOnly = FALSE) NULL

  #' These functions take a unit object and convert it to an equivalent unit object in a different coordinate system.
  convertWidth <- function(x, unitTo, valueOnly = FALSE) NULL

  #' These functions take a unit object and convert it to an equivalent unit object in a different coordinate system.
  convertX <- function(x, unitTo, valueOnly = FALSE) NULL

  #' These functions take a unit object and convert it to an equivalent unit object in a different coordinate system.
  convertY <- function(x, unitTo, valueOnly = FALSE) NULL

  #' current.viewport() returns the viewport that Grid is going to draw into.
  current.parent <- function(n=1) NULL

  #' current.viewport() returns the viewport that Grid is going to draw into.
  current.transform <- function() NULL

  #' current.viewport() returns the viewport that Grid is going to draw into.
  current.viewport <- function() NULL

  #' current.viewport() returns the viewport that Grid is going to draw into.
  current.vpPath <- function() NULL

  #' current.viewport() returns the viewport that Grid is going to draw into.
  current.vpTree <- function(all=TRUE) NULL

  #' These functions create and draw a curve from one location to another.
  curveGrob <- function(x1, y1, x2, y2, default.units = "npc", curvature = 1, angle = 90, ncp = 1, shape = 0.5, square = TRUE, squareShape = 1, inflect = FALSE, arrow = NULL, open = TRUE, debug = FALSE, name = NULL, gp = gpar(), vp = NULL) NULL

  #' This is a convenience function for producing a viewport with x- and/or y-scales based on numeric values passed to the function.
  dataViewport <- function(xData = NULL, yData = NULL, xscale = NULL, yscale = NULL, extension = 0.05, ...) NULL

  #' These functions define and draw one or more groups, where a group is a grob that is drawn in isolation before being combined with the main image. The concept of groups allows for compositing operators, object reuse, and affine transformations (see the Details section).
  defineGrob <- function(src, op = "over", dst = NULL, coords = TRUE, name = NULL, gp=gpar(), vp=NULL) NULL

  #' Evaluates an expression that includes both calculations and generating a grob that depends on the calculations so that both the calculations and the grob generation will be rerun when the scene is redrawn (e.g., device resize or editing).
  delayGrob <- function(expr, list, name=NULL, gp=NULL, vp=NULL) NULL

  #' Determine the number of levels in a viewport stack or tree, in a viewport path, or in a grob path.
  depth <- function(x, ...) NULL

  #' These functions take a pair of unit objects and convert them to a pair of device locations (or dimensions) in inches (or native device coordinates).
  deviceLoc <- function(x, y, valueOnly = FALSE, device = FALSE) NULL

  #' Grid maintains a tree of viewports — nested drawing contexts.
  downViewport <- function(name, strict=FALSE, recording=TRUE) NULL

  #' These generic hook functions are called whenever a grid grob is drawn. They provide an opportunity for customising the drawing of a new class derived from grob (or gTree).
  drawDetails <- function(x, recording) NULL

  #' This generic hook function is called whenever a grid grob is edited via grid.edit or editGrob. This provides an opportunity for customising the editing of a new class derived from grob (or gTree).
  editDetails <- function(x, specs) NULL

  #' Changes the value of one of the slots of a grob and redraws the grob.
  editGrob <- function(grob, gPath = NULL, ..., strict = FALSE, grep = FALSE, global = FALSE, warn = TRUE) NULL

  #' This is a convenience function for producing a new viewport from a copy of an existing viewport (by default the current viewport), with specified modifications.
  editViewport <- function(vp=current.viewport(), ...) NULL

  #' Turn the Grid display list on or off.
  engine.display.list <- function(on=TRUE) NULL

  #' Explode a viewport path or grob path into its components.
  explode <- function(x) NULL

  #' These functions stroke (draw a line along the border) or fill (or both) a path, where the path is defined by a grob.
  fillGrob <- function(x, ...) NULL

  #' These functions stroke (draw a line along the border) or fill (or both) a path, where the path is defined by a grob.
  fillGrob <- function(x, rule=c("winding", "evenodd"), name=NULL, gp=gpar(), vp=NULL, ...) NULL

  #' These functions stroke (draw a line along the border) or fill (or both) a path, where the path is defined by a grob.
  fillGrob <- function(x, name=NULL, vp=NULL, ...) NULL

  #' These functions stroke (draw a line along the border) or fill (or both) a path, where the path is defined by a grob.
  fillStrokeGrob <- function(x, ...) NULL

  #' These functions stroke (draw a line along the border) or fill (or both) a path, where the path is defined by a grob.
  fillStrokeGrob <- function(x, rule=c("winding", "evenodd"), name=NULL, gp=gpar(), vp=NULL, ...) NULL

  #' These functions stroke (draw a line along the border) or fill (or both) a path, where the path is defined by a grob.
  fillStrokeGrob <- function(x, name=NULL, vp=NULL, ...) NULL

  #' Some grobs only generate their content to draw at drawing time; this function replaces such grobs with their at-drawing-time content.
  forceGrob <- function(x) NULL

  #' These functions, together with grid.pack, grid.place, packGrob, and placeGrob are part of a GUI-builder-like interface to constructing graphical images. The idea is that you create a frame with this function then use grid.pack or whatever to pack/place objects into the frame.
  frameGrob <- function(layout=NULL, name=NULL, gp=gpar(), vp=NULL) NULL

  #' Draw a curve representing a function.
  functionGrob <- function(f, n = 101, range = "x", units = "native", name = NULL, gp=gpar(), vp = NULL) NULL

  #' The functions gEdit and gEditList create objects representing an edit operation (essentially a list of arguments to editGrob).
  gEdit <- function(...) NULL

  #' gpar() should be used to create a set of graphical parameter settings. It returns an object of class "gpar". This is basically a list of name-value pairs.
  get.gpar <- function(names = NULL) NULL

  #' Retrieve a grob or a descendant of a grob.
  getGrob <- function(gTree, gPath, strict = FALSE, grep = FALSE, global = FALSE) NULL

  #' Returns a character vector containing the names of all top-level grobs on the display list.
  getNames <- function() NULL

  #' Creating grid graphical objects, short (“grob”s).
  gList <- function(...) NULL

  #' These functions create and draw a set of typeset glyphs.
  glyphGrob <- function(glyphInfo, x=.5, y=.5, default.units="npc", hjust="centre", vjust="centre", gp=gpar(), vp=NULL, name=NULL) NULL

  #' gpar() should be used to create a set of graphical parameter settings. It returns an object of class "gpar". This is basically a list of name-value pairs.
  gpar <- function(...) NULL

  #' This function can be used to generate a grob path for use in grid.edit and friends.
  gPath <- function(...) NULL

  #' Draw a curve representing a function.
  grid.abline <- function(intercept, slope, ...) NULL

  #' Add a grob to a gTree or a descendant of a gTree.
  grid.add <- function(gPath, child, strict = FALSE, grep = FALSE, global = FALSE, allDevices = FALSE, redraw = TRUE) NULL

  #' These functions create and draw Bezier Curves (a curve drawn relative to 4 control points).
  grid.bezier <- function(...) NULL

  #' Capture the current contents of a graphics device as a raster (bitmap) image.
  grid.cap <- function() NULL

  #' Functions to create and draw a circle.
  grid.circle <- function(x=0.5, y=0.5, r=0.5, default.units="npc", name=NULL, gp=gpar(), draw=TRUE, vp=NULL) NULL

  #' These functions set the clipping region within the current viewport without altering the current coordinate system.
  grid.clip <- function(...) NULL

  #' This function is redundant and will disappear in future versions.
  grid.copy <- function(grob) NULL

  #' These functions create and draw a curve from one location to another.
  grid.curve <- function(...) NULL

  #' These functions define and draw one or more groups, where a group is a grob that is drawn in isolation before being combined with the main image. The concept of groups allows for compositing operators, object reuse, and affine transformations (see the Details section).
  grid.define <- function(src, op = "over", dst = NULL, coords = TRUE, name = NULL, gp=gpar(), vp=NULL) NULL

  #' Evaluates an expression that includes both calculations and generating a grob that depends on the calculations so that both the calculations and the grob generation will be rerun when the scene is redrawn (e.g., device resize or editing).
  grid.delay <- function(expr, list, name=NULL, gp=NULL, vp=NULL) NULL

  #' Turn the Grid display list on or off.
  grid.display.list <- function(on=TRUE) NULL

  #' Call a function on each element of the current display list.
  grid.DLapply <- function(FUN, ...) NULL

  #' Produces graphical output from a graphical object.
  grid.draw <- function(x, recording=TRUE) NULL

  #' Changes the value of one of the slots of a grob and redraws the grob.
  grid.edit <- function(gPath, ..., strict = FALSE, grep = FALSE, global = FALSE, allDevices = FALSE, redraw = TRUE) NULL

  #' These functions stroke (draw a line along the border) or fill (or both) a path, where the path is defined by a grob.
  grid.fill <- function(...) NULL

  #' These functions stroke (draw a line along the border) or fill (or both) a path, where the path is defined by a grob.
  grid.fillStroke <- function(...) NULL

  #' Some grobs only generate their content to draw at drawing time; this function replaces such grobs with their at-drawing-time content.
  grid.force <- function(x, ...) NULL

  #' Some grobs only generate their content to draw at drawing time; this function replaces such grobs with their at-drawing-time content.
  grid.force <- function(x, redraw = FALSE, ...) NULL

  #' Some grobs only generate their content to draw at drawing time; this function replaces such grobs with their at-drawing-time content.
  grid.force <- function(x, strict = FALSE, grep = FALSE, global = FALSE, redraw = FALSE, ...) NULL

  #' Some grobs only generate their content to draw at drawing time; this function replaces such grobs with their at-drawing-time content.
  grid.force <- function(x, draw = FALSE, ...) NULL

  #' These functions, together with grid.pack, grid.place, packGrob, and placeGrob are part of a GUI-builder-like interface to constructing graphical images. The idea is that you create a frame with this function then use grid.pack or whatever to pack/place objects into the frame.
  grid.frame <- function(layout=NULL, name=NULL, gp=gpar(), vp=NULL, draw=TRUE) NULL

  #' Draw a curve representing a function.
  grid.function <- function(...) NULL

  #' Changes the value of one of the slots of a grob and redraws the grob.
  grid.gedit <- function(..., grep = TRUE, global = TRUE) NULL

  #' Retrieve a grob or a descendant of a grob.
  grid.get <- function(gPath, strict = FALSE, grep = FALSE, global = FALSE, allDevices = FALSE) NULL

  #' Retrieve a grob or a descendant of a grob.
  grid.gget <- function(..., grep = TRUE, global = TRUE) NULL

  #' These functions create and draw a set of typeset glyphs.
  grid.glyph <- function(...) NULL

  #' Creates a gTree object from the current grid display list or from a scene generated by user-specified code.
  grid.grab <- function(warn = 2, wrap = wrap.grobs, wrap.grobs = FALSE, ...) NULL

  #' Creates a gTree object from the current grid display list or from a scene generated by user-specified code.
  grid.grabExpr <- function(expr, warn = 2, wrap = wrap.grobs, wrap.grobs = FALSE, width = 7, height = 7, device = offscreen, ...) NULL

  #' Remove a grob from a gTree or a descendant of a gTree.
  grid.gremove <- function(..., grep = TRUE, global = TRUE) NULL

  #' Given a path, find all matching grobs and/or viewports on the display list or within a given grob.
  grid.grep <- function(path, x = NULL, grobs = TRUE, viewports = FALSE, strict = FALSE, grep = FALSE, global = FALSE, no.match = character(), vpPath = viewports) NULL

  #' This function draws a grill within a Grid viewport.
  grid.grill <- function(h = unit(seq(0.25, 0.75, 0.25), "npc"), v = unit(seq(0.25, 0.75, 0.25), "npc"), default.units = "npc", gp=gpar(col = "grey"), vp = NULL) NULL

  #' These functions define and draw one or more groups, where a group is a grob that is drawn in isolation before being combined with the main image. The concept of groups allows for compositing operators, object reuse, and affine transformations (see the Details section).
  grid.group <- function(src, op = "over", dst = NULL, coords = TRUE, name = NULL, gp=gpar(), vp=NULL) NULL

  #' This function returns a Grid layout, which describes a subdivision of a rectangular region.
  grid.layout <- function(nrow = 1, ncol = 1, widths = unit(rep_len(1, ncol), "null"), heights = unit(rep_len(1, nrow), "null"), default.units = "null", respect = FALSE, just="centre") NULL

  #' Grid has the notion of a current location. These functions sets that location.
  grid.line.to <- function(x = 1, y = 1, default.units = "npc", arrow = NULL, name = NULL, gp = gpar(), draw = TRUE, vp = NULL) NULL

  #' These functions create and draw a series of lines.
  grid.lines <- function(x = unit(c(0, 1), "npc"), y = unit(c(0, 1), "npc"), default.units = "npc", arrow = NULL, name = NULL, gp=gpar(), draw = TRUE, vp = NULL) NULL

  #' Allows the user to click the mouse once within the current graphics device and returns the location of the mouse click within the current viewport, in the specified coordinate system.
  grid.locator <- function(unit = "native") NULL

  #' Return a listing of the names of grobs or viewports.
  grid.ls <- function(x=NULL, grobs=TRUE, viewports=FALSE, fullNames=FALSE, recursive=TRUE, print=TRUE, flatten=TRUE, ...) NULL

  #' Grid has the notion of a current location. These functions sets that location.
  grid.move.to <- function(x = 0, y = 0, default.units = "npc", name = NULL, draw = TRUE, vp = NULL) NULL

  #' This function erases the current device or moves to a new page.
  grid.newpage <- function(recording = TRUE, clearGroups = TRUE) NULL

  #' These functions create a NULL graphical object, which has zero width, zero height, and draw nothing. It can be used as a place-holder or as an invisible reference point for other drawing.
  grid.null <- function(...) NULL

  #' these functions, together with grid.frame and frameGrob are part of a GUI-builder-like interface to constructing graphical images. The idea is that you create a frame with grid.frame or frameGrob then use these functions to pack objects into the frame.
  grid.pack <- function(gPath, grob, redraw = TRUE, side = NULL, row = NULL, row.before = NULL, row.after = NULL, col = NULL, col.before = NULL, col.after = NULL, width = NULL, height = NULL, force.width = FALSE, force.height = FALSE, border = NULL, dynamic = FALSE) NULL

  #' These functions create and draw one or more paths. The final point of a path will automatically be connected to the initial point.
  grid.path <- function(...) NULL

  #' These functions provide a simpler (and faster) alternative to the grid.pack() and packGrob functions. They can be used to place objects within the existing rows and columns of a frame layout. They do not provide the ability to add new rows and columns nor do they affect the heights and widths of the rows and columns.
  grid.place <- function(gPath, grob, row = 1, col = 1, redraw = TRUE) NULL

  #' This function is just a wrapper for a simple demonstration of how a basic plot and legend can be drawn from scratch using grid.
  grid.plot.and.legend <- function() NULL

  #' These functions create and draw data symbols.
  grid.points <- function(x = stats::runif(10), y = stats::runif(10), pch = 1, size = unit(1, "char"), default.units = "native", name = NULL, gp = gpar(), draw = TRUE, vp = NULL) NULL

  #' These functions create and draw a polygon. The final point will automatically be connected to the initial point.
  grid.polygon <- function(x=c(0, 0.5, 1, 0.5), y=c(0.5, 1, 0.5, 0), id=NULL, id.lengths=NULL, default.units="npc", name=NULL, gp=gpar(), draw=TRUE, vp=NULL) NULL

  #' These functions create and draw a series of lines.
  grid.polyline <- function(...) NULL

  #' Produces a pretty set of approximately n breakpoints within the range given.
  grid.pretty <- function(range, n = 5) NULL

  #' Render a raster object (bitmap image) at the given location, size, and orientation.
  grid.raster <- function(image, x = unit(0.5, "npc"), y = unit(0.5, "npc"), width = NULL, height = NULL, just = "centre", hjust = NULL, vjust = NULL, interpolate = TRUE, default.units = "npc", name = NULL, gp = gpar(), vp = NULL) NULL

  #' Evaluates an expression that includes both calculations and drawing that depends on the calculations so that both the calculations and the drawing will be rerun when the scene is redrawn (e.g., device resize or editing).
  grid.record <- function(expr, list, name=NULL, gp=NULL, vp=NULL) NULL

  #' These functions create and draw rectangles.
  grid.rect <- function(x = unit(0.5, "npc"), y = unit(0.5, "npc"), width = unit(1, "npc"), height = unit(1, "npc"), just = "centre", hjust = NULL, vjust = NULL, default.units = "npc", name = NULL, gp=gpar(), draw = TRUE, vp = NULL) NULL

  #' Replays the current grid display list.
  grid.refresh <- function() NULL

  #' Remove a grob from a gTree or a descendant of a gTree.
  grid.remove <- function(gPath, warn = TRUE, strict = FALSE, grep = FALSE, global = FALSE, allDevices = FALSE, redraw = TRUE) NULL

  #' Change the order in which the children of a gTree get drawn.
  grid.reorder <- function(gPath, order, back=TRUE, grep=FALSE, redraw=TRUE) NULL

  #' Some grobs only generate their content to draw at drawing time; this function replaces such grobs with their at-drawing-time content.
  grid.revert <- function(x, ...) NULL

  #' Some grobs only generate their content to draw at drawing time; this function replaces such grobs with their at-drawing-time content.
  grid.revert <- function(x, strict = FALSE, grep = FALSE, global = FALSE, redraw = FALSE, ...) NULL

  #' Some grobs only generate their content to draw at drawing time; this function replaces such grobs with their at-drawing-time content.
  grid.revert <- function(x, draw = FALSE, ...) NULL

  #' Draw a single rectangle with rounded corners.
  grid.roundrect <- function(...) NULL

  #' These functions create and draw line segments.
  grid.segments <- function(x0 = unit(0, "npc"), y0 = unit(0, "npc"), x1 = unit(1, "npc"), y1 = unit(1, "npc"), default.units = "npc", arrow = NULL, name = NULL, gp = gpar(), draw = TRUE, vp = NULL) NULL

  #' Replace a grob or a descendant of a grob.
  grid.set <- function(gPath, newGrob, strict = FALSE, grep = FALSE, redraw = TRUE) NULL

  #' This function uses Grid graphics to draw a diagram of a Grid layout.
  grid.show.layout <- function(l, newpage=TRUE, vp.ex = 0.8, bg = "light grey", cell.border = "blue", cell.fill = "light blue", cell.label = TRUE, label.col = "blue", unit.col = "red", vp = NULL, ...) NULL

  #' This function uses Grid graphics to draw a diagram of a Grid viewport.
  grid.show.viewport <- function(v, parent.layout = NULL, newpage = TRUE, vp.ex = 0.8, border.fill="light grey", vp.col="blue", vp.fill="light blue", scale.col="red", vp = NULL) NULL

  #' These functions stroke (draw a line along the border) or fill (or both) a path, where the path is defined by a grob.
  grid.stroke <- function(...) NULL

  #' These functions create and draw text and plotmath expressions.
  grid.text <- function(label, x = unit(0.5, "npc"), y = unit(0.5, "npc"), just = "centre", hjust = NULL, vjust = NULL, rot = 0, check.overlap = FALSE, default.units = "npc", name = NULL, gp = gpar(), draw = TRUE, vp = NULL) NULL

  #' These functions define and draw one or more groups, where a group is a grob that is drawn in isolation before being combined with the main image. The concept of groups allows for compositing operators, object reuse, and affine transformations (see the Details section).
  grid.use <- function(group, transform=viewportTransform, name=NULL, gp=gpar(), vp=NULL) NULL

  #' These functions create and draw an x-axis.
  grid.xaxis <- function(at = NULL, label = TRUE, main = TRUE, edits = NULL, name = NULL, gp = gpar(), draw = TRUE, vp = NULL) NULL

  #' These functions create and draw an xspline, a curve drawn relative to control points.
  grid.xspline <- function(...) NULL

  #' These functions create and draw a y-axis.
  grid.yaxis <- function(at = NULL, label = TRUE, main = TRUE, edits = NULL, name = NULL, gp = gpar(), draw = TRUE, vp = NULL) NULL

  #' These functions support the development of grobPoints methods for custom grobs.
  gridCoords <- function(x, y) NULL

  #' These functions calculate points along the perimeter (or length) of a grob.
  grobCoords <- function(x, closed, ...) NULL

  #' This function generates a unique (within-session) name for a grob, based on the grob's class.
  grobName <- function(grob = NULL, prefix = "GRID") NULL

  #' Return a listing of the names of grobs or viewports.
  grobPathListing <- function(x, ...) NULL

  #' Creating grid graphical objects, short (“grob”s).
  grobTree <- function(..., name = NULL, gp = NULL, vp = NULL, childrenvp = NULL, cl = NULL) NULL

  #' These functions create a unit object describing the width or height of a grob. They are generic.
  grobWidth <- function(x) NULL

  #' These functions create a unit object describing a location somewhere on the boundary of a grob. They are generic.
  grobX <- function(x, theta) NULL

  #' These functions define and draw one or more groups, where a group is a grob that is drawn in isolation before being combined with the main image. The concept of groups allows for compositing operators, object reuse, and affine transformations (see the Details section).
  groupGrob <- function(src, op = "over", dst = NULL, coords = TRUE, name = NULL, gp=gpar(), vp=NULL) NULL

  #' Creating grid graphical objects, short (“grob”s).
  gTree <- function(..., name = NULL, gp = NULL, vp = NULL, children = NULL, childrenvp = NULL, cl = NULL) NULL

  #' Creating grid graphical objects, short (“grob”s).
  is.grob <- function(x) NULL

  #' This function creates a unit object — a vector of unit values. A unit value is typically just a single numeric value with an associated unit.
  is.unit <- function(x) NULL

  #' Constructing a legend grob (in progress)
  legendGrob <- function(labels, nrow, ncol, byrow = FALSE, do.lines = has.lty || has.lwd, lines.first = TRUE, hgap = unit(1, "lines"), vgap = unit(1, "lines"), default.units = "lines", pch, gp = gpar(), vp = NULL) NULL

  #' Functions to define gradient fills and pattern fills.
  linearGradient <- function(colours = c("black", "white"), stops = seq(0, 1, length.out = length(colours)), x1 = unit(0, "npc"), y1 = unit(0, "npc"), x2 = unit(1, "npc"), y2 = unit(1, "npc"), default.units = "npc", extend = c("pad", "repeat", "reflect", "none"), group = TRUE) NULL

  #' These functions create and draw a series of lines.
  linesGrob <- function(x = unit(c(0, 1), "npc"), y = unit(c(0, 1), "npc"), default.units = "npc", arrow = NULL, name = NULL, gp=gpar(), vp = NULL) NULL

  #' Grid has the notion of a current location. These functions sets that location.
  lineToGrob <- function(x = 1, y = 1, default.units = "npc", arrow = NULL, name = NULL, gp = gpar(), vp = NULL) NULL

  #' These generic hook functions are called whenever a grid grob is drawn. They provide an opportunity for customising the drawing context and drawing content of a new class derived from grob (or gTree).
  makeContent <- function(x) NULL

  #' Grid has the notion of a current location. These functions sets that location.
  moveToGrob <- function(x = 0, y = 0, default.units = "npc", name = NULL, vp = NULL) NULL

  #' Return a listing of the names of grobs or viewports.
  nestedListing <- function(x, gindent=" ", vpindent=gindent) NULL

  #' These functions create a NULL graphical object, which has zero width, zero height, and draw nothing. It can be used as a place-holder or as an invisible reference point for other drawing.
  nullGrob <- function(x = unit(0.5, "npc"), y = unit(0.5, "npc"), default.units = "npc", name = NULL, vp = NULL) NULL

  #' these functions, together with grid.frame and frameGrob are part of a GUI-builder-like interface to constructing graphical images. The idea is that you create a frame with grid.frame or frameGrob then use these functions to pack objects into the frame.
  packGrob <- function(frame, grob, side = NULL, row = NULL, row.before = NULL, row.after = NULL, col = NULL, col.before = NULL, col.after = NULL, width = NULL, height = NULL, force.width = FALSE, force.height = FALSE, border = NULL, dynamic = FALSE) NULL

  #' These functions create and draw one or more paths. The final point of a path will automatically be connected to the initial point.
  pathGrob <- function(x, y, id=NULL, id.lengths=NULL, pathId=NULL, pathId.lengths=NULL, rule="winding", default.units="npc", name=NULL, gp=gpar(), vp=NULL) NULL

  #' Return a listing of the names of grobs or viewports.
  pathListing <- function(x, gvpSep=" | ", gAlign=TRUE) NULL

  #' Functions to define gradient fills and pattern fills.
  pattern <- function(grob, x = 0.5, y = 0.5, width = 1, height = 1, default.units = "npc", just="centre", hjust=NULL, vjust=NULL, extend = c("pad", "repeat", "reflect", "none"), gp = gpar(fill="transparent"), group = TRUE) NULL

  #' These functions provide a simpler (and faster) alternative to the grid.pack() and packGrob functions. They can be used to place objects within the existing rows and columns of a frame layout. They do not provide the ability to add new rows and columns nor do they affect the heights and widths of the rows and columns.
  placeGrob <- function(frame, grob, row = NULL, col = NULL) NULL

  #' This is a convenience function for producing a viewport with the common S-style plot layout – i.e., a central plot region surrounded by margins given in terms of a number of lines of text.
  plotViewport <- function(margins=c(5.1, 4.1, 4.1, 2.1), ...) NULL

  #' These functions create and draw data symbols.
  pointsGrob <- function(x = stats::runif(10), y = stats::runif(10), pch = 1, size = unit(1, "char"), default.units = "native", name = NULL, gp = gpar(), vp = NULL) NULL

  #' These functions create and draw a polygon. The final point will automatically be connected to the initial point.
  polygonGrob <- function(x=c(0, 0.5, 1, 0.5), y=c(0.5, 1, 0.5, 0), id=NULL, id.lengths=NULL, default.units="npc", name=NULL, gp=gpar(), vp=NULL) NULL

  #' These functions create and draw a series of lines.
  polylineGrob <- function(x = unit(c(0, 1), "npc"), y = unit(c(0, 1), "npc"), id=NULL, id.lengths=NULL, default.units = "npc", arrow = NULL, name = NULL, gp=gpar(), vp = NULL) NULL

  #' Grid maintains a tree of viewports — nested drawing contexts.
  popViewport <- function(n = 1, recording=TRUE) NULL

  #' Grid maintains a tree of viewports — nested drawing contexts.
  pushViewport <- function(..., recording=TRUE) NULL

  #' Functions to define gradient fills and pattern fills.
  radialGradient <- function(colours = c("black", "white"), stops = seq(0, 1, length.out = length(colours)), cx1 = unit(.5, "npc"), cy1 = unit(.5, "npc"), r1 = unit(0, "npc"), cx2 = unit(.5, "npc"), cy2 = unit(.5, "npc"), r2 = unit(.5, "npc"), default.units = "npc", extend = c("pad", "repeat", "reflect", "none"), group = TRUE) NULL

  #' Render a raster object (bitmap image) at the given location, size, and orientation.
  rasterGrob <- function(image, x = unit(0.5, "npc"), y = unit(0.5, "npc"), width = NULL, height = NULL, just = "centre", hjust = NULL, vjust = NULL, interpolate = TRUE, default.units = "npc", name = NULL, gp = gpar(), vp = NULL) NULL

  #' Evaluates an expression that includes both calculations and drawing that depends on the calculations so that both the calculations and the drawing will be rerun when the scene is redrawn (e.g., device resize or editing).
  recordGrob <- function(expr, list, name=NULL, gp=NULL, vp=NULL) NULL

  #' These functions create and draw rectangles.
  rectGrob <- function(x = unit(0.5, "npc"), y = unit(0.5, "npc"), width = unit(1, "npc"), height = unit(1, "npc"), just = "centre", hjust = NULL, vjust = NULL, default.units = "npc", name = NULL, gp=gpar(), vp = NULL) NULL

  #' Remove a grob from a gTree or a descendant of a gTree.
  removeGrob <- function(gTree, gPath, strict = FALSE, grep = FALSE, global = FALSE, warn = TRUE) NULL

  #' Change the order in which the children of a gTree get drawn.
  reorderGrob <- function(x, order, back=TRUE) NULL

  #' Utility functions for determining whether a justification specification is valid and for resolving a single justification value from a combination of character and numeric values.
  resolveHJust <- function(just, hjust) NULL

  #' Determine the width and height of a raster grob when one or both are not given explicitly.
  resolveRasterSize <- function(x) NULL

  #' Utility functions for determining whether a justification specification is valid and for resolving a single justification value from a combination of character and numeric values.
  resolveVJust <- function(just, vjust) NULL

  #' Draw a single rectangle with rounded corners.
  roundrectGrob <- function(x=0.5, y=0.5, width=1, height=1, default.units="npc", r=unit(0.1, "snpc"), just="centre", name=NULL, gp=NULL, vp=NULL) NULL

  #' Grid maintains a tree of viewports — nested drawing contexts.
  seekViewport <- function(name, recording=TRUE) NULL

  #' These functions create and draw line segments.
  segmentsGrob <- function(x0 = unit(0, "npc"), y0 = unit(0, "npc"), x1 = unit(1, "npc"), y1 = unit(1, "npc"), default.units = "npc", arrow = NULL, name = NULL, gp = gpar(), vp = NULL) NULL

  #' Add a grob to a gTree or a descendant of a gTree.
  setChildren <- function(x, children) NULL

  #' Replace a grob or a descendant of a grob.
  setGrob <- function(gTree, gPath, newGrob, strict = FALSE, grep = FALSE) NULL

  #' Produces a graphical display of (by default) the current grid scene, with labels showing the names of each grob in the scene. It is also possible to label only specific grobs in the scene.
  showGrob <- function(x = NULL, gPath = NULL, strict = FALSE, grep = FALSE, recurse = TRUE, depth = NULL, labelfun = grobLabel, ...) NULL

  #' Produces a graphical display of (by default) the current grid viewport tree. It is also possible to display only specific viewports. Each viewport is drawn as a rectangle and the leaf viewports are labelled with the viewport name.
  showViewport <- function(vp = NULL, recurse = TRUE, depth = NULL, newpage = FALSE, leaves = FALSE, col = rgb(0, 0, 1, 0.2), fill = rgb(0, 0, 1, 0.1), label = TRUE, nrow = 3, ncol = nrow) NULL

  #' These functions create a unit object describing the width or height of a string.
  stringWidth <- function(string) NULL

  #' These functions stroke (draw a line along the border) or fill (or both) a path, where the path is defined by a grob.
  strokeGrob <- function(x, ...) NULL

  #' These functions stroke (draw a line along the border) or fill (or both) a path, where the path is defined by a grob.
  strokeGrob <- function(x, name=NULL, gp=gpar(), vp=NULL, ...) NULL

  #' These functions stroke (draw a line along the border) or fill (or both) a path, where the path is defined by a grob.
  strokeGrob <- function(x, name=NULL, vp=NULL, ...) NULL

  #' These functions create and draw text and plotmath expressions.
  textGrob <- function(label, x = unit(0.5, "npc"), y = unit(0.5, "npc"), just = "centre", hjust = NULL, vjust = NULL, rot = 0, check.overlap = FALSE, default.units = "npc", name = NULL, gp = gpar(), vp = NULL) NULL

  #' This function creates a unit object — a vector of unit values. A unit value is typically just a single numeric value with an associated unit.
  unit <- function(x, units, data=NULL) NULL

  #' This function produces a new unit object by combining the unit objects specified as arguments.
  unit.c <- function(..., check = TRUE) NULL

  #' The length of a unit object is defined as the number of unit values in the unit object.
  unit.length <- function(unit) NULL

  #' Returns a unit object whose i-th value is the minimum (or maximum) of the i-th values of the arguments.
  unit.pmax <- function(...) NULL

  #' Returns a unit object whose i-th value is the minimum (or maximum) of the i-th values of the arguments.
  unit.pmin <- function(...) NULL

  #' Returns a unit object whose i-th value is the minimum (or maximum) of the i-th values of the arguments.
  unit.psum <- function(...) NULL

  #' Replicates the units according to the values given in times and length.out.
  unit.rep <- function(x, ...) NULL

  #' This function returns the units of a unit object.
  unitType <- function(x, recurse = FALSE) NULL

  #' Grid maintains a tree of viewports — nested drawing contexts.
  upViewport <- function(n = 1, recording=TRUE) NULL

  #' These functions define and draw one or more groups, where a group is a grob that is drawn in isolation before being combined with the main image. The concept of groups allows for compositing operators, object reuse, and affine transformations (see the Details section).
  useGrob <- function(group, transform=viewportTransform, name=NULL, gp=gpar(), vp=NULL) NULL

  #' Utility functions for determining whether a justification specification is valid and for resolving a single justification value from a combination of character and numeric values.
  valid.just <- function(just) NULL

  #' This generic hook function is called whenever a grid grob is created or edited via grob, gTree, grid.edit or editGrob. This provides an opportunity for customising the validation of a new class derived from grob (or gTree).
  validDetails <- function(x) NULL

  #' These functions create viewports, which describe rectangular regions on a graphics device and define a number of coordinate systems within those regions.
  viewport <- function(x = unit(0.5, "npc"), y = unit(0.5, "npc"), width = unit(1, "npc"), height = unit(1, "npc"), default.units = "npc", just = "centre", gp = gpar(), clip = "inherit", mask = "inherit", xscale = c(0, 1), yscale = c(0, 1), angle = 0, layout = NULL, layout.pos.row = NULL, layout.pos.col = NULL, name = NULL) NULL

  #' These functions define the transformation that will be applied when a grid.define()d group is grid.use()d.
  viewportTransform <- function(group, shear=groupShear(), flip=groupFlip(), device=TRUE) NULL

  #' These functions create viewports, which describe rectangular regions on a graphics device and define a number of coordinate systems within those regions.
  vpList <- function(...) NULL

  #' This function can be used to generate a viewport path for use in downViewport or seekViewport.
  vpPath <- function(...) NULL

  #' These functions create viewports, which describe rectangular regions on a graphics device and define a number of coordinate systems within those regions.
  vpStack <- function(...) NULL

  #' These functions create viewports, which describe rectangular regions on a graphics device and define a number of coordinate systems within those regions.
  vpTree <- function(parent, children) NULL

  #' These generic functions are used to determine the size of grid grobs.
  widthDetails <- function(x) NULL

  #' These functions create and draw an x-axis.
  xaxisGrob <- function(at = NULL, label = TRUE, main = TRUE, edits = NULL, name = NULL, gp = gpar(), vp = NULL) NULL

  #' These generic functions are used to determine a location on the boundary of a grid grob.
  xDetails <- function(x, theta) NULL

  #' These functions create and draw an xspline, a curve drawn relative to control points.
  xsplineGrob <- function(x = c(0, 0.5, 1, 0.5), y = c(0.5, 1, 0.5, 0), id = NULL, id.lengths = NULL, default.units = "npc", shape = 0, open = TRUE, arrow = NULL, repEnds = TRUE, name = NULL, gp = gpar(), vp = NULL) NULL

  #' Rather than drawing an xspline (or Bezier curve), this function returns the points that would be used to draw the series of line segments for the xspline. This may be useful to post-process the xspline curve, for example, to clip the curve.
  xsplinePoints <- function(x) NULL

  #' These functions create and draw a y-axis.
  yaxisGrob <- function(at = NULL, label = TRUE, main = TRUE, edits = NULL, name = NULL, gp = gpar(), vp = NULL) NULL
