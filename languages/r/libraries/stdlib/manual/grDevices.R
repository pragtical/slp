#' R standard package `grDevices`. Qualify exported names with `grDevices::`.
`grDevices` <- new.env()

  #' Adjust or modify a vector of colors by “turning knobs” on one or more coordinates in (r,g,b,\alpha) space, typically by up or down scaling them.
  adjustcolor <- function(col, alpha.f = 1, red.f = 1, green.f = 1, blue.f = 1, offset = c(0, 0, 0, 0), transform = diag(c(red.f, green.f, blue.f, alpha.f))) NULL

  #' Coerce an R object into a form suitable for graphics annotation.
  as.graphicsAnnot <- function(x) NULL

  #' Functions to create a raster object (representing a bitmap image) and coerce other objects to a raster object.
  as.raster <- function(x, ...) NULL

  #' Functions to create a raster object (representing a bitmap image) and coerce other objects to a raster object.
  as.raster <- function(x, max = 1, ...) NULL

  #' Functions to create a raster object (representing a bitmap image) and coerce other objects to a raster object.
  as.raster <- function(x, max = 255L, ...) NULL

  #' Compute pretty axis scales and tick mark locations, the same way as traditional R graphics do it. This is interesting particularly for log scale axes.
  axisTicks <- function(usr, log, axp = NULL, nint = 5) NULL

  #' bitmap generates a graphics file. dev2bitmap copies the current graphics device to a file in a graphics format.
  bitmap <- function(file, type = "png16m", height = 7, width = 7, res = 72, units = "in", pointsize, taa = NA, gaa = NA, ...) NULL

  #' Graphics devices for BMP, JPEG, PNG and TIFF format bitmap files.
  bmp <- function(filename = "Rplot%03d.bmp", width = 480, height = 480, units = "px", pointsize = 12, bg = "white", res = NA, ..., type = c("cairo", "Xlib", "quartz"), antialias) NULL

  #' This function is typically called by another function to gather the statistics necessary for producing box plots, but may be invoked separately.
  boxplot.stats <- function(x, coef = 1.5, do.conf = TRUE, do.out = TRUE) NULL

  #' bringToTop brings the specified screen device's window to the front of the window stack (and gives it focus). With first argument -1 it brings the console to the top.
  bringToTop <- function(which = dev.cur(), stay = FALSE) NULL

  #' Graphics devices for SVG, PDF and PostScript graphics files using the cairo graphics API.
  cairo_pdf <- function(filename = if(onefile) "Rplots.pdf" else "Rplot%03d.pdf", width = 7, height = 7, pointsize = 12, onefile = TRUE, family = "sans", bg = "white", antialias = c("default", "none", "gray", "subpixel"), fallback_resolution = 300, symbolfamily) NULL

  #' Graphics devices for SVG, PDF and PostScript graphics files using the cairo graphics API.
  cairo_ps <- function(filename = if(onefile) "Rplots.ps" else "Rplot%03d.ps", width = 7, height = 7, pointsize = 12, onefile = TRUE, family = "sans", bg = "white", antialias = c("default", "none", "gray", "subpixel"), fallback_resolution = 300, symbolfamily) NULL

  #' Specify a symbol font for a Cairo-based graphics device. This function provides the opportunity to specify whether the font supports Private Use Area code points.
  cairoSymbolFont <- function(family, usePUA = TRUE) NULL

  #' Utility function for setting options with some consistency checks. The attributes of the new settings in new are checked for consistency with the model (often default) list in name.opt.
  check.options <- function(new, name.opt, reset = FALSE, assign.opt = FALSE, envir = .GlobalEnv, check.attributes = c("mode", "length"), override.check = FALSE) NULL

  #' Computes the subset of points which lie on the convex hull of the set of points specified.
  chull <- function(x, y = NULL) NULL

  #' Translates from inches to cm (centimeters).
  cm <- function(x) NULL

  #' Create a vector of n contiguous colors.
  cm.colors <- function(n, alpha, rev = FALSE) NULL

  #' R color to RGB (red/green/blue) conversion.
  col2rgb <- function(col, alpha = FALSE) NULL

  #' These functions specify colour spaces for use in convertColor.
  colorConverter <- function(toXYZ, fromXYZ, name, white = NULL, vectorized = FALSE) NULL

  #' These functions return functions that interpolate a set of given colors to create new color palettes (like topo.colors) and color ramps, functions that map the interval [0, 1] to colors (like grey).
  colorRamp <- function(colors, bias = 1, space = c("rgb", "Lab"), interpolate = c("linear", "spline"), alpha = FALSE) NULL

  #' Returns the built-in color names which R knows about.
  colours <- function(distinct = FALSE) NULL

  #' Calculate contour lines for a given set of data.
  contourLines <- function(x = seq(0, 1, length.out = nrow(z)), y = seq(0, 1, length.out = ncol(z)), z, nlevels = 10, levels = pretty(range(z, na.rm = TRUE), nlevels)) NULL

  #' Convert colours between their representations in standard colour spaces.
  convertColor <- function(color, from, to, from.ref.white, to.ref.white, scale.in = 1, scale.out = 1, clip = TRUE) NULL

  #' densCols produces a vector containing colors which encode the local densities at each point in a scatterplot.
  densCols <- function(x, y = NULL, nbin = 128, bandwidth, colramp = colorRampPalette(blues9[-(1:3)])) NULL

  #' Query the capabilities of the current graphics device.
  dev.capabilities <- function(what = NULL) NULL

  #' dev.capture captures the current contents of a graphics device as a raster (bitmap) image.
  dev.capture <- function(native = FALSE) NULL

  #' dev.copy copies the graphics contents of the current device to the device specified by which or to a new device which has been created by the function specified by device (it is an error to specify both which and device). (If recording is off on the current device, there are no contents to copy: this will result in no plot or an empty plot.) The device copied to becomes the current device.
  dev.control <- function(displaylist = c("inhibit", "enable")) NULL

  #' dev.copy copies the graphics contents of the current device to the device specified by which or to a new device which has been created by the function specified by device (it is an error to specify both which and device). (If recording is off on the current device, there are no contents to copy: this will result in no plot or an empty plot.) The device copied to becomes the current device.
  dev.copy <- function(device, ..., which = dev.next()) NULL

  #' dev.copy copies the graphics contents of the current device to the device specified by which or to a new device which has been created by the function specified by device (it is an error to specify both which and device). (If recording is off on the current device, there are no contents to copy: this will result in no plot or an empty plot.) The device copied to becomes the current device.
  dev.copy2eps <- function(...) NULL

  #' dev.copy copies the graphics contents of the current device to the device specified by which or to a new device which has been created by the function specified by device (it is an error to specify both which and device). (If recording is off on the current device, there are no contents to copy: this will result in no plot or an empty plot.) The device copied to becomes the current device.
  dev.copy2pdf <- function(..., out.type = "pdf") NULL

  #' These functions provide control over multiple graphics devices.
  dev.cur <- function() NULL

  #' This gives a way to hold/flush output on certain on-screen devices, and is ignored by other devices.
  dev.flush <- function(level = 1L) NULL

  #' This gives a way to hold/flush output on certain on-screen devices, and is ignored by other devices.
  dev.hold <- function(level = 1L) NULL

  #' Test if the current graphics device (or that which would be opened) is interactive.
  dev.interactive <- function(orNone = FALSE) NULL

  #' These functions provide control over multiple graphics devices.
  dev.list <- function() NULL

  #' These functions provide control over multiple graphics devices.
  dev.new <- function(..., noRStudioGD = FALSE) NULL

  #' These functions provide control over multiple graphics devices.
  dev.next <- function(which = dev.cur()) NULL

  #' These functions provide control over multiple graphics devices.
  dev.off <- function(which = dev.cur()) NULL

  #' These functions provide control over multiple graphics devices.
  dev.prev <- function(which = dev.cur()) NULL

  #' dev.copy copies the graphics contents of the current device to the device specified by which or to a new device which has been created by the function specified by device (it is an error to specify both which and device). (If recording is off on the current device, there are no contents to copy: this will result in no plot or an empty plot.) The device copied to becomes the current device.
  dev.print <- function(device = postscript, ...) NULL

  #' These functions provide control over multiple graphics devices.
  dev.set <- function(which = dev.next()) NULL

  #' Find the dimensions of the device surface of the current device.
  dev.size <- function(units = c("in", "cm", "px")) NULL

  #' bitmap generates a graphics file. dev2bitmap copies the current graphics device to a file in a graphics format.
  dev2bitmap <- function(file, type = "png16m", height = 7, width = 7, res = 72, units = "in", pointsize, ..., method = c("postscript", "pdf"), taa = NA, gaa = NA) NULL

  #' This function can be used to control (for the current device) whether the user is prompted before starting a new page of output.
  devAskNewPage <- function(ask = NULL) NULL

  #' Test if the current graphics device (or that which would be opened) is interactive.
  deviceIsInteractive <- function(name = NULL) NULL

  #' Runs Ghostscript to process a PDF or PostScript file and embed all fonts in the file.
  embedFonts <- function(file, format, outfile = file, fontpaths = character(), options = character()) NULL

  #' Extends a numerical range by a small percentage, i.e., fraction, on both sides.
  extendrange <- function(x, r = range(x, na.rm = TRUE), f = 0.05) NULL

  #' This function waits for input from a graphics window in the form of a mouse or keyboard event.
  getGraphicsEvent <- function(prompt = "Waiting for input", onMouseDown = NULL, onMouseMove = NULL, onMouseUp = NULL, onKeybd = NULL, onIdle = NULL, consolePrompt = prompt) NULL

  #' Create an object that contains information about typeset glyphs. This includes glyph identifiers, glyph locations, font and colour information, and metric information.
  glyphInfo <- function(id, x, y, font, size, fontList, width, height, hAnchor, vAnchor, col=NA) NULL

  #' These functions provide control over multiple graphics devices.
  graphics.off <- function() NULL

  #' Create a vector of colors from a vector of gray levels.
  gray <- function(level, alpha) NULL

  #' Create a vector of n gamma-corrected gray colors.
  gray.colors <- function(n, start = 0.3, end = 0.9, gamma = 2.2, alpha, rev = FALSE) NULL

  #' Create a vector of colors from a vector of gray levels.
  grey <- function(level, alpha) NULL

  #' Create a vector of n gamma-corrected gray colors.
  grey.colors <- function(n, start = 0.3, end = 0.9, gamma = 2.2, alpha, rev = FALSE) NULL

  #' Report versions of third-party graphics software available on the current platform for R's graphics.
  grSoftVersion <- function() NULL

  #' Create a vector of colors from vectors specifying hue, chroma and luminance.
  hcl <- function(h = 0, c = 35, l = 85, alpha, fixup = TRUE) NULL

  #' Create a vector of n contiguous colors.
  hcl.colors <- function(n, palette = "viridis", alpha = NULL, rev = FALSE, fixup = TRUE) NULL

  #' Create a vector of n contiguous colors.
  hcl.pals <- function(type = NULL) NULL

  #' Create a vector of n contiguous colors.
  heat.colors <- function(n, alpha, rev = FALSE) NULL

  #' Create a vector of colors from vectors specifying hue, saturation and value.
  hsv <- function(h = 1, s = 1, v = 1, alpha) NULL

  #' Functions to create a raster object (representing a bitmap image) and coerce other objects to a raster object.
  is.raster <- function(x) NULL

  #' Graphics devices for BMP, JPEG, PNG and TIFF format bitmap files.
  jpeg <- function(filename = "Rplot%03d.jpeg", width = 480, height = 480, units = "px", pointsize = 12, quality = 75, bg = "white", res = NA, ..., type = c("cairo", "Xlib", "quartz"), antialias) NULL

  #' These functions specify colour spaces for use in convertColor.
  make.rgb <- function(red, green, blue, name = NULL, white = "D65", gamma = 2.2) NULL

  #' msgWindow sends a message to manipulate the specified screen device's window. With argument which = -1 it applies to the GUI console (which only accepts the first three actions).
  msgWindow <- function(type = c("minimize", "restore", "maximize", "hide", "recordOn", "recordOff"), which = dev.cur()) NULL

  #' Easy setup for plotting multiple figures (in a rectangular layout) on one page. This computes a sensible default for par(mfrow).
  n2mfrow <- function(nr.plots, asp = 1) NULL

  #' Compute the number of classes for a histogram, notably hist().
  nclass.FD <- function(x, digits = 5) NULL

  #' Compute the number of classes for a histogram, notably hist().
  nclass.scott <- function(x) NULL

  #' Compute the number of classes for a histogram, notably hist().
  nclass.Sturges <- function(x) NULL

  #' View or manipulate the color palette which is used when col= has a numeric index and supporting functions.
  palette <- function(value) NULL

  #' View or manipulate the color palette which is used when col= has a numeric index and supporting functions.
  palette.colors <- function(n = NULL, palette = "Okabe-Ito", alpha, recycle = FALSE, names = FALSE) NULL

  #' View or manipulate the color palette which is used when col= has a numeric index and supporting functions.
  palette.pals <- function() NULL

  #' pdf starts the graphics device driver for producing PDF graphics.
  pdf <- function(file = if(onefile) "Rplots.pdf" else "Rplot%03d.pdf", width, height, onefile, family, title, fonts, version, paper, encoding, bg, fg, pointsize, pagecentre, colormodel, useDingbats, useKerning, fillOddEven, compress) NULL

  #' The auxiliary function pdf.options can be used to set or view (if called without arguments) the default values for some of the arguments to pdf.
  pdf.options <- function(..., reset = FALSE) NULL

  #' This function produces simple graphics suitable for inclusion in TeX and LaTeX documents. It dates from the very early days of R and is for historical interest only. It was deprecated in R 4.4.0. Consider the tikzDevice instead.
  pictex <- function(file = "Rplots.tex", width = 5, height = 4, debug = FALSE, bg = "white", fg = "black") NULL

  #' Graphics devices for BMP, JPEG, PNG and TIFF format bitmap files.
  png <- function(filename = "Rplot%03d.png", width = 480, height = 480, units = "px", pointsize = 12, bg = "white", res = NA, ..., type = c("cairo", "cairo-png", "Xlib", "quartz"), antialias) NULL

  #' postscript starts the graphics device driver for producing PostScript graphics.
  postscript <- function(file = if(onefile) "Rplots.ps" else "Rplot%03d.ps", onefile, family, title, fonts, encoding, bg, fg, width, height, horizontal, pointsize, paper, pagecentre, print.it, command, colormodel, useKerning, fillOddEven) NULL

  #' These functions handle the translation of a R graphics font family name to a PostScript or PDF font description, used by the postscript or pdf graphics devices.
  postscriptFonts <- function(...) NULL

  #' The auxiliary function ps.options can be used to set or view (if called without arguments) the default values for some of the arguments to postscript.
  ps.options <- function(..., reset = FALSE, override.check = FALSE) NULL

  #' quartz starts a graphics device driver for the macOS system. It supports plotting both to the screen (the default) and to various graphics file formats.
  quartz <- function(title, width, height, pointsize, family, antialias, type, file = NULL, bg, canvas, dpi) NULL

  #' quartz starts a graphics device driver for the macOS system. It supports plotting both to the screen (the default) and to various graphics file formats.
  quartz.options <- function(..., reset = FALSE) NULL

  #' quartz starts a graphics device driver for the macOS system. It supports plotting both to the screen (the default) and to various graphics file formats.
  quartz.save <- function(file, type = "png", device = dev.cur(), dpi = 100, ...) NULL

  #' These functions handle the translation of a device-independent R graphics font family name to a quartz font description.
  quartzFonts <- function(...) NULL

  #' Create a vector of n contiguous colors.
  rainbow <- function(n, s = 1, v = 1, start = 0, end = max(1, n - 1)/n, alpha, rev = FALSE) NULL

  #' Records arbitrary code on the graphics engine display list. Useful for encapsulating calculations with graphical output that depends on the calculations. Intended only for expert use.
  recordGraphics <- function(expr, list, env) NULL

  #' Functions to save the current plot in an R variable, and to replay it.
  recordPlot <- function(load=NULL, attach=NULL) NULL

  #' Functions to save the current plot in an R variable, and to replay it.
  replayPlot <- function(x, reloadPkgs=FALSE) NULL

  #' This function creates colors corresponding to the given intensities (between 0 and max) of the red, green and blue primaries. The colour specification refers to the standard sRGB colorspace (IEC standard 61966).
  rgb <- function(red, green, blue, alpha, names = NULL, maxColorValue = 1) NULL

  #' rgb2hsv transforms colors from RGB space (red/green/blue) into HSV space (hue/saturation/value).
  rgb2hsv <- function(r, g = NULL, b = NULL, maxColorValue = 255) NULL

  #' Save the current page of a cairo X11() device to a file.
  savePlot <- function(filename = paste0("Rplot.", type), type = c("png", "jpeg", "tiff", "bmp"), device = dev.cur()) NULL

  #' The auxiliary function ps.options can be used to set or view (if called without arguments) the default values for some of the arguments to postscript.
  setEPS <- function(...) NULL

  #' The auxiliary function ps.options can be used to set or view (if called without arguments) the default values for some of the arguments to postscript.
  setPS <- function(...) NULL

  #' Graphics devices for SVG, PDF and PostScript graphics files using the cairo graphics API.
  svg <- function(filename = if(onefile) "Rplots.svg" else "Rplot%03d.svg", width = 7, height = 7, pointsize = 12, onefile = FALSE, family = "sans", bg = "white", antialias = c("default", "none", "gray", "subpixel"), symbolfamily) NULL

  #' Create a vector of n contiguous colors.
  terrain.colors <- function(n, alpha, rev = FALSE) NULL

  #' Graphics devices for BMP, JPEG, PNG and TIFF format bitmap files.
  tiff <- function(filename = "Rplot%03d.tiff", width = 480, height = 480, units = "px", pointsize = 12, compression = c("none", "rle", "lzw", "jpeg", "zip", "lzw+p", "zip+p", "lerc", "lzma", "zstd", "webp"), bg = "white", res = NA, ..., type = c("cairo", "Xlib", "quartz"), antialias) NULL

  #' Create a vector of n contiguous colors.
  topo.colors <- function(n, alpha, rev = FALSE) NULL

  #' Projection of 3-dimensional to 2-dimensional points using a 4x4 viewing transformation matrix. Mainly for adding to perspective plots such as persp.
  trans3d <- function(x, y, z, pmat, continuous = FALSE, verbose = TRUE) NULL

  #' These functions are used to define the translation of a R graphics font family name to Type 1 or CID font descriptions, used by the pdf and postscript graphics devices.
  Type1Font <- function(family, metrics, encoding = "default") NULL

  #' Available only on Windows. A graphics device is opened. For windows, win.graph, x11 and X11 this is a window on the current Windows display: the multiple names are for compatibility with other systems. win.metafile prints to a file and win.print to the Windows print system.
  win.graph <- function(width, height, pointsize) NULL

  #' Available only on Windows. A graphics device is opened. For windows, win.graph, x11 and X11 this is a window on the current Windows display: the multiple names are for compatibility with other systems. win.metafile prints to a file and win.print to the Windows print system.
  win.metafile <- function(filename = "", width = 7, height = 7, pointsize = 12, family, restoreConsole = TRUE, xpinch = NA_real_, ypinch = NA_real_) NULL

  #' Available only on Windows. A graphics device is opened. For windows, win.graph, x11 and X11 this is a window on the current Windows display: the multiple names are for compatibility with other systems. win.metafile prints to a file and win.print to the Windows print system.
  win.print <- function(width = 7, height = 7, pointsize = 12, printer = "", family, antialias, restoreConsole = TRUE) NULL

  #' Available only on Windows. A graphics device is opened. For windows, win.graph, x11 and X11 this is a window on the current Windows display: the multiple names are for compatibility with other systems. win.metafile prints to a file and win.print to the Windows print system.
  windows <- function(width, height, pointsize, record, rescale, xpinch, ypinch, bg, canvas, gamma, xpos, ypos, buffered, title, restoreConsole, clickToConfirm, fillOddEven, family, antialias) NULL

  #' The auxiliary function windows.options can be used to set or view (if called without arguments) the default values for the arguments of windows.
  windows.options <- function(..., reset = FALSE) NULL

  #' These functions handle the translation of a device-independent R graphics font family name to a windows font description and are available only on Windows.
  windowsFonts <- function(...) NULL

  #' the X11() and x11() functions are simple wrappers to windows() for historical compatibility convenience: Calling x11() or X11() would work in most cases to open an interactive graphics device.
  X11 <- function(display = "", width, height, pointsize, gamma, bg, canvas, fonts, family, xpos, ypos, title, type, antialias, symbolfamily) NULL

  #' the X11() and x11() functions are simple wrappers to windows() for historical compatibility convenience: Calling x11() or X11() would work in most cases to open an interactive graphics device.
  X11.options <- function(..., reset = FALSE) NULL

  #' xfig starts the graphics device driver for producing XFig (version 3.2) graphics.
  xfig <- function(file = if(onefile) "Rplots.fig" else "Rplot%03d.fig", onefile = FALSE, encoding = "none", paper = "default", horizontal = TRUE, width = 0, height = 0, family = "Helvetica", pointsize = 12, bg = "transparent", fg = "black", pagecentre = TRUE, defaultfont = FALSE, textspecial = FALSE) NULL

  #' xy.coords is used by many functions to obtain x and y coordinates for plotting. The use of this common mechanism across all relevant R functions produces a measure of consistency.
  xy.coords <- function(x, y = NULL, xlab = NULL, ylab = NULL, log = NULL, recycle = FALSE, setLab = TRUE) NULL

  #' Given (x,y) points, determine their multiplicity – checking for equality only up to some (crude kind of) noise. Note that this is special kind of 2D binning.
  xyTable <- function(x, y = NULL, digits) NULL

  #' Utility for obtaining consistent x, y and z coordinates and labels for three dimensional (3D) plots.
  xyz.coords <- function(x, y = NULL, z = NULL, xlab = NULL, ylab = NULL, zlab = NULL, log = NULL, recycle = FALSE, setLab = TRUE) NULL
