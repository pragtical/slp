# Runtime primitive provided by the selected Bend backend.
# Result: `Type`.
law Window:

# Returns `IO(Result<&1, &1, U32 & String, Window>)`. Call as `Window.open(title, width, height)`.
def Window.open(title: String, width: U32, height: U32) -> IO(Result<&1, &1, U32 & String, Window>):

# Returns `IO(Window & Image & List<Event>)`. Call as `Window.frame(window, image)`.
def Window.frame(window: Window, image: Image) -> IO(Window & Image & List<Event>):

# Returns `IO(Window)`. Call as `Window.set_title(window, title)`.
def Window.set_title(window: Window, title: String) -> IO(Window):

# The text becomes the clipboard's one content. Fail with ENOTSUP on X11
# and in the JS lane, which do not write it.
def Window.copy(window: Window, text: String) -> IO(Window & Result<&1, &1, U32 & String, Unit>):

# While grabbed, the cursor is hidden and held, and the mouse's motion
# comes as Look deltas instead of Move; losing focus releases it.
def Window.grab(window: Window, on: Bool) -> IO(Window):

# Request fullscreen without changing the logical drawing resolution or
# pointer coordinates. The desktop applies the request asynchronously;
# the handle comes back either way. A desktop without fullscreen (no
# window manager, or no XRender) fails with ENOTSUP, and the Mac with
# EAGAIN while the window is hidden or minimized.
def Window.fullscreen(window: Window, on: Bool) -> IO(Window & Result<&1, &1, U32 & String, Unit>):

# The window's image pixels per point. On, the image takes the display's
# own pixels, width x s by height x s for the answer s (2 on a Retina
# display), and Press, Move, Look, Scroll's position and a trackpad's
# Scroll deltas come in them (a wheel's stay notches); off, s is 1, as
# Window.open makes it. A window moved to a display of another scale, or
# made fullscreen, keeps its image's size, resampled, until asked again. An
# image that would pass 16384 a side answers 1, as do X11 and the JS lane.
def Window.scale(window: Window, on: Bool) -> IO(Window & U32):

# The sizes, in points, the user may give the window by its edges and its
# zoom button: from min_w x min_h to max_w x max_h. Equal ones keep it
# fixed, as Window.open makes it. A window outside the new limits is
# brought inside them, from its top left corner; one in fullscreen, which
# takes the screen whatever they say, as it leaves. Window.size gives the
# image the next frame should have. X11 and the JS lane keep the window
# as it is.
def Window.limits(window: Window, min_w: U32, min_h: U32, max_w: U32, max_h: U32) -> IO(Window):

# The size, in its pixels, of the image the window shows: its points times
# Window.scale's answer. A program that lets the window change asks every
# frame and draws the next image at this size; until it does, the last
# image is stretched to the window. Fullscreen keeps the size it had.
def Window.size(window: Window) -> IO(Window & U32 & U32):

# What a double click on the title bar does, for a program that draws its
# own bar: as the system's settings say, the window zooms (and the next
# time goes back), minimizes, or stays. Zoom needs a window Window.limits
# lets change. X11 and the JS lane do nothing.
def Window.zoom(window: Window) -> IO(Window):

# The system's double click: the most ms from one press to the next for
# the two to count as one. X11, which sets none, answers 400, GTK's
# default, and the JS lane 500.
def Window.click_time(window: Window) -> IO(Window & U32):

# The clipboard's text, at most max bytes of it, cut at a whole character
# (the empty text when that is what it holds). Fail with ENOENT when it
# holds no text (nothing, or only a picture), and with ENOTSUP on X11 and
# in the JS lane, which do not read it.
def Window.paste(window: Window, max: U32) -> IO(Window & Result<&1, &1, U32 & String, String>):

# Returns `IO(Unit)`. Call as `Window.close(window)`.
def Window.close(window: Window) -> IO(Unit):
