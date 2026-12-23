"""
Imagine a robotic turtle starting at (0, 0) in the x-y plane. After an `import turtle`, give it the command `turtle.forward(15)`, and it moves (on-screen!) 15 pixels in the direction it is facing, drawing a line as it moves. Give it the command `turtle.right(25)`, and it rotates in-place 25 degrees clockwise.
"""

class Vec2D:
  """
  A two-dimensional vector class, used as a helper class for implementing turtle graphics. May be useful for turtle graphics programs too. Derived from tuple, so a vector is a tuple!
  """

  def rotate(self, angle: float) -> Vec2D:
    """
    Rotate self counterclockwise by angle.
    """
    ...

class Vec2D:
  """
  A two-dimensional vector class, used as a helper class for implementing turtle graphics. May be useful for turtle graphics programs too. Derived from tuple, so a vector is a tuple!
  """

  def rotate(self, angle: float) -> Vec2D:
    """
    Rotate self counterclockwise by angle.
    """
    ...

class ScrolledCanvas(Canvas, Frame):
  """
  Modeled after the scrolled canvas class from Grayons's Tkinter book.
  """

  bg: str
  """
  Read `value.bg` on a `ScrolledCanvas` instance. The annotated type is `str`.
  """

  hscroll: Scrollbar
  """
  Read `value.hscroll` on a `ScrolledCanvas` instance. The annotated type is `Scrollbar`.
  """

  vscroll: Scrollbar
  """
  Read `value.vscroll` on a `ScrolledCanvas` instance. The annotated type is `Scrollbar`.
  """

  canvwidth: int
  """
  Read `value.canvwidth` on a `ScrolledCanvas` instance. The annotated type is `int`.
  """

  canvheight: int
  """
  Read `value.canvheight` on a `ScrolledCanvas` instance. The annotated type is `int`.
  """

  def reset(self, canvwidth: int | None=None, canvheight: int | None=None, bg: str | None=None) -> None:
    """
    Adjust canvas size, background color and scrollbars.
    """
    ...

class TurtleScreenBase:
  """
  Provide the basic graphics functionality. Interface between Tkinter and turtle.py.
  """

  cv: Canvas
  """
  Read `value.cv` on a `TurtleScreenBase` instance. The annotated type is `Canvas`.
  """

  canvwidth: int
  """
  Read `value.canvwidth` on a `TurtleScreenBase` instance. The annotated type is `int`.
  """

  canvheight: int
  """
  Read `value.canvheight` on a `TurtleScreenBase` instance. The annotated type is `int`.
  """

  xscale: float
  """
  Read `value.xscale` on a `TurtleScreenBase` instance. The annotated type is `float`.
  """

  yscale: float
  """
  Read `value.yscale` on a `TurtleScreenBase` instance. The annotated type is `float`.
  """

  def mainloop(self) -> None:
    """
    Start the event loop by calling Tkinter's mainloop function.
    """
    ...

  def textinput(self, title: str, prompt: str) -> str | None:
    """
    Pop up a dialog window for input of a string.
    """
    ...

  def numinput(self, title: str, prompt: str, default: float | None=None, minval: float | None=None, maxval: float | None=None) -> float | None:
    """
    Pop up a dialog window for input of a number.
    """
    ...

class Terminator(Exception):
  """
  Will be raised in TurtleScreen.update, if _RUNNING becomes False.
  """

class TurtleGraphicsError(Exception):
  """
  Raised for invalid arguments or operations.
  """

class Shape:
  """
  Data structure modeling shapes.
  """

  def addcomponent(self, poly: _PolygonCoords, fill: _Color, outline: _Color | None=None) -> None:
    """
    Add a component to a shape of type "compound".
    """
    ...

class TurtleScreen(TurtleScreenBase):
  """
  Provides screen oriented methods like bgcolor etc.
  """

  def clear(self) -> None:
    """
    Delete all drawings and all turtles from the TurtleScreen.
    """
    ...

  def mode(self, mode: None=None) -> str:
    """
    Set the turtle mode and perform a reset.
    """
    ...

  def mode(self, mode: Literal['standard', 'logo', 'world']) -> None:
    """
    Set the turtle mode and perform a reset.
    """
    ...

  def setworldcoordinates(self, llx: float, lly: float, urx: float, ury: float) -> None:
    """
    Set up a user-defined coordinate system.
    """
    ...

  def register_shape(self, name: str, shape: _PolygonCoords | Shape | None=None) -> None:
    """
    Add a turtle shape to the TurtleScreen's shape list.
    """
    ...

  def colormode(self, cmode: None=None) -> float:
    """
    Return the colormode or set it to 1.0 or 255.
    """
    ...

  def colormode(self, cmode: float) -> None:
    """
    Return the colormode or set it to 1.0 or 255.
    """
    ...

  def reset(self) -> None:
    """
    Reset all turtles on the screen to their initial state.
    """
    ...

  def turtles(self) -> list[Turtle]:
    """
    Return the list of turtles on the screen.
    """
    ...

  def bgcolor(self) -> _AnyColor:
    """
    Return or set the background color of the TurtleScreen.
    """
    ...

  def bgcolor(self, color: _Color) -> None:
    """
    Return or set the background color of the TurtleScreen.
    """
    ...

  def bgcolor(self, r: float, g: float, b: float) -> None:
    """
    Return or set the background color of the TurtleScreen.
    """
    ...

  def tracer(self, n: None=None) -> int:
    """
    Turn turtle animation on or off and set the drawing delay.
    """
    ...

  def tracer(self, n: int, delay: int | None=None) -> None:
    """
    Turn turtle animation on or off and set the drawing delay.
    """
    ...

  def delay(self, delay: None=None) -> int:
    """
    Return or set the drawing delay in milliseconds.
    """
    ...

  def delay(self, delay: int) -> None:
    """
    Return or set the drawing delay in milliseconds.
    """
    ...

  def no_animation(self) -> Generator[None]:
    """
    Temporarily turn off turtle animation.
    """
    ...

  def update(self) -> None:
    """
    Perform a TurtleScreen update.
    """
    ...

  def window_width(self) -> int:
    """
    Return the width of the turtle window.
    """
    ...

  def window_height(self) -> int:
    """
    Return the height of the turtle window.
    """
    ...

  def getcanvas(self) -> Canvas:
    """
    Return the Canvas of this TurtleScreen.
    """
    ...

  def getshapes(self) -> list[str]:
    """
    Return a list of names of all currently available turtle shapes.
    """
    ...

  def onclick(self, fun: Callable[[float, float], object], btn: int=1, add: bool | None=None) -> None:
    """
    Bind fun to mouse-click events on this screen.
    """
    ...

  def onkey(self, fun: Callable[[], object], key: str) -> None:
    """
    Bind fun to key-release event of key.
    """
    ...

  def listen(self, xdummy: float | None=None, ydummy: float | None=None) -> None:
    """
    Set focus on TurtleScreen (in order to collect key-events)
    """
    ...

  def ontimer(self, fun: Callable[[], object], t: int=0) -> None:
    """
    Install a timer, which calls fun after t milliseconds.
    """
    ...

  def bgpic(self, picname: None=None) -> str:
    """
    Set background image or return name of current backgroundimage.
    """
    ...

  def bgpic(self, picname: str) -> None:
    """
    Set background image or return name of current backgroundimage.
    """
    ...

  def screensize(self, canvwidth: None=None, canvheight: None=None, bg: None=None) -> tuple[int, int]:
    """
    Resize the canvas the turtles are drawing on.
    """
    ...

  def screensize(self, canvwidth: int, canvheight: int, bg: _Color | None=None) -> None:
    """
    Resize the canvas the turtles are drawing on.
    """
    ...

  def save(self, filename: StrPath, *, overwrite: bool=False) -> None:
    """
    Save the drawing as a PostScript file
    """
    ...

  onscreenclick: onclick
  """
  Declared as `onscreenclick = onclick`.
  """

  resetscreen: reset
  """
  Declared as `resetscreen = reset`.
  """

  clearscreen: clear
  """
  Declared as `clearscreen = clear`.
  """

  addshape: register_shape
  """
  Declared as `addshape = register_shape`.
  """

  def onkeypress(self, fun: Callable[[], object], key: str | None=None) -> None:
    """
    Bind fun to key-press event of key if key is given, or to any key-press-event if no key is given.
    """
    ...

  onkeyrelease: onkey
  """
  Declared as `onkeyrelease = onkey`.
  """

class TNavigator:
  """
  The navigation part of RawTurtle.
  """

  START_ORIENTATION: dict[str, Vec2D]
  """
  Read `value.START_ORIENTATION` on a `TNavigator` instance. The annotated type is `dict[str, Vec2D]`.
  """

  DEFAULT_MODE: str
  """
  Read `value.DEFAULT_MODE` on a `TNavigator` instance. The annotated type is `str`.
  """

  DEFAULT_ANGLEOFFSET: int
  """
  Read `value.DEFAULT_ANGLEOFFSET` on a `TNavigator` instance. The annotated type is `int`.
  """

  DEFAULT_ANGLEORIENT: int
  """
  Read `value.DEFAULT_ANGLEORIENT` on a `TNavigator` instance. The annotated type is `int`.
  """

  def reset(self) -> None:
    """
    Reset the turtle to its initial values.
    """
    ...

  def degrees(self, fullcircle: float=360.0) -> None:
    """
    Set the angle measurement units to degrees.
    """
    ...

  def radians(self) -> None:
    """
    Set the angle measurement units to radians.
    """
    ...

  def teleport(self, x: float | None=None, y: float | None=None, *, fill_gap: bool=False) -> None:
    """
    To be overwritten by the child class RawTurtle.
    """
    ...

  def forward(self, distance: float) -> None:
    """
    Move the turtle forward by the specified distance.
    """
    ...

  def back(self, distance: float) -> None:
    """
    Move the turtle backward by distance.
    """
    ...

  def right(self, angle: float) -> None:
    """
    Turn the turtle right by the specified angle.
    """
    ...

  def left(self, angle: float) -> None:
    """
    Turn the turtle left by the specified angle.
    """
    ...

  def pos(self) -> Vec2D:
    """
    Return the turtle's current location (x,y) as a Vec2D vector.
    """
    ...

  def xcor(self) -> float:
    """
    Return the turtle's x coordinate.
    """
    ...

  def ycor(self) -> float:
    """
    Return the turtle's y coordinate
    """
    ...

  def goto(self, x: tuple[float, float], y: None=None) -> None:
    """
    Move the turtle to an absolute position.
    """
    ...

  def goto(self, x: float, y: float) -> None:
    """
    Move the turtle to an absolute position.
    """
    ...

  def home(self) -> None:
    """
    Move the turtle to the origin, coordinates (0,0).
    """
    ...

  def setx(self, x: float) -> None:
    """
    Set the turtle's x coordinate to x.
    """
    ...

  def sety(self, y: float) -> None:
    """
    Set the turtle's y coordinate to y.
    """
    ...

  def distance(self, x: TNavigator | tuple[float, float], y: None=None) -> float:
    """
    Return the distance from the turtle to (x,y) in turtle step units.
    """
    ...

  def distance(self, x: float, y: float) -> float:
    """
    Return the distance from the turtle to (x,y) in turtle step units.
    """
    ...

  def towards(self, x: TNavigator | tuple[float, float], y: None=None) -> float:
    """
    Return the angle of the line from the turtle's position to (x,y).
    """
    ...

  def towards(self, x: float, y: float) -> float:
    """
    Return the angle of the line from the turtle's position to (x,y).
    """
    ...

  def heading(self) -> float:
    """
    Return the turtle's current heading.
    """
    ...

  def setheading(self, to_angle: float) -> None:
    """
    Set the turtle's heading to to_angle.
    """
    ...

  def circle(self, radius: float, extent: float | None=None, steps: int | None=None) -> None:
    """
    Draw a circle with the given radius.
    """
    ...

  def speed(self, s: int | None=0) -> int | None:
    """
    Dummy method - to be overwritten by the child class.
    """
    ...

  fd: forward
  """
  Declared as `fd = forward`.
  """

  bk: back
  """
  Declared as `bk = back`.
  """

  backward: back
  """
  Declared as `backward = back`.
  """

  rt: right
  """
  Declared as `rt = right`.
  """

  lt: left
  """
  Declared as `lt = left`.
  """

  position: pos
  """
  Declared as `position = pos`.
  """

  setpos: goto
  """
  Declared as `setpos = goto`.
  """

  setposition: goto
  """
  Declared as `setposition = goto`.
  """

  seth: setheading
  """
  Declared as `seth = setheading`.
  """

class TPen:
  """
  Drawing part of the RawTurtle.
  """

  def resizemode(self, rmode: None=None) -> str:
    """
    Set the resizemode to "auto", "user" or "noresize".
    """
    ...

  def resizemode(self, rmode: Literal['auto', 'user', 'noresize']) -> None:
    """
    Set the resizemode to "auto", "user" or "noresize".
    """
    ...

  def pensize(self, width: None=None) -> int:
    """
    Return or set the line thickness.
    """
    ...

  def pensize(self, width: int) -> None:
    """
    Return or set the line thickness.
    """
    ...

  def penup(self) -> None:
    """
    Lift the pen.
    """
    ...

  def pendown(self) -> None:
    """
    Lower the pen.
    """
    ...

  def isdown(self) -> bool:
    """
    Return True if the pen is down, False if it's up.
    """
    ...

  def speed(self, speed: None=None) -> int:
    """
    Return or set the turtle's speed.
    """
    ...

  def speed(self, speed: _Speed) -> None:
    """
    Return or set the turtle's speed.
    """
    ...

  def pencolor(self) -> _AnyColor:
    """
    Return or set the pencolor.
    """
    ...

  def pencolor(self, color: _Color) -> None:
    """
    Return or set the pencolor.
    """
    ...

  def pencolor(self, r: float, g: float, b: float) -> None:
    """
    Return or set the pencolor.
    """
    ...

  def fillcolor(self) -> _AnyColor:
    """
    Return or set the fillcolor.
    """
    ...

  def fillcolor(self, color: _Color) -> None:
    """
    Return or set the fillcolor.
    """
    ...

  def fillcolor(self, r: float, g: float, b: float) -> None:
    """
    Return or set the fillcolor.
    """
    ...

  def color(self) -> tuple[_AnyColor, _AnyColor]:
    """
    Return or set the pencolor and fillcolor.
    """
    ...

  def color(self, color: _Color) -> None:
    """
    Return or set the pencolor and fillcolor.
    """
    ...

  def color(self, r: float, g: float, b: float) -> None:
    """
    Return or set the pencolor and fillcolor.
    """
    ...

  def color(self, color1: _Color, color2: _Color) -> None:
    """
    Return or set the pencolor and fillcolor.
    """
    ...

  def teleport(self, x: float | None=None, y: float | None=None, *, fill_gap: bool=False) -> None:
    """
    To be overwritten by the child class RawTurtle.
    """
    ...

  def showturtle(self) -> None:
    """
    Make the turtle visible.
    """
    ...

  def hideturtle(self) -> None:
    """
    Make the turtle invisible.
    """
    ...

  def isvisible(self) -> bool:
    """
    Return True if the turtle is visible, False if it's hidden.
    """
    ...

  def pen(self) -> _PenState:
    """
    Return or set the pen's attributes.
    """
    ...

  def pen(self, pen: _PenState | None=None, *, shown: bool=..., pendown: bool=..., pencolor: _Color=..., fillcolor: _Color=..., pensize: int=..., speed: int=..., resizemode: Literal['auto', 'user', 'noresize']=..., stretchfactor: tuple[float, float]=..., outline: int=..., tilt: float=...) -> None:
    """
    Return or set the pen's attributes.
    """
    ...

  width: pensize
  """
  Declared as `width = pensize`.
  """

  up: penup
  """
  Declared as `up = penup`.
  """

  pu: penup
  """
  Declared as `pu = penup`.
  """

  pd: pendown
  """
  Declared as `pd = pendown`.
  """

  down: pendown
  """
  Declared as `down = pendown`.
  """

  st: showturtle
  """
  Declared as `st = showturtle`.
  """

  ht: hideturtle
  """
  Declared as `ht = hideturtle`.
  """

class RawTurtle(TPen, TNavigator):
  """
  A turtle that draws on the given canvas or TurtleScreen.
  """

  screen: TurtleScreen
  """
  Read `value.screen` on a `RawTurtle` instance. The annotated type is `TurtleScreen`.
  """

  screens: ClassVar[list[TurtleScreen]]
  """
  Class attribute. Access it on the class with `turtle.RawTurtle.screens`.
  """

  def reset(self) -> None:
    """
    Delete the turtle's drawings and re-center the turtle.
    """
    ...

  def setundobuffer(self, size: int | None) -> None:
    """
    Set or disable the undo buffer.
    """
    ...

  def undobufferentries(self) -> int:
    """
    Return the number of entries in the undo buffer.
    """
    ...

  def clear(self) -> None:
    """
    Delete the turtle's drawings from the screen.
    """
    ...

  def clone(self) -> RawTurtle:
    """
    Create and return a clone of the turtle.
    """
    ...

  def shape(self, name: None=None) -> str:
    """
    Set the turtle shape to the named shape.
    """
    ...

  def shape(self, name: str) -> None:
    """
    Set the turtle shape to the named shape.
    """
    ...

  def shapesize(self) -> tuple[float, float, float]:
    """
    Return or set the turtle's stretch factors and outline width.
    """
    ...

  def shapesize(self, stretch_wid: float | None=None, stretch_len: float | None=None, outline: float | None=None) -> None:
    """
    Return or set the turtle's stretch factors and outline width.
    """
    ...

  def shearfactor(self, shear: None=None) -> float:
    """
    Set or return the current shearfactor.
    """
    ...

  def shearfactor(self, shear: float) -> None:
    """
    Set or return the current shearfactor.
    """
    ...

  def shapetransform(self) -> tuple[float, float, float, float]:
    """
    Set or return the current transformation matrix of the turtle shape.
    """
    ...

  def shapetransform(self, t11: float | None=None, t12: float | None=None, t21: float | None=None, t22: float | None=None) -> None:
    """
    Set or return the current transformation matrix of the turtle shape.
    """
    ...

  def get_shapepoly(self) -> _PolygonCoords | None:
    """
    Return the current shape polygon as tuple of coordinate pairs.
    """
    ...

  def settiltangle(self, angle: float) -> None:
    """
    Rotate the turtleshape to point in the specified direction
    """
    ...

  def tiltangle(self, angle: None=None) -> float:
    """
    Set or return the current tilt-angle.
    """
    ...

  def tiltangle(self, angle: float) -> None:
    """
    Set or return the current tilt-angle.
    """
    ...

  def tilt(self, angle: float) -> None:
    """
    Rotate the turtleshape by angle.
    """
    ...

  def stamp(self) -> Any:
    """
    Stamp a copy of the turtleshape onto the canvas and return its id.
    """
    ...

  def clearstamp(self, stampid: int | tuple[int, ...]) -> None:
    """
    Delete stamp with given stampid
    """
    ...

  def clearstamps(self, n: int | None=None) -> None:
    """
    Delete all or first/last n of turtle's stamps.
    """
    ...

  def filling(self) -> bool:
    """
    Return True if the turtle is filling, False otherwise.
    """
    ...

  def fill(self) -> Generator[None]:
    """
    A context manager for filling a shape.
    """
    ...

  def begin_fill(self) -> None:
    """
    Called just before drawing a shape to be filled.
    """
    ...

  def end_fill(self) -> None:
    """
    Fill the shape drawn after the call begin_fill().
    """
    ...

  def dot(self, size: int | _Color | None=None) -> None:
    """
    Draw a circular dot with diameter size, using color.
    """
    ...

  def dot(self, size: int | None, color: _Color, /) -> None:
    """
    Draw a circular dot with diameter size, using color.
    """
    ...

  def dot(self, size: int | None, r: float, g: float, b: float, /) -> None:
    """
    Draw a circular dot with diameter size, using color.
    """
    ...

  def write(self, arg: object, move: bool=False, align: str='left', font: tuple[str, int, str]=('Arial', 8, 'normal')) -> None:
    """
    Write text at the current turtle position.
    """
    ...

  def poly(self) -> Generator[None]:
    """
    A context manager for recording the vertices of a polygon.
    """
    ...

  def begin_poly(self) -> None:
    """
    Start recording the vertices of a polygon.
    """
    ...

  def end_poly(self) -> None:
    """
    Stop recording the vertices of a polygon.
    """
    ...

  def get_poly(self) -> _PolygonCoords | None:
    """
    Return the last recorded polygon.
    """
    ...

  def getscreen(self) -> TurtleScreen:
    """
    Return the TurtleScreen object the turtle is drawing on.
    """
    ...

  def getturtle(self) -> RawTurtle:
    """
    Return the Turtle object itself.
    """
    ...

  getpen: getturtle
  """
  Declared as `getpen = getturtle`.
  """

  def onclick(self, fun: Callable[[float, float], object], btn: int=1, add: bool | None=None) -> None:
    """
    Bind fun to mouse-click events on this turtle.
    """
    ...

  def onrelease(self, fun: Callable[[float, float], object], btn: int=1, add: bool | None=None) -> None:
    """
    Bind fun to mouse-button-release event on this turtle on canvas.
    """
    ...

  def ondrag(self, fun: Callable[[float, float], object], btn: int=1, add: bool | None=None) -> None:
    """
    Bind fun to mouse-move event on this turtle on canvas.
    """
    ...

  def undo(self) -> None:
    """
    undo (repeatedly) the last turtle action.
    """
    ...

  turtlesize: shapesize
  """
  Declared as `turtlesize = shapesize`.
  """

class Turtle(RawTurtle):
  """
  RawTurtle auto-creating (scrolled) canvas.
  """

RawPen: RawTurtle
"""
Declared as `RawPen = RawTurtle`.
"""

Pen: Turtle
"""
Declared as `Pen = Turtle`.
"""

def write_docstringdict(filename: str='turtle_docstringdict') -> None:
  """
  Create and write docstring-dictionary to file.
  """
  ...

def mainloop() -> None:
  """
  Start the event loop by calling Tkinter's `tkinter.Misc.mainloop` method. Must be the last statement in a turtle graphics program. Must *not* be used if a script is run from within IDLE in -n mode (see
  """
  ...

def textinput(title: str, prompt: str) -> str | None:
  """
  Pop up a dialog window for input of a string. *title* is the title of the dialog window and *prompt* is a text describing what information to input. Return the string entered. If the dialog is canceled, return `None`. .
  """
  ...

def numinput(title: str, prompt: str, default: float | None=None, minval: float | None=None, maxval: float | None=None) -> float | None:
  """
  Pop up a dialog window for input of a number. *title* is the title of the dialog window and *prompt* is a text describing what numerical information to input. *default* is the default value, *minval* and *maxval* are the minimum and maximum values for input. If these are given, the number entered must be between *minval* and *maxval*. If not, a hint is issued and the dialog remains open for correction.
  """
  ...

def clear() -> None:
  """
  Delete the turtle's drawings from the screen. The state and position of the turtle as well as the drawings of other turtles are not affected.
  """
  ...

def mode(mode: None=None) -> str:
  """
  Set the turtle mode and perform a reset. *mode* is one of the strings "standard", "logo" or "world". If *mode* is not given, return the current mode.
  """
  ...

def mode(mode: Literal['standard', 'logo', 'world']) -> None:
  """
  Set the turtle mode and perform a reset. *mode* is one of the strings "standard", "logo" or "world". If *mode* is not given, return the current mode.
  """
  ...

def setworldcoordinates(llx: float, lly: float, urx: float, ury: float) -> None:
  """
  Set up a user-defined coordinate system. *llx* and *lly* are the x and y coordinates of the lower left corner of the canvas. *urx* and *ury* are the x and y coordinates of the upper right corner. Switch to mode "world" if necessary, which performs a reset. If mode "world" is already active, all drawings are redrawn according to the new coordinates. In user-defined coordinate systems, angles may appear distorted, see `mode`.
  """
  ...

def register_shape(name: str, shape: _PolygonCoords | Shape | None=None) -> None:
  """
  Register shape for `turtle`.
  """
  ...

def colormode(cmode: None=None) -> float:
  """
  Return the colormode or set it to 1.0 or 255. After setting it, the *r*, *g* and *b* values of color triples have to be between 0 and *cmode*.
  """
  ...

def colormode(cmode: float) -> None:
  """
  Return the colormode or set it to 1.0 or 255. After setting it, the *r*, *g* and *b* values of color triples have to be between 0 and *cmode*.
  """
  ...

def reset() -> None:
  """
  Delete the turtle's drawings and re-center the turtle. The turtle's settings are restored to their default values.
  """
  ...

def turtles() -> list[Turtle]:
  """
  Return the list of turtles on the screen.
  """
  ...

def bgcolor() -> _AnyColor:
  """
  Return or set the background color of the TurtleScreen.
  """
  ...

def bgcolor(color: _Color) -> None:
  """
  Return or set the background color of the TurtleScreen.
  """
  ...

def bgcolor(r: float, g: float, b: float) -> None:
  """
  Return or set the background color of the TurtleScreen.
  """
  ...

def tracer(n: None=None) -> int:
  """
  Turn turtle animation on or off and set the drawing delay. If *n* is given, only every n-th regular screen update is performed, which can be used to speed up the drawing of complex graphics. If *n* is 0, animation is turned off and the screen is only updated by calling `update`. If *delay* is given, it sets the drawing delay, see `delay`. When called without arguments, return the current value of *n*.
  """
  ...

def tracer(n: int, delay: int | None=None) -> None:
  """
  Turn turtle animation on or off and set the drawing delay. If *n* is given, only every n-th regular screen update is performed, which can be used to speed up the drawing of complex graphics. If *n* is 0, animation is turned off and the screen is only updated by calling `update`. If *delay* is given, it sets the drawing delay, see `delay`. When called without arguments, return the current value of *n*.
  """
  ...

def delay(delay: None=None) -> int:
  """
  Return or set the drawing delay in milliseconds. This is approximately the time interval between two consecutive canvas updates. The longer the drawing delay, the slower the animation.
  """
  ...

def delay(delay: int) -> None:
  """
  Return or set the drawing delay in milliseconds. This is approximately the time interval between two consecutive canvas updates. The longer the drawing delay, the slower the animation.
  """
  ...

def no_animation() -> Generator[None]:
  """
  Temporarily turn off turtle animation. The code inside the `with` block is not animated. Once the block is exited, the drawing appears. This is useful for drawing complex shapes where even the fastest speed setting is too slow.
  """
  ...

def update() -> None:
  """
  Perform a TurtleScreen update. To be used when tracer is turned off.
  """
  ...

def window_width() -> int:
  """
  Return the width of the turtle window. .
  """
  ...

def window_height() -> int:
  """
  Return the height of the turtle window. .
  """
  ...

def getcanvas() -> Canvas:
  """
  Return the Canvas of this TurtleScreen.  Useful for insiders who know what to do with a Tkinter Canvas.
  """
  ...

def getshapes() -> list[str]:
  """
  Return a list of names of all currently available turtle shapes.
  """
  ...

def onclick(fun: Callable[[float, float], object], btn: int=1, add: bool | None=None) -> None:
  """
  Bind *fun* to mouse-click events on this screen. *fun* is called with the coordinates of the clicked point on the canvas. If *fun* is `None`, existing bindings are removed. *btn* is the number of the mouse button and defaults to 1, the left mouse button. If *add* is `True`, a new binding is added, otherwise it replaces a former binding.
  """
  ...

def onkey(fun: Callable[[], object], key: str) -> None:
  """
  Bind *fun* to key-release event of key. If *fun* is `None`, event bindings are removed. Remark: in order to be able to register key-events, TurtleScreen must have the focus. (See method `listen`.)
  """
  ...

def listen(xdummy: float | None=None, ydummy: float | None=None) -> None:
  """
  Set focus on TurtleScreen (in order to collect key-events).  Dummy arguments are provided in order to be able to pass `listen` to the onclick method.
  """
  ...

def ontimer(fun: Callable[[], object], t: int=0) -> None:
  """
  Install a timer that calls *fun* after *t* milliseconds.
  """
  ...

def bgpic(picname: None=None) -> str:
  """
  Set background image or return name of current backgroundimage. If *picname* is a filename, set the corresponding image as background. If *picname* is `"nopic"`, delete background image, if present. If *picname* is `None`, return the filename of the current backgroundimage. .
  """
  ...

def bgpic(picname: str) -> None:
  """
  Set background image or return name of current backgroundimage. If *picname* is a filename, set the corresponding image as background. If *picname* is `"nopic"`, delete background image, if present. If *picname* is `None`, return the filename of the current backgroundimage. .
  """
  ...

def screensize(canvwidth: None=None, canvheight: None=None, bg: None=None) -> tuple[int, int]:
  """
  If no arguments are given, return current (canvaswidth, canvasheight). Else resize the canvas the turtles are drawing on. Do not alter the drawing window. To observe hidden parts of the canvas, use the scrollbars. With this method, one can make visible those parts of a drawing which were outside the canvas before.
  """
  ...

def screensize(canvwidth: int, canvheight: int, bg: _Color | None=None) -> None:
  """
  If no arguments are given, return current (canvaswidth, canvasheight). Else resize the canvas the turtles are drawing on. Do not alter the drawing window. To observe hidden parts of the canvas, use the scrollbars. With this method, one can make visible those parts of a drawing which were outside the canvas before.
  """
  ...

def save(filename: StrPath, *, overwrite: bool=False) -> None:
  """
  Save the current turtle drawing (and turtles) as a PostScript file.
  """
  ...

onscreenclick: onclick
"""
Declared as `onscreenclick = onclick`.
"""

resetscreen: reset
"""
Declared as `resetscreen = reset`.
"""

clearscreen: clear
"""
Declared as `clearscreen = clear`.
"""

addshape: register_shape
"""
Declared as `addshape = register_shape`.
"""

def onkeypress(fun: Callable[[], object], key: str | None=None) -> None:
  """
  Bind *fun* to key-press event of key if key is given, or to any key-press-event if no key is given. Remark: in order to be able to register key-events, TurtleScreen must have focus. (See method `listen`.)
  """
  ...

onkeyrelease: onkey
"""
Declared as `onkeyrelease = onkey`.
"""

def setup(width: float=0.5, height: float=0.75, startx: int | None=None, starty: int | None=None) -> None:
  """
  Set the size and position of the main window.  Default values of arguments are stored in the configuration dictionary and can be changed via a
  """
  ...

def title(titlestring: str) -> None:
  """
  Set the title of the turtle window to *titlestring*. The title is shown in the title bar of the turtle graphics window.
  """
  ...

def bye() -> None:
  """
  Close the turtle graphics window.
  """
  ...

def exitonclick() -> None:
  """
  Bind `bye()` method to mouse clicks on the Screen.
  """
  ...

def Screen() -> _Screen:
  """
  Return the single screen object.
  """
  ...

def degrees(fullcircle: float=360.0) -> None:
  """
  Set the angle measurement units to degrees. The number of degrees in a full circle is set to *fullcircle*, which defaults to 360.
  """
  ...

def radians() -> None:
  """
  Set the angle measurement units to radians.  Equivalent to `degrees(2 * math.pi)`.
  """
  ...

def forward(distance: float) -> None:
  """
  Move the turtle forward by the specified *distance*, in the direction the turtle is headed.
  """
  ...

def back(distance: float) -> None:
  """
  Move the turtle backward by *distance*, opposite to the direction the turtle is headed. The turtle's heading does not change.
  """
  ...

def right(angle: float) -> None:
  """
  Turn the turtle right by the specified *angle*. The angle is measured in degrees by default; the unit can be changed with `degrees` or `radians`. How the heading is measured depends on the turtle mode, see `mode`.
  """
  ...

def left(angle: float) -> None:
  """
  Turn the turtle left by the specified *angle*. The angle is measured in degrees by default; the unit can be changed with `degrees` or `radians`. How the heading is measured depends on the turtle mode, see `mode`.
  """
  ...

def pos() -> Vec2D:
  """
  Return the turtle's current location (x,y) as a `Vec2D` vector.
  """
  ...

def xcor() -> float:
  """
  Return the turtle's x coordinate.
  """
  ...

def ycor() -> float:
  """
  Return the turtle's y coordinate.
  """
  ...

def goto(x: tuple[float, float], y: None=None) -> None:
  """
  Move the turtle to an absolute position. If *y* is `None`, *x* must be a pair of coordinates or a `Vec2D`, for example as returned by `pos`. If the pen is down, a line is drawn. The turtle's heading does not change.
  """
  ...

def goto(x: float, y: float) -> None:
  """
  Move the turtle to an absolute position. If *y* is `None`, *x* must be a pair of coordinates or a `Vec2D`, for example as returned by `pos`. If the pen is down, a line is drawn. The turtle's heading does not change.
  """
  ...

def home() -> None:
  """
  Move the turtle to the origin, coordinates (0,0). The turtle's heading is set to its start orientation, which depends on the turtle mode, see
  """
  ...

def setx(x: float) -> None:
  """
  Set the turtle's x coordinate to *x*. The y coordinate is unchanged.
  """
  ...

def sety(y: float) -> None:
  """
  Set the turtle's y coordinate to *y*. The x coordinate is unchanged.
  """
  ...

def distance(x: TNavigator | tuple[float, float], y: None=None) -> float:
  """
  Return the distance from the turtle to (x,y) in turtle step units. If *y* is `None`, *x* must be a pair of coordinates, a `Vec2D`, for example as returned by `pos`, or another turtle.
  """
  ...

def distance(x: float, y: float) -> float:
  """
  Return the distance from the turtle to (x,y) in turtle step units. If *y* is `None`, *x* must be a pair of coordinates, a `Vec2D`, for example as returned by `pos`, or another turtle.
  """
  ...

def towards(x: TNavigator | tuple[float, float], y: None=None) -> float:
  """
  Return the angle of the line from the turtle's position to (x,y). If *y* is `None`, *x* must be a pair of coordinates, a `Vec2D`, for example as returned by `pos`, or another turtle. The angle is measured from the turtle's start orientation, which depends on the turtle mode, see `mode`.
  """
  ...

def towards(x: float, y: float) -> float:
  """
  Return the angle of the line from the turtle's position to (x,y). If *y* is `None`, *x* must be a pair of coordinates, a `Vec2D`, for example as returned by `pos`, or another turtle. The angle is measured from the turtle's start orientation, which depends on the turtle mode, see `mode`.
  """
  ...

def heading() -> float:
  """
  Return the turtle's current heading. The value depends on the turtle mode, see `mode`.
  """
  ...

def setheading(to_angle: float) -> None:
  """
  Setheading for `turtle`. Call `turtle.setheading(to_angle)`.
  """
  ...

def circle(radius: float, extent: float | None=None, steps: int | None=None) -> None:
  """
  Draw a circle with the given *radius*. The center is *radius* units left of the turtle; *extent*, an angle, determines which part of the circle is drawn. If *extent* is not given, draw the entire circle. If *extent* is not a full circle, one endpoint of the arc is the current pen position. Draw the arc in counterclockwise direction if *radius* is positive, otherwise in clockwise direction.
  """
  ...

fd: forward
"""
Declared as `fd = forward`.
"""

bk: back
"""
Declared as `bk = back`.
"""

backward: back
"""
Declared as `backward = back`.
"""

rt: right
"""
Declared as `rt = right`.
"""

lt: left
"""
Declared as `lt = left`.
"""

position: pos
"""
Declared as `position = pos`.
"""

setpos: goto
"""
Declared as `setpos = goto`.
"""

setposition: goto
"""
Declared as `setposition = goto`.
"""

seth: setheading
"""
Declared as `seth = setheading`.
"""

def resizemode(rmode: None=None) -> str:
  """
  Resizemode for `turtle`. Call `turtle.resizemode(rmode)`.
  """
  ...

def resizemode(rmode: Literal['auto', 'user', 'noresize']) -> None:
  """
  Resizemode using `turtle`. Supply `rmode` to select the input.
  """
  ...

def pensize(width: None=None) -> int:
  """
  Return or set the line thickness. If *width* is not given, return the current pensize. If resizemode is set to "auto" and the turtle shape is a polygon, that polygon is drawn with the same line thickness.
  """
  ...

def pensize(width: int) -> None:
  """
  Return or set the line thickness. If *width* is not given, return the current pensize. If resizemode is set to "auto" and the turtle shape is a polygon, that polygon is drawn with the same line thickness.
  """
  ...

def penup() -> None:
  """
  Lift the pen. The turtle does not draw when it moves.
  """
  ...

def pendown() -> None:
  """
  Lower the pen. The turtle draws a line when it moves.
  """
  ...

def isdown() -> bool:
  """
  Return `True` if the pen is down, `False` if it's up.
  """
  ...

def speed(speed: None=None) -> int:
  """
  Set the turtle's speed to an integer value in the range 0..10. If no argument is given, return current speed.
  """
  ...

def speed(speed: _Speed) -> None:
  """
  Set the turtle's speed to an integer value in the range 0..10. If no argument is given, return current speed.
  """
  ...

def pencolor() -> _AnyColor:
  """
  Return or set the pencolor.
  """
  ...

def pencolor(color: _Color) -> None:
  """
  Return or set the pencolor.
  """
  ...

def pencolor(r: float, g: float, b: float) -> None:
  """
  Return or set the pencolor.
  """
  ...

def fillcolor() -> _AnyColor:
  """
  Return or set the fillcolor.
  """
  ...

def fillcolor(color: _Color) -> None:
  """
  Return or set the fillcolor.
  """
  ...

def fillcolor(r: float, g: float, b: float) -> None:
  """
  Return or set the fillcolor.
  """
  ...

def color() -> tuple[_AnyColor, _AnyColor]:
  """
  Return or set the pencolor and fillcolor.
  """
  ...

def color(color: _Color) -> None:
  """
  Return or set the pencolor and fillcolor.
  """
  ...

def color(r: float, g: float, b: float) -> None:
  """
  Return or set the pencolor and fillcolor.
  """
  ...

def color(color1: _Color, color2: _Color) -> None:
  """
  Return or set the pencolor and fillcolor.
  """
  ...

def showturtle() -> None:
  """
  Make the turtle visible.
  """
  ...

def hideturtle() -> None:
  """
  Make the turtle invisible. If the pen is down, movement still draws.
  """
  ...

def isvisible() -> bool:
  """
  Return `True` if the turtle is visible, `False` if it's hidden.
  """
  ...

def pen() -> _PenState:
  """
  Pen using `turtle`. The result is returned as `_PenState`.
  """
  ...

def pen(pen: _PenState | None=None, *, shown: bool=..., pendown: bool=..., pencolor: _Color=..., fillcolor: _Color=..., pensize: int=..., speed: int=..., resizemode: Literal['auto', 'user', 'noresize']=..., stretchfactor: tuple[float, float]=..., outline: int=..., tilt: float=...) -> None:
  """
  Pen using `turtle`. Supply `pen`, `shown` and `pendown` to select the input.
  """
  ...

width: pensize
"""
Declared as `width = pensize`.
"""

up: penup
"""
Declared as `up = penup`.
"""

pu: penup
"""
Declared as `pu = penup`.
"""

pd: pendown
"""
Declared as `pd = pendown`.
"""

down: pendown
"""
Declared as `down = pendown`.
"""

st: showturtle
"""
Declared as `st = showturtle`.
"""

ht: hideturtle
"""
Declared as `ht = hideturtle`.
"""

def setundobuffer(size: int | None) -> None:
  """
  Set or disable the undo buffer. If *size* is an integer, an empty undo buffer of the given size is installed. *size* is the maximum number of turtle actions that can be undone by `undo`. If *size* is `None`, the undo buffer is disabled.
  """
  ...

def undobufferentries() -> int:
  """
  Return the number of entries in the undo buffer.
  """
  ...

def shape(name: None=None) -> str:
  """
  Set the turtle shape to the named shape. If *name* is not given, return the name of the current shape. The shape must exist in the `TurtleScreen`'s shape dictionary. Initially there are the following shapes: "arrow", "turtle", "circle", "square", "triangle" and "classic". To add shapes, see the `Screen` method `register_shape`.
  """
  ...

def shape(name: str) -> None:
  """
  Set the turtle shape to the named shape. If *name* is not given, return the name of the current shape. The shape must exist in the `TurtleScreen`'s shape dictionary. Initially there are the following shapes: "arrow", "turtle", "circle", "square", "triangle" and "classic". To add shapes, see the `Screen` method `register_shape`.
  """
  ...

def teleport(x: float | None=None, y: float | None=None, *, fill_gap: bool=False) -> None:
  """
  Teleport, or instantly move, the turtle to an absolute position. Unlike `goto`, no line is drawn. If *x* or *y* is not given, that coordinate is kept as it is. The turtle's heading does not change.
  """
  ...

def shapesize() -> tuple[float, float, float]:
  """
  Return or set the pen's attributes x/y-stretchfactors and/or outline. Set resizemode to "user". If and only if resizemode is set to "user", the turtle will be displayed stretched according to its stretchfactors: *stretch_wid* is stretchfactor perpendicular to its orientation, *stretch_len* is stretchfactor in direction of its orientation, *outline* determines the width of the shape's outline.
  """
  ...

def shapesize(stretch_wid: float | None=None, stretch_len: float | None=None, outline: float | None=None) -> None:
  """
  Return or set the pen's attributes x/y-stretchfactors and/or outline. Set resizemode to "user". If and only if resizemode is set to "user", the turtle will be displayed stretched according to its stretchfactors: *stretch_wid* is stretchfactor perpendicular to its orientation, *stretch_len* is stretchfactor in direction of its orientation, *outline* determines the width of the shape's outline.
  """
  ...

def shearfactor(shear: None=None) -> float:
  """
  Set or return the current shearfactor. Shear the turtleshape according to the given shearfactor shear, which is the tangent of the shear angle. Do *not* change the turtle's heading (direction of movement). If shear is not given: return the current shearfactor, i. e. the tangent of the shear angle, by which lines parallel to the heading of the turtle are sheared.
  """
  ...

def shearfactor(shear: float) -> None:
  """
  Set or return the current shearfactor. Shear the turtleshape according to the given shearfactor shear, which is the tangent of the shear angle. Do *not* change the turtle's heading (direction of movement). If shear is not given: return the current shearfactor, i. e. the tangent of the shear angle, by which lines parallel to the heading of the turtle are sheared.
  """
  ...

def shapetransform() -> tuple[float, float, float, float]:
  """
  Set or return the current transformation matrix of the turtle shape.
  """
  ...

def shapetransform(t11: float | None=None, t12: float | None=None, t21: float | None=None, t22: float | None=None) -> None:
  """
  Set or return the current transformation matrix of the turtle shape.
  """
  ...

def get_shapepoly() -> _PolygonCoords | None:
  """
  Return the current shape polygon as tuple of coordinate pairs. This can be used to define a new shape or components of a compound shape.
  """
  ...

def settiltangle(angle: float) -> None:
  """
  Rotate the turtleshape to point in the direction specified by *angle*, regardless of its current tilt-angle. *Do not* change the turtle's heading (direction of movement).
  """
  ...

def tiltangle(angle: None=None) -> float:
  """
  Set or return the current tilt-angle. If angle is given, rotate the turtleshape to point in the direction specified by angle, regardless of its current tilt-angle. Do *not* change the turtle's heading (direction of movement). If angle is not given: return the current tilt-angle, i. e. the angle between the orientation of the turtleshape and the heading of the turtle (its direction of movement).
  """
  ...

def tiltangle(angle: float) -> None:
  """
  Set or return the current tilt-angle. If angle is given, rotate the turtleshape to point in the direction specified by angle, regardless of its current tilt-angle. Do *not* change the turtle's heading (direction of movement). If angle is not given: return the current tilt-angle, i. e. the angle between the orientation of the turtleshape and the heading of the turtle (its direction of movement).
  """
  ...

def tilt(angle: float) -> None:
  """
  Rotate the turtleshape by *angle* from its current tilt-angle, but do *not* change the turtle's heading (direction of movement).
  """
  ...

def stamp() -> Any:
  """
  Stamp a copy of the turtle shape onto the canvas at the current turtle position.  Return a stamp_id for that stamp, which can be used to delete it by calling `clearstamp(stamp_id)`.
  """
  ...

def clearstamp(stampid: int | tuple[int, ...]) -> None:
  """
  Delete stamp with given *stampid*.
  """
  ...

def clearstamps(n: int | None=None) -> None:
  """
  Delete all or first/last *n* of turtle's stamps. If *n* is `None`, delete all stamps, if *n* > 0 delete first *n* stamps, else if *n* < 0 delete last *n* stamps.
  """
  ...

def filling() -> bool:
  """
  Return `True` if the turtle is filling, `False` otherwise.
  """
  ...

def fill() -> Generator[None]:
  """
  Fill the shape drawn in the `with turtle.fill():` block.
  """
  ...

def begin_fill() -> None:
  """
  To be called just before drawing a shape to be filled.
  """
  ...

def end_fill() -> None:
  """
  Fill the shape drawn after the last call to `begin_fill`.
  """
  ...

def dot(size: int | _Color | None=None) -> None:
  """
  Draw a circular dot with diameter *size*, using *color*. If *size* is not given, the larger of `pensize + 4` and `2 * pensize` is used. If *color* is not given, the current pencolor is used.
  """
  ...

def dot(size: int | None, color: _Color, /) -> None:
  """
  Draw a circular dot with diameter *size*, using *color*. If *size* is not given, the larger of `pensize + 4` and `2 * pensize` is used. If *color* is not given, the current pencolor is used.
  """
  ...

def dot(size: int | None, r: float, g: float, b: float, /) -> None:
  """
  Draw a circular dot with diameter *size*, using *color*. If *size* is not given, the larger of `pensize + 4` and `2 * pensize` is used. If *color* is not given, the current pencolor is used.
  """
  ...

def write(arg: object, move: bool=False, align: str='left', font: tuple[str, int, str]=('Arial', 8, 'normal')) -> None:
  """
  Write text - the string representation of *arg* - at the current turtle position according to *align* ("left", "center" or "right") and with the given font. If *move* is true, the pen is moved to the bottom-right corner of the text. By default, *move* is `False`.
  """
  ...

def poly() -> Generator[None]:
  """
  Record the vertices of a polygon drawn in the `with turtle.poly():` block. The first and last vertices will be connected.
  """
  ...

def begin_poly() -> None:
  """
  Start recording the vertices of a polygon. The current turtle position is the first vertex of the polygon.
  """
  ...

def end_poly() -> None:
  """
  Stop recording the vertices of a polygon. The current turtle position is the last vertex of the polygon. This will be connected with the first vertex.
  """
  ...

def get_poly() -> _PolygonCoords | None:
  """
  Return the last recorded polygon.
  """
  ...

def getscreen() -> TurtleScreen:
  """
  Return the `TurtleScreen` object the turtle is drawing on. TurtleScreen methods can then be called for that object.
  """
  ...

def getturtle() -> Turtle:
  """
  Return the Turtle object itself.
  """
  ...

getpen: getturtle
"""
Declared as `getpen = getturtle`.
"""

def onrelease(fun: Callable[[float, float], object], btn: int=1, add: bool | None=None) -> None:
  """
  Bind *fun* to mouse-button-release events on this turtle. If *fun* is `None`, existing bindings are removed.
  """
  ...

def ondrag(fun: Callable[[float, float], object], btn: int=1, add: bool | None=None) -> None:
  """
  Bind *fun* to mouse-move events on this turtle. If *fun* is `None`, existing bindings are removed.
  """
  ...

def undo() -> None:
  """
  Undo (repeatedly) the last turtle action(s).  Number of available undo actions is determined by the size of the undobuffer.
  """
  ...

turtlesize: shapesize
"""
Declared as `turtlesize = shapesize`.
"""

def clone() -> Turtle:
  """
  Create and return a clone of the turtle. The clone has the same position, heading and turtle properties.
  """
  ...

done: mainloop
"""
Declared as `done = mainloop`.
"""
