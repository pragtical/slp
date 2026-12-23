"""
Wrapper functions for Tcl/Tk.
"""

TclError: _tkinter.TclError
"""
Declared as `TclError = _tkinter.TclError`.
"""

wantobjects: int
"""
Access `tkinter.wantobjects` as a `int` value after importing `tkinter`.
"""

TkVersion: float
"""
Access `tkinter.TkVersion` as a `float` value after importing `tkinter`.
"""

TclVersion: float
"""
Access `tkinter.TclVersion` as a `float` value after importing `tkinter`.
"""

READABLE: _tkinter.READABLE
"""
Declared as `READABLE = _tkinter.READABLE`. Use the symbolic name because values can differ between platforms or releases.
"""

WRITABLE: _tkinter.WRITABLE
"""
Declared as `WRITABLE = _tkinter.WRITABLE`. Use the symbolic name because values can differ between platforms or releases.
"""

EXCEPTION: _tkinter.EXCEPTION
"""
Declared as `EXCEPTION = _tkinter.EXCEPTION`. Use the symbolic name because values can differ between platforms or releases.
"""

class EventType(StrEnum):
  """
  An `enum.StrEnum` enumerating the Tk event types, used as the value of `Event.type`. Its members include, among others, `KeyPress`, `KeyRelease`, `ButtonPress`, `ButtonRelease`, `Motion`, `Enter`, `Leave`, `FocusIn`, `FocusOut`, `Configure`, `Map`, `Unmap`, `Expose`, `Destroy` and `MouseWheel`.
  """

  Activate: str
  """
  Declared as `Activate = '36'`.
  """

  ButtonPress: str
  """
  Declared as `ButtonPress = '4'`.
  """

  Button: ButtonPress
  """
  Declared as `Button = ButtonPress`.
  """

  ButtonRelease: str
  """
  Declared as `ButtonRelease = '5'`.
  """

  Circulate: str
  """
  Declared as `Circulate = '26'`.
  """

  CirculateRequest: str
  """
  Declared as `CirculateRequest = '27'`.
  """

  ClientMessage: str
  """
  Declared as `ClientMessage = '33'`.
  """

  Colormap: str
  """
  Declared as `Colormap = '32'`.
  """

  Configure: str
  """
  Declared as `Configure = '22'`.
  """

  ConfigureRequest: str
  """
  Declared as `ConfigureRequest = '23'`.
  """

  Create: str
  """
  Declared as `Create = '16'`.
  """

  Deactivate: str
  """
  Declared as `Deactivate = '37'`.
  """

  Destroy: str
  """
  Declared as `Destroy = '17'`.
  """

  Enter: str
  """
  Declared as `Enter = '7'`.
  """

  Expose: str
  """
  Declared as `Expose = '12'`.
  """

  FocusIn: str
  """
  Declared as `FocusIn = '9'`.
  """

  FocusOut: str
  """
  Declared as `FocusOut = '10'`.
  """

  GraphicsExpose: str
  """
  Declared as `GraphicsExpose = '13'`.
  """

  Gravity: str
  """
  Declared as `Gravity = '24'`.
  """

  KeyPress: str
  """
  Declared as `KeyPress = '2'`.
  """

  Key: str
  """
  Declared as `Key = '2'`.
  """

  KeyRelease: str
  """
  Declared as `KeyRelease = '3'`.
  """

  Keymap: str
  """
  Declared as `Keymap = '11'`.
  """

  Leave: str
  """
  Declared as `Leave = '8'`.
  """

  Map: str
  """
  Declared as `Map = '19'`.
  """

  MapRequest: str
  """
  Declared as `MapRequest = '20'`.
  """

  Mapping: str
  """
  Declared as `Mapping = '34'`.
  """

  Motion: str
  """
  Declared as `Motion = '6'`.
  """

  MouseWheel: str
  """
  Declared as `MouseWheel = '38'`.
  """

  NoExpose: str
  """
  Declared as `NoExpose = '14'`.
  """

  Property: str
  """
  Declared as `Property = '28'`.
  """

  Reparent: str
  """
  Declared as `Reparent = '21'`.
  """

  ResizeRequest: str
  """
  Declared as `ResizeRequest = '25'`.
  """

  Selection: str
  """
  Declared as `Selection = '31'`.
  """

  SelectionClear: str
  """
  Declared as `SelectionClear = '29'`.
  """

  SelectionRequest: str
  """
  Declared as `SelectionRequest = '30'`.
  """

  Unmap: str
  """
  Declared as `Unmap = '18'`.
  """

  VirtualEvent: str
  """
  Declared as `VirtualEvent = '35'`.
  """

  Visibility: str
  """
  Declared as `Visibility = '15'`.
  """

class EventType(str, Enum):
  """
  An `enum.StrEnum` enumerating the Tk event types, used as the value of `Event.type`. Its members include, among others, `KeyPress`, `KeyRelease`, `ButtonPress`, `ButtonRelease`, `Motion`, `Enter`, `Leave`, `FocusIn`, `FocusOut`, `Configure`, `Map`, `Unmap`, `Expose`, `Destroy` and `MouseWheel`.
  """

  Activate: str
  """
  Declared as `Activate = '36'`.
  """

  ButtonPress: str
  """
  Declared as `ButtonPress = '4'`.
  """

  Button: ButtonPress
  """
  Declared as `Button = ButtonPress`.
  """

  ButtonRelease: str
  """
  Declared as `ButtonRelease = '5'`.
  """

  Circulate: str
  """
  Declared as `Circulate = '26'`.
  """

  CirculateRequest: str
  """
  Declared as `CirculateRequest = '27'`.
  """

  ClientMessage: str
  """
  Declared as `ClientMessage = '33'`.
  """

  Colormap: str
  """
  Declared as `Colormap = '32'`.
  """

  Configure: str
  """
  Declared as `Configure = '22'`.
  """

  ConfigureRequest: str
  """
  Declared as `ConfigureRequest = '23'`.
  """

  Create: str
  """
  Declared as `Create = '16'`.
  """

  Deactivate: str
  """
  Declared as `Deactivate = '37'`.
  """

  Destroy: str
  """
  Declared as `Destroy = '17'`.
  """

  Enter: str
  """
  Declared as `Enter = '7'`.
  """

  Expose: str
  """
  Declared as `Expose = '12'`.
  """

  FocusIn: str
  """
  Declared as `FocusIn = '9'`.
  """

  FocusOut: str
  """
  Declared as `FocusOut = '10'`.
  """

  GraphicsExpose: str
  """
  Declared as `GraphicsExpose = '13'`.
  """

  Gravity: str
  """
  Declared as `Gravity = '24'`.
  """

  KeyPress: str
  """
  Declared as `KeyPress = '2'`.
  """

  Key: KeyPress
  """
  Declared as `Key = KeyPress`.
  """

  KeyRelease: str
  """
  Declared as `KeyRelease = '3'`.
  """

  Keymap: str
  """
  Declared as `Keymap = '11'`.
  """

  Leave: str
  """
  Declared as `Leave = '8'`.
  """

  Map: str
  """
  Declared as `Map = '19'`.
  """

  MapRequest: str
  """
  Declared as `MapRequest = '20'`.
  """

  Mapping: str
  """
  Declared as `Mapping = '34'`.
  """

  Motion: str
  """
  Declared as `Motion = '6'`.
  """

  MouseWheel: str
  """
  Declared as `MouseWheel = '38'`.
  """

  NoExpose: str
  """
  Declared as `NoExpose = '14'`.
  """

  Property: str
  """
  Declared as `Property = '28'`.
  """

  Reparent: str
  """
  Declared as `Reparent = '21'`.
  """

  ResizeRequest: str
  """
  Declared as `ResizeRequest = '25'`.
  """

  Selection: str
  """
  Declared as `Selection = '31'`.
  """

  SelectionClear: str
  """
  Declared as `SelectionClear = '29'`.
  """

  SelectionRequest: str
  """
  Declared as `SelectionRequest = '30'`.
  """

  Unmap: str
  """
  Declared as `Unmap = '18'`.
  """

  VirtualEvent: str
  """
  Declared as `VirtualEvent = '35'`.
  """

  Visibility: str
  """
  Declared as `Visibility = '15'`.
  """

class Event:
  """
  Container for the properties of an event.
  """

  serial: int
  """
  The serial number of the event.
  """

  num: int
  """
  The mouse button that was pressed or released (for button events).
  """

  focus: bool
  """
  Whether the window has the focus (for `Enter` and `Leave` events).
  """

  height: int
  """
  The new height and width of the window (for `Configure` and `Expose` events).
  """

  width: int
  """
  Read `value.width` on a `Event` instance. The annotated type is `int`.
  """

  keycode: int
  """
  The keycode of the key that was pressed or released.
  """

  state: int | str
  """
  The state of the event, as a number (for most events) or a string (for `Visibility` events).
  """

  time: int
  """
  The timestamp of the event, in milliseconds.
  """

  x: int
  """
  The pointer position relative to the widget, in pixels.
  """

  y: int
  """
  Read `value.y` on a `Event` instance. The annotated type is `int`.
  """

  x_root: int
  """
  The pointer position relative to the top-left corner of the screen, in pixels.
  """

  y_root: int
  """
  Read `value.y_root` on a `Event` instance. The annotated type is `int`.
  """

  char: str
  """
  The character typed, as a string (for key events).
  """

  send_event: bool
  """
  `True` if the event was sent by another application.
  """

  keysym: str
  """
  The symbolic name of the key that was pressed or released.
  """

  keysym_num: int
  """
  The numeric value of `keysym`.
  """

  type: EventType
  """
  The `EventType` of the event.
  """

  widget: _W_co
  """
  The widget on which the event occurred.
  """

  delta: int
  """
  The amount the mouse wheel was rotated (for `MouseWheel` events).
  """

  detail: str
  """
  Read `value.detail` on a `Event` instance. The annotated type is `str`.
  """

  user_data: str
  """
  Read `value.user_data` on a `Event` instance. The annotated type is `str`.
  """

def NoDefaultRoot() -> None:
  """
  Inhibit setting of default root window.
  """
  ...

class Variable:
  """
  Class to define value holders for e.g. buttons.
  """

  def set(self, value) -> None:
    """
    Set the variable to VALUE.
    """
    ...

  initialize: set
  """
  Declared as `initialize = set`.
  """

  def get(self) -> Any:
    """
    Return value of variable.
    """
    ...

  def trace_add(self, mode: Literal['array', 'read', 'write', 'unset'], callback: Callable[[str, str, str], object]) -> str:
    """
    Define a trace callback for the variable.
    """
    ...

  def trace_remove(self, mode: Literal['array', 'read', 'write', 'unset'], cbname: str) -> None:
    """
    Delete the trace callback for a variable.
    """
    ...

  def trace_info(self) -> list[tuple[tuple[Literal['array', 'read', 'write', 'unset'], ...], str]]:
    """
    Return all trace callback information.
    """
    ...

  def trace(self, mode, callback) -> str:
    """
    Register *callback* to be called when the variable is accessed according to *mode*. *mode* is one of the strings `'r'`, `'w'` or `'u'`, for read, write or unset. Return the internal name of the registered callback. `trace` is an alias of `!trace_variable`.
    """
    ...

  def trace_variable(self, mode, callback) -> str:
    """
    Define a trace callback for the variable.
    """
    ...

  def trace_vdelete(self, mode, cbname) -> None:
    """
    Delete the trace callback for a variable.
    """
    ...

  def trace_vinfo(self) -> list[Incomplete]:
    """
    Return all trace callback information.
    """
    ...

class StringVar(Variable):
  """
  Value holder for strings variables.
  """

  def set(self, value: str) -> None:
    """
    Set the variable to VALUE.
    """
    ...

  initialize: set
  """
  Declared as `initialize = set`.
  """

  def get(self) -> str:
    """
    Return value of variable as string.
    """
    ...

class IntVar(Variable):
  """
  Value holder for integer variables.
  """

  def set(self, value: int) -> None:
    """
    Set the variable to VALUE.
    """
    ...

  initialize: set
  """
  Declared as `initialize = set`.
  """

  def get(self) -> int:
    """
    Return the value of the variable as an integer.
    """
    ...

class DoubleVar(Variable):
  """
  Value holder for float variables.
  """

  def set(self, value: float) -> None:
    """
    Set the variable to VALUE.
    """
    ...

  initialize: set
  """
  Declared as `initialize = set`.
  """

  def get(self) -> float:
    """
    Return the value of the variable as a float.
    """
    ...

class BooleanVar(Variable):
  """
  Value holder for boolean variables.
  """

  def set(self, value: bool) -> None:
    """
    Set the variable to VALUE.
    """
    ...

  initialize: set
  """
  Declared as `initialize = set`.
  """

  def get(self) -> bool:
    """
    Return the value of the variable as a bool.
    """
    ...

def mainloop(n: int=0) -> None:
  """
  Run the main loop of Tcl.
  """
  ...

getint: int
"""
Declared as `getint = int`.
"""

getdouble: float
"""
Declared as `getdouble = float`.
"""

def getboolean(s) -> bool:
  """
  Convert Tcl object to True or False.
  """
  ...

class Misc:
  """
  Internal class.
  """

  master: Misc | None
  """
  Read `value.master` on a `Misc` instance. Handle `None` before using the value.
  """

  tk: _tkinter.TkappType
  """
  Read `value.tk` on a `Misc` instance. The annotated type is `_tkinter.TkappType`.
  """

  children: dict[str, Widget]
  """
  Read `value.children` on a `Misc` instance. The annotated type is `dict[str, Widget]`.
  """

  def destroy(self) -> None:
    """
    Internal function.
    """
    ...

  def deletecommand(self, name: str) -> None:
    """
    Internal function.
    """
    ...

  def tk_strictMotif(self, boolean=None) -> Any:
    """
    Set Tcl internal variable, whether the look and feel should adhere to Motif.
    """
    ...

  def tk_bisque(self) -> None:
    """
    Change the color scheme to light brown as used in Tk 3.6 and before.
    """
    ...

  def tk_setPalette(self, *args, **kw) -> None:
    """
    Set a new color scheme for all widget elements.
    """
    ...

  def wait_variable(self, name: str | Variable='PY_VAR') -> None:
    """
    Wait until the variable is modified.
    """
    ...

  waitvar: wait_variable
  """
  Declared as `waitvar = wait_variable`.
  """

  def wait_window(self, window: Misc | None=None) -> None:
    """
    Wait until a WIDGET is destroyed.
    """
    ...

  def wait_visibility(self, window: Misc | None=None) -> None:
    """
    Wait until the visibility of a WIDGET changes (e.g. it appears).
    """
    ...

  def setvar(self, name: str='PY_VAR', value: str='1') -> None:
    """
    Set Tcl variable NAME to VALUE.
    """
    ...

  def getvar(self, name: str='PY_VAR') -> Any:
    """
    Return value of Tcl variable NAME.
    """
    ...

  def getint(self, s) -> int:
    """
    Interpret the string *s* as a Tcl integer and return it as an
    """
    ...

  def getdouble(self, s) -> float:
    """
    Interpret the string *s* as a Tcl floating-point number and return it as a `float`. Raise `ValueError` if *s* is not a valid number.
    """
    ...

  def getboolean(self, s) -> bool:
    """
    Return a boolean value for Tcl boolean values true and false given as parameter.
    """
    ...

  def focus_set(self) -> None:
    """
    Direct input focus to this widget.
    """
    ...

  focus: focus_set
  """
  Declared as `focus = focus_set`.
  """

  def focus_force(self) -> None:
    """
    Direct input focus to this widget even if the application does not have the focus. Use with caution!
    """
    ...

  def focus_get(self) -> Misc | None:
    """
    Return the widget which has currently the focus in the application.
    """
    ...

  def focus_displayof(self) -> Misc | None:
    """
    Return the widget which has currently the focus on the display where this widget is located.
    """
    ...

  def focus_lastfor(self) -> Misc | None:
    """
    Return the widget which would have the focus if top level for this widget gets the focus from the window manager.
    """
    ...

  def tk_focusFollowsMouse(self) -> None:
    """
    The widget under mouse will get automatically focus. Can not be disabled easily.
    """
    ...

  def tk_focusNext(self) -> Misc | None:
    """
    Return the next widget in the focus order which follows widget which has currently the focus.
    """
    ...

  def tk_focusPrev(self) -> Misc | None:
    """
    Return previous widget in the focus order. See tk_focusNext for details.
    """
    ...

  def after(self, ms: int | Literal['idle'], func: Callable[_P, object], *args: _P.args, **kwargs: _P.kwargs) -> str:
    """
    Call function once after given time.
    """
    ...

  def after_idle(self, func: Callable[_P, object], *args: _P.args, **kwargs: _P.kwargs) -> str:
    """
    Call FUNC once if the Tcl main loop has no event to process.
    """
    ...

  def after(self, ms: int | Literal['idle'], func: Callable[[Unpack[_Ts]], object], *args: Unpack[_Ts]) -> str:
    """
    Call function once after given time.
    """
    ...

  def after_idle(self, func: Callable[[Unpack[_Ts]], object], *args: Unpack[_Ts]) -> str:
    """
    Call FUNC once if the Tcl main loop has no event to process.
    """
    ...

  def after_cancel(self, id: str) -> None:
    """
    Cancel scheduling of function identified with ID.
    """
    ...

  def after_info(self, id: str | None=None) -> tuple[str, ...]:
    """
    Return information about existing event handlers.
    """
    ...

  def bell(self, displayof: Literal[0] | Misc | None=0) -> None:
    """
    Ring a display's bell.
    """
    ...

  def tk_busy_cget(self, option: Literal['cursor']) -> _Cursor:
    """
    Return the value of busy configuration option.
    """
    ...

  busy_cget: tk_busy_cget
  """
  Declared as `busy_cget = tk_busy_cget`.
  """

  def tk_busy_configure(self, cnf: Any=None, **kw: Any) -> Any:
    """
    Query or modify the busy configuration options.
    """
    ...

  tk_busy_config: tk_busy_configure
  """
  Declared as `tk_busy_config = tk_busy_configure`.
  """

  busy_configure: tk_busy_configure
  """
  Declared as `busy_configure = tk_busy_configure`.
  """

  busy_config: tk_busy_configure
  """
  Declared as `busy_config = tk_busy_configure`.
  """

  def tk_busy_current(self, pattern: str | None=None) -> list[Misc]:
    """
    Return a list of widgets that are currently busy.
    """
    ...

  busy_current: tk_busy_current
  """
  Declared as `busy_current = tk_busy_current`.
  """

  def tk_busy_forget(self) -> None:
    """
    Make this widget no longer busy.
    """
    ...

  busy_forget: tk_busy_forget
  """
  Declared as `busy_forget = tk_busy_forget`.
  """

  def tk_busy_hold(self, **kw: Unpack[_BusyInfo]) -> None:
    """
    Make this widget appear busy.
    """
    ...

  tk_busy: tk_busy_hold
  """
  Declared as `tk_busy = tk_busy_hold`.
  """

  busy_hold: tk_busy_hold
  """
  Declared as `busy_hold = tk_busy_hold`.
  """

  busy: tk_busy_hold
  """
  Declared as `busy = tk_busy_hold`.
  """

  def tk_busy_status(self) -> bool:
    """
    Return True if the widget is busy, False otherwise.
    """
    ...

  busy_status: tk_busy_status
  """
  Declared as `busy_status = tk_busy_status`.
  """

  def clipboard_get(self, *, displayof: Misc=..., type: str=...) -> str:
    """
    Retrieve data from the clipboard on window's display.
    """
    ...

  def clipboard_clear(self, *, displayof: Misc=...) -> None:
    """
    Clear the data in the Tk clipboard.
    """
    ...

  def clipboard_append(self, string: str, *, displayof: Misc=..., format: str=..., type: str=...) -> None:
    """
    Append STRING to the Tk clipboard.
    """
    ...

  def grab_current(self) -> Any:
    """
    Return widget which has currently the grab in this application or None.
    """
    ...

  def grab_release(self) -> None:
    """
    Release grab for this widget if currently set.
    """
    ...

  def grab_set(self) -> None:
    """
    Set grab for this widget.
    """
    ...

  def grab_set_global(self) -> None:
    """
    Set global grab for this widget.
    """
    ...

  def grab_status(self) -> Literal['local', 'global'] | None:
    """
    Return None, "local" or "global" if this widget has no, a local or a global grab.
    """
    ...

  def option_add(self, pattern, value, priority: int | Literal['widgetDefault', 'startupFile', 'userDefault', 'interactive'] | None=None) -> None:
    """
    Set a VALUE (second parameter) for an option PATTERN (first parameter).
    """
    ...

  def option_clear(self) -> None:
    """
    Clear the option database.
    """
    ...

  def option_get(self, name, className) -> Any:
    """
    Return the value for an option NAME for this widget with CLASSNAME.
    """
    ...

  def option_readfile(self, fileName, priority=None) -> None:
    """
    Read file FILENAME into the option database.
    """
    ...

  def selection_clear(self, **kw) -> None:
    """
    Clear the current X selection.
    """
    ...

  def selection_get(self, **kw) -> Any:
    """
    Return the contents of the current X selection.
    """
    ...

  def selection_handle(self, command, **kw) -> None:
    """
    Specify a function COMMAND to call if the X selection owned by this widget is queried by another application.
    """
    ...

  def selection_own(self, **kw) -> None:
    """
    Become owner of X selection.
    """
    ...

  def selection_own_get(self, **kw) -> Any:
    """
    Return owner of X selection.
    """
    ...

  def send(self, interp, cmd, *args) -> Any:
    """
    Send Tcl command CMD to different interpreter INTERP to be executed.
    """
    ...

  def lower(self, belowThis=None) -> None:
    """
    Lower this widget in the stacking order.
    """
    ...

  def tkraise(self, aboveThis=None) -> None:
    """
    Raise this widget in the stacking order.
    """
    ...

  lift: tkraise
  """
  Declared as `lift = tkraise`.
  """

  def info_patchlevel(self) -> _VersionInfoType:
    """
    Returns the exact version of the Tcl library.
    """
    ...

  def winfo_atom(self, name: str, displayof: Literal[0] | Misc | None=0) -> int:
    """
    Return integer which represents atom NAME.
    """
    ...

  def winfo_atomname(self, id: int, displayof: Literal[0] | Misc | None=0) -> str:
    """
    Return name of atom with identifier ID.
    """
    ...

  def winfo_cells(self) -> int:
    """
    Return number of cells in the colormap for this widget.
    """
    ...

  def winfo_children(self) -> list[Widget | Toplevel]:
    """
    Return a list of all widgets which are children of this widget.
    """
    ...

  def winfo_class(self) -> str:
    """
    Return window class name of this widget.
    """
    ...

  def winfo_colormapfull(self) -> bool:
    """
    Return True if at the last color request the colormap was full.
    """
    ...

  def winfo_containing(self, rootX: int, rootY: int, displayof: Literal[0] | Misc | None=0) -> Misc | None:
    """
    Return the widget which is at the root coordinates ROOTX, ROOTY.
    """
    ...

  def winfo_depth(self) -> int:
    """
    Return the number of bits per pixel.
    """
    ...

  def winfo_exists(self) -> bool:
    """
    Return true if this widget exists.
    """
    ...

  def winfo_fpixels(self, number: float | str) -> float:
    """
    Return the number of pixels for the given distance NUMBER (e.g. "3c") as float.
    """
    ...

  def winfo_geometry(self) -> str:
    """
    Return geometry string for this widget in the form "widthxheight+X+Y".
    """
    ...

  def winfo_height(self) -> int:
    """
    Return height of this widget.
    """
    ...

  def winfo_id(self) -> int:
    """
    Return identifier ID for this widget.
    """
    ...

  def winfo_interps(self, displayof: Literal[0] | Misc | None=0) -> tuple[str, ...]:
    """
    Return the name of all Tcl interpreters for this display.
    """
    ...

  def winfo_ismapped(self) -> bool:
    """
    Return true if this widget is mapped.
    """
    ...

  def winfo_manager(self) -> str:
    """
    Return the window manager name for this widget.
    """
    ...

  def winfo_name(self) -> str:
    """
    Return the name of this widget.
    """
    ...

  def winfo_parent(self) -> str:
    """
    Return the name of the parent of this widget.
    """
    ...

  def winfo_pathname(self, id: int, displayof: Literal[0] | Misc | None=0) -> Any:
    """
    Return the pathname of the widget given by ID.
    """
    ...

  def winfo_pixels(self, number: float | str) -> int:
    """
    Rounded integer value of winfo_fpixels.
    """
    ...

  def winfo_pointerx(self) -> int:
    """
    Return the x coordinate of the pointer on the root window.
    """
    ...

  def winfo_pointerxy(self) -> tuple[int, int]:
    """
    Return a tuple of x and y coordinates of the pointer on the root window.
    """
    ...

  def winfo_pointery(self) -> int:
    """
    Return the y coordinate of the pointer on the root window.
    """
    ...

  def winfo_reqheight(self) -> int:
    """
    Return requested height of this widget.
    """
    ...

  def winfo_reqwidth(self) -> int:
    """
    Return requested width of this widget.
    """
    ...

  def winfo_rgb(self, color: str) -> tuple[int, int, int]:
    """
    Return a tuple of integer RGB values in range(65536) for color in this widget.
    """
    ...

  def winfo_rootx(self) -> int:
    """
    Return x coordinate of upper left corner of this widget on the root window.
    """
    ...

  def winfo_rooty(self) -> int:
    """
    Return y coordinate of upper left corner of this widget on the root window.
    """
    ...

  def winfo_screen(self) -> str:
    """
    Return the screen name of this widget.
    """
    ...

  def winfo_screencells(self) -> int:
    """
    Return the number of the cells in the colormap of the screen of this widget.
    """
    ...

  def winfo_screendepth(self) -> int:
    """
    Return the number of bits per pixel of the root window of the screen of this widget.
    """
    ...

  def winfo_screenheight(self) -> int:
    """
    Return the number of pixels of the height of the screen of this widget in pixel.
    """
    ...

  def winfo_screenmmheight(self) -> int:
    """
    Return the number of pixels of the height of the screen of this widget in mm.
    """
    ...

  def winfo_screenmmwidth(self) -> int:
    """
    Return the number of pixels of the width of the screen of this widget in mm.
    """
    ...

  def winfo_screenvisual(self) -> str:
    """
    Return one of the strings directcolor, grayscale, pseudocolor, staticcolor, staticgray, or truecolor for the default colormodel of this screen.
    """
    ...

  def winfo_screenwidth(self) -> int:
    """
    Return the number of pixels of the width of the screen of this widget in pixel.
    """
    ...

  def winfo_server(self) -> str:
    """
    Return information of the X-Server of the screen of this widget in the form "XmajorRminor vendor vendorVersion".
    """
    ...

  def winfo_toplevel(self) -> Tk | Toplevel:
    """
    Return the toplevel widget of this widget.
    """
    ...

  def winfo_viewable(self) -> bool:
    """
    Return true if the widget and all its higher ancestors are mapped.
    """
    ...

  def winfo_visual(self) -> str:
    """
    Return one of the strings directcolor, grayscale, pseudocolor, staticcolor, staticgray, or truecolor for the colormodel of this widget.
    """
    ...

  def winfo_visualid(self) -> str:
    """
    Return the X identifier for the visual for this widget.
    """
    ...

  def winfo_visualsavailable(self, includeids: bool=False) -> list[tuple[str, int]]:
    """
    Return a list of all visuals available for the screen of this widget.
    """
    ...

  def winfo_vrootheight(self) -> int:
    """
    Return the height of the virtual root window associated with this widget in pixels. If there is no virtual root window return the height of the screen.
    """
    ...

  def winfo_vrootwidth(self) -> int:
    """
    Return the width of the virtual root window associated with this widget in pixel. If there is no virtual root window return the width of the screen.
    """
    ...

  def winfo_vrootx(self) -> int:
    """
    Return the x offset of the virtual root relative to the root window of the screen of this widget.
    """
    ...

  def winfo_vrooty(self) -> int:
    """
    Return the y offset of the virtual root relative to the root window of the screen of this widget.
    """
    ...

  def winfo_width(self) -> int:
    """
    Return the width of this widget.
    """
    ...

  def winfo_x(self) -> int:
    """
    Return the x coordinate of the upper left corner of this widget in the parent.
    """
    ...

  def winfo_y(self) -> int:
    """
    Return the y coordinate of the upper left corner of this widget in the parent.
    """
    ...

  def update(self) -> None:
    """
    Enter event loop until all pending events have been processed by Tcl.
    """
    ...

  def update_idletasks(self) -> None:
    """
    Enter event loop until all idle callbacks have been called. This will update the display of windows but not process events caused by the user.
    """
    ...

  def bindtags(self, tagList: None=None) -> tuple[str, ...]:
    """
    Set or get the list of bindtags for this widget.
    """
    ...

  def bindtags(self, tagList: list[str] | tuple[str, ...]) -> None:
    """
    Set or get the list of bindtags for this widget.
    """
    ...

  def bind(self, sequence: str | None=None, func: Callable[[Event[Misc]], object] | None=None, add: Literal['', '+'] | bool | None=None) -> str:
    """
    Bind to this widget at event SEQUENCE a call to function FUNC.
    """
    ...

  def bind(self, sequence: str | None, func: str, add: Literal['', '+'] | bool | None=None) -> None:
    """
    Bind to this widget at event SEQUENCE a call to function FUNC.
    """
    ...

  def bind(self, *, func: str, add: Literal['', '+'] | bool | None=None) -> None:
    """
    Bind to this widget at event SEQUENCE a call to function FUNC.
    """
    ...

  def bind_all(self, sequence: str | None=None, func: Callable[[Event[Misc]], object] | None=None, add: Literal['', '+'] | bool | None=None) -> str:
    """
    Bind to all widgets at an event SEQUENCE a call to function FUNC. An additional boolean parameter ADD specifies whether FUNC will be called additionally to the other bound function or whether it will replace the previous function. See bind for the return value.
    """
    ...

  def bind_all(self, sequence: str | None, func: str, add: Literal['', '+'] | bool | None=None) -> None:
    """
    Bind to all widgets at an event SEQUENCE a call to function FUNC. An additional boolean parameter ADD specifies whether FUNC will be called additionally to the other bound function or whether it will replace the previous function. See bind for the return value.
    """
    ...

  def bind_all(self, *, func: str, add: Literal['', '+'] | bool | None=None) -> None:
    """
    Bind to all widgets at an event SEQUENCE a call to function FUNC. An additional boolean parameter ADD specifies whether FUNC will be called additionally to the other bound function or whether it will replace the previous function. See bind for the return value.
    """
    ...

  def bind_class(self, className: str, sequence: str | None=None, func: Callable[[Event[Misc]], object] | None=None, add: Literal['', '+'] | bool | None=None) -> str:
    """
    Bind to widgets with bindtag CLASSNAME at event SEQUENCE a call of function FUNC. An additional boolean parameter ADD specifies whether FUNC will be called additionally to the other bound function or whether it will replace the previous function. See bind for the return value.
    """
    ...

  def bind_class(self, className: str, sequence: str | None, func: str, add: Literal['', '+'] | bool | None=None) -> None:
    """
    Bind to widgets with bindtag CLASSNAME at event SEQUENCE a call of function FUNC. An additional boolean parameter ADD specifies whether FUNC will be called additionally to the other bound function or whether it will replace the previous function. See bind for the return value.
    """
    ...

  def bind_class(self, className: str, *, func: str, add: Literal['', '+'] | bool | None=None) -> None:
    """
    Bind to widgets with bindtag CLASSNAME at event SEQUENCE a call of function FUNC. An additional boolean parameter ADD specifies whether FUNC will be called additionally to the other bound function or whether it will replace the previous function. See bind for the return value.
    """
    ...

  def unbind(self, sequence: str, funcid: str | None=None) -> None:
    """
    Unbind for this widget the event SEQUENCE.
    """
    ...

  def unbind_all(self, sequence: str) -> None:
    """
    Unbind for all widgets for event SEQUENCE all functions.
    """
    ...

  def unbind_class(self, className: str, sequence: str) -> None:
    """
    Unbind for all widgets with bindtag CLASSNAME for event SEQUENCE all functions.
    """
    ...

  def mainloop(self, n: int=0) -> None:
    """
    Call the mainloop of Tk.
    """
    ...

  def quit(self) -> None:
    """
    Quit the Tcl interpreter. All widgets will be destroyed.
    """
    ...

  def nametowidget(self, name: str | Misc | _tkinter.Tcl_Obj) -> Any:
    """
    Return the Tkinter instance of a widget identified by its Tcl name NAME.
    """
    ...

  def register(self, func: Callable[..., object], subst: Callable[..., Sequence[Any]] | None=None, needcleanup: int=1) -> str:
    """
    Register the Python callable *func* as a Tcl command and return the name of the new command as a string. Whenever Tcl invokes that command, *func* is called; if *subst* is given, it is applied to the command's arguments first. This is the mechanism used internally to turn Python callbacks into the command names passed to Tk options such as *command*. Unless *needcleanup* is false, the command is deleted automatically when the widget is destroyed.
    """
    ...

  def keys(self) -> list[str]:
    """
    Return a list of all option names of this widget.
    """
    ...

  def pack_propagate(self, flag: bool) -> bool | None:
    """
    Set or get the status for propagation of geometry information.
    """
    ...

  def pack_propagate(self) -> None:
    """
    Set or get the status for propagation of geometry information.
    """
    ...

  propagate: pack_propagate
  """
  Declared as `propagate = pack_propagate`.
  """

  def grid_anchor(self, anchor: Literal['nw', 'n', 'ne', 'w', 'center', 'e', 'sw', 's', 'se'] | None=None) -> None:
    """
    The anchor value controls how to place the grid within the container widget when no row/column has any weight.
    """
    ...

  anchor: grid_anchor
  """
  Declared as `anchor = grid_anchor`.
  """

  def grid_bbox(self, column: None=None, row: None=None, col2: None=None, row2: None=None) -> tuple[int, int, int, int] | None:
    """
    Return a tuple of integer coordinates for the bounding box of this widget controlled by the geometry manager grid.
    """
    ...

  def grid_bbox(self, column: int, row: int, col2: None=None, row2: None=None) -> tuple[int, int, int, int] | None:
    """
    Return a tuple of integer coordinates for the bounding box of this widget controlled by the geometry manager grid.
    """
    ...

  def grid_bbox(self, column: int, row: int, col2: int, row2: int) -> tuple[int, int, int, int] | None:
    """
    Return a tuple of integer coordinates for the bounding box of this widget controlled by the geometry manager grid.
    """
    ...

  bbox: grid_bbox
  """
  Declared as `bbox = grid_bbox`.
  """

  def grid_columnconfigure(self, index: int | str | list[int] | tuple[int, ...], cnf: _GridIndexInfo={}, *, minsize: float | str=..., pad: float | str=..., uniform: str=..., weight: int=...) -> _GridIndexInfo | MaybeNone:
    """
    Configure column INDEX of a grid.
    """
    ...

  def grid_rowconfigure(self, index: int | str | list[int] | tuple[int, ...], cnf: _GridIndexInfo={}, *, minsize: float | str=..., pad: float | str=..., uniform: str=..., weight: int=...) -> _GridIndexInfo | MaybeNone:
    """
    Configure row INDEX of a grid.
    """
    ...

  columnconfigure: grid_columnconfigure
  """
  Declared as `columnconfigure = grid_columnconfigure`.
  """

  rowconfigure: grid_rowconfigure
  """
  Declared as `rowconfigure = grid_rowconfigure`.
  """

  def grid_location(self, x: float | str, y: float | str) -> tuple[int, int]:
    """
    Return a tuple of column and row which identify the cell at which the pixel at position X and Y inside the container widget is located.
    """
    ...

  def grid_propagate(self, flag: bool) -> None:
    """
    Set or get the status for propagation of geometry information.
    """
    ...

  def grid_propagate(self) -> bool:
    """
    Set or get the status for propagation of geometry information.
    """
    ...

  def grid_size(self) -> tuple[int, int]:
    """
    Return a tuple of the number of column and rows in the grid.
    """
    ...

  size: grid_size
  """
  Declared as `size = grid_size`.
  """

  def pack_slaves(self) -> list[Widget]:
    """
    Returns a list of all of the content widgets in the packing order for this container.
    """
    ...

  def grid_slaves(self, row: int | None=None, column: int | None=None) -> list[Widget]:
    """
    Returns a list of the content widgets.
    """
    ...

  def place_slaves(self) -> list[Widget]:
    """
    Returns a list of all the content widgets for which this widget is the container.
    """
    ...

  slaves: pack_slaves
  """
  Declared as `slaves = pack_slaves`.
  """

  def pack_content(self) -> list[Widget]:
    """
    Return widgets managed by this container’s selected geometry manager. Use the matching layout method when changing their placement.
    """
    ...

  def grid_content(self, row: int | None=None, column: int | None=None) -> list[Widget]:
    """
    Return widgets managed by this container’s selected geometry manager. Use the matching layout method when changing their placement.
    """
    ...

  def place_content(self) -> list[Widget]:
    """
    Return widgets managed by this container’s selected geometry manager. Use the matching layout method when changing their placement.
    """
    ...

  content: pack_content
  """
  Declared as `content = pack_content`.
  """

  def event_add(self, virtual: str, *sequences: str) -> None:
    """
    Bind a virtual event VIRTUAL (of the form <<Name>>) to an event SEQUENCE such that the virtual event is triggered whenever SEQUENCE occurs.
    """
    ...

  def event_delete(self, virtual: str, *sequences: str) -> None:
    """
    Unbind a virtual event VIRTUAL from SEQUENCE.
    """
    ...

  def event_generate(self, sequence: str, *, above: Misc | int=..., borderwidth: float | str=..., button: int=..., count: int=..., data: Any=..., delta: int=..., detail: str=..., focus: bool=..., height: float | str=..., keycode: int=..., keysym: str=..., mode: str=..., override: bool=..., place: Literal['PlaceOnTop', 'PlaceOnBottom']=..., root: Misc | int=..., rootx: float | str=..., rooty: float | str=..., sendevent: bool=..., serial: int=..., state: int | str=..., subwindow: Misc | int=..., time: int=..., warp: bool=..., width: float | str=..., when: Literal['now', 'tail', 'head', 'mark']=..., x: float | str=..., y: float | str=...) -> None:
    """
    Generate an event SEQUENCE. Additional keyword arguments specify parameter of the event (e.g. x, y, rootx, rooty).
    """
    ...

  def event_info(self, virtual: str | None=None) -> tuple[str, ...]:
    """
    Return a list of all virtual events or the information about the SEQUENCE bound to the virtual event VIRTUAL.
    """
    ...

  def image_names(self) -> tuple[str, ...]:
    """
    Return a list of all existing image names.
    """
    ...

  def image_types(self) -> tuple[str, ...]:
    """
    Return a list of all available image types (e.g. photo bitmap).
    """
    ...

  def cget(self, key: str) -> Any:
    """
    Return the current value of the configuration option.
    """
    ...

  def configure(self, cnf: Any=None) -> Any:
    """
    Query or modify the configuration options of the widget.
    """
    ...

  config: configure
  """
  Declared as `config = configure`.
  """

class CallWrapper:
  """
  Internal class. Stores function to call when some user defined Tcl function is called e.g. after an event occurred.
  """

  func: Incomplete
  """
  Read `value.func` on a `CallWrapper` instance. The annotated type is `Incomplete`.
  """

  subst: Incomplete
  """
  Read `value.subst` on a `CallWrapper` instance. The annotated type is `Incomplete`.
  """

  widget: Incomplete
  """
  Read `value.widget` on a `CallWrapper` instance. The annotated type is `Incomplete`.
  """

class XView:
  """
  Mix-in class for querying and changing the horizontal position of a widget's window.
  """

  def xview(self) -> tuple[float, float]:
    """
    Query and change the horizontal position of the view.
    """
    ...

  def xview(self, *args) -> None:
    """
    Query and change the horizontal position of the view.
    """
    ...

  def xview_moveto(self, fraction: float) -> None:
    """
    Adjusts the view in the window so that FRACTION of the total width of the canvas is off-screen to the left.
    """
    ...

  def xview_scroll(self, number: int, what: Literal['units', 'pages']) -> None:
    """
    Shift the x-view according to NUMBER which is measured in "units" or "pages" (WHAT).
    """
    ...

  def xview_scroll(self, number: float | str, what: Literal['pixels']) -> None:
    """
    Shift the x-view according to NUMBER which is measured in "units" or "pages" (WHAT).
    """
    ...

class YView:
  """
  Mix-in class for querying and changing the vertical position of a widget's window.
  """

  def yview(self) -> tuple[float, float]:
    """
    Query and change the vertical position of the view.
    """
    ...

  def yview(self, *args) -> None:
    """
    Query and change the vertical position of the view.
    """
    ...

  def yview_moveto(self, fraction: float) -> None:
    """
    Adjusts the view in the window so that FRACTION of the total height of the canvas is off-screen to the top.
    """
    ...

  def yview_scroll(self, number: int, what: Literal['units', 'pages']) -> None:
    """
    Shift the y-view according to NUMBER which is measured in "units" or "pages" (WHAT).
    """
    ...

  def yview_scroll(self, number: float | str, what: Literal['pixels']) -> None:
    """
    Shift the y-view according to NUMBER which is measured in "units" or "pages" (WHAT).
    """
    ...

class Wm:
  """
  Provides functions for the communication with the window manager.
  """

  def wm_aspect(self, minNumer: int, minDenom: int, maxNumer: int, maxDenom: int) -> None:
    """
    Instruct the window manager to set the aspect ratio (width/height) of this widget to be between MINNUMER/MINDENOM and MAXNUMER/MAXDENOM. Return a tuple of the actual values if no argument is given.
    """
    ...

  def wm_aspect(self, minNumer: None=None, minDenom: None=None, maxNumer: None=None, maxDenom: None=None) -> tuple[int, int, int, int] | None:
    """
    Instruct the window manager to set the aspect ratio (width/height) of this widget to be between MINNUMER/MINDENOM and MAXNUMER/MAXDENOM. Return a tuple of the actual values if no argument is given.
    """
    ...

  aspect: wm_aspect
  """
  Declared as `aspect = wm_aspect`.
  """

  def wm_attributes(self, *, return_python_dict: Literal[False]=False) -> tuple[Any, ...]:
    """
    Return or sets platform specific attributes.
    """
    ...

  def wm_attributes(self, *, return_python_dict: Literal[True]) -> _WmAttributes:
    """
    Return or sets platform specific attributes.
    """
    ...

  def wm_attributes(self) -> tuple[Any, ...]:
    """
    Return or sets platform specific attributes.
    """
    ...

  def wm_attributes(self, option: Literal['-alpha'], /) -> float:
    """
    Return or sets platform specific attributes.
    """
    ...

  def wm_attributes(self, option: Literal['-fullscreen'], /) -> bool:
    """
    Return or sets platform specific attributes.
    """
    ...

  def wm_attributes(self, option: Literal['-topmost'], /) -> bool:
    """
    Return or sets platform specific attributes.
    """
    ...

  def wm_attributes(self, option: Literal['-modified'], /) -> bool:
    """
    Return or sets platform specific attributes.
    """
    ...

  def wm_attributes(self, option: Literal['-notify'], /) -> bool:
    """
    Return or sets platform specific attributes.
    """
    ...

  def wm_attributes(self, option: Literal['-titlepath'], /) -> str:
    """
    Return or sets platform specific attributes.
    """
    ...

  def wm_attributes(self, option: Literal['-transparent'], /) -> bool:
    """
    Return or sets platform specific attributes.
    """
    ...

  def wm_attributes(self, option: Literal['-type'], /) -> str:
    """
    Return or sets platform specific attributes.
    """
    ...

  def wm_attributes(self, option: Literal['-transparentcolor'], /) -> str:
    """
    Return or sets platform specific attributes.
    """
    ...

  def wm_attributes(self, option: Literal['-disabled'], /) -> bool:
    """
    Return or sets platform specific attributes.
    """
    ...

  def wm_attributes(self, option: Literal['-toolwindow'], /) -> bool:
    """
    Return or sets platform specific attributes.
    """
    ...

  def wm_attributes(self, option: Literal['-zoomed'], /) -> bool:
    """
    Return or sets platform specific attributes.
    """
    ...

  def wm_attributes(self, option: Literal['alpha'], /) -> float:
    """
    Return or sets platform specific attributes.
    """
    ...

  def wm_attributes(self, option: Literal['fullscreen'], /) -> bool:
    """
    Return or sets platform specific attributes.
    """
    ...

  def wm_attributes(self, option: Literal['topmost'], /) -> bool:
    """
    Return or sets platform specific attributes.
    """
    ...

  def wm_attributes(self, option: Literal['modified'], /) -> bool:
    """
    Return or sets platform specific attributes.
    """
    ...

  def wm_attributes(self, option: Literal['notify'], /) -> bool:
    """
    Return or sets platform specific attributes.
    """
    ...

  def wm_attributes(self, option: Literal['titlepath'], /) -> str:
    """
    Return or sets platform specific attributes.
    """
    ...

  def wm_attributes(self, option: Literal['transparent'], /) -> bool:
    """
    Return or sets platform specific attributes.
    """
    ...

  def wm_attributes(self, option: Literal['type'], /) -> str:
    """
    Return or sets platform specific attributes.
    """
    ...

  def wm_attributes(self, option: Literal['transparentcolor'], /) -> str:
    """
    Return or sets platform specific attributes.
    """
    ...

  def wm_attributes(self, option: Literal['disabled'], /) -> bool:
    """
    Return or sets platform specific attributes.
    """
    ...

  def wm_attributes(self, option: Literal['toolwindow'], /) -> bool:
    """
    Return or sets platform specific attributes.
    """
    ...

  def wm_attributes(self, option: Literal['zoomed'], /) -> bool:
    """
    Return or sets platform specific attributes.
    """
    ...

  def wm_attributes(self, option: str, /) -> Any:
    """
    Return or sets platform specific attributes.
    """
    ...

  def wm_attributes(self, option: Literal['-alpha'], value: float, /) -> Literal['']:
    """
    Return or sets platform specific attributes.
    """
    ...

  def wm_attributes(self, option: Literal['-fullscreen'], value: bool, /) -> Literal['']:
    """
    Return or sets platform specific attributes.
    """
    ...

  def wm_attributes(self, option: Literal['-topmost'], value: bool, /) -> Literal['']:
    """
    Return or sets platform specific attributes.
    """
    ...

  def wm_attributes(self, option: Literal['-modified'], value: bool, /) -> Literal['']:
    """
    Return or sets platform specific attributes.
    """
    ...

  def wm_attributes(self, option: Literal['-notify'], value: bool, /) -> Literal['']:
    """
    Return or sets platform specific attributes.
    """
    ...

  def wm_attributes(self, option: Literal['-titlepath'], value: str, /) -> Literal['']:
    """
    Return or sets platform specific attributes.
    """
    ...

  def wm_attributes(self, option: Literal['-transparent'], value: bool, /) -> Literal['']:
    """
    Return or sets platform specific attributes.
    """
    ...

  def wm_attributes(self, option: Literal['-transparentcolor'], value: str, /) -> Literal['']:
    """
    Return or sets platform specific attributes.
    """
    ...

  def wm_attributes(self, option: Literal['-disabled'], value: bool, /) -> Literal['']:
    """
    Return or sets platform specific attributes.
    """
    ...

  def wm_attributes(self, option: Literal['-toolwindow'], value: bool, /) -> Literal['']:
    """
    Return or sets platform specific attributes.
    """
    ...

  def wm_attributes(self, option: Literal['-zoomed'], value: bool, /) -> Literal['']:
    """
    Return or sets platform specific attributes.
    """
    ...

  def wm_attributes(self, option: Literal['-type'], value: str, /) -> Literal['']:
    """
    Return or sets platform specific attributes.
    """
    ...

  def wm_attributes(self, option: str, value, /, *__other_option_value_pairs: Any) -> Literal['']:
    """
    Return or sets platform specific attributes.
    """
    ...

  def wm_attributes(self, *, alpha: float=..., fullscreen: bool=..., modified: bool=..., notify: bool=..., titlepath: str=..., topmost: bool=..., transparent: bool=...) -> None:
    """
    Return or sets platform specific attributes.
    """
    ...

  def wm_attributes(self, *, alpha: float=..., transparentcolor: str=..., disabled: bool=..., fullscreen: bool=..., toolwindow: bool=..., topmost: bool=...) -> None:
    """
    Return or sets platform specific attributes.
    """
    ...

  def wm_attributes(self, *, alpha: float=..., topmost: bool=..., zoomed: bool=..., fullscreen: bool=..., type: str=...) -> None:
    """
    Return or sets platform specific attributes.
    """
    ...

  attributes: wm_attributes
  """
  Declared as `attributes = wm_attributes`.
  """

  def wm_client(self, name: str | None=None) -> str:
    """
    Store NAME in WM_CLIENT_MACHINE property of this widget. Return current value.
    """
    ...

  client: wm_client
  """
  Declared as `client = wm_client`.
  """

  def wm_colormapwindows(self) -> list[Misc]:
    """
    Store list of window names (WLIST) into WM_COLORMAPWINDOWS property of this widget. This list contains windows whose colormaps differ from their parents. Return current list of widgets if WLIST is empty.
    """
    ...

  def wm_colormapwindows(self, wlist: list[Misc] | tuple[Misc, ...], /) -> None:
    """
    Store list of window names (WLIST) into WM_COLORMAPWINDOWS property of this widget. This list contains windows whose colormaps differ from their parents. Return current list of widgets if WLIST is empty.
    """
    ...

  def wm_colormapwindows(self, first_wlist_item: Misc, /, *other_wlist_items: Misc) -> None:
    """
    Store list of window names (WLIST) into WM_COLORMAPWINDOWS property of this widget. This list contains windows whose colormaps differ from their parents. Return current list of widgets if WLIST is empty.
    """
    ...

  colormapwindows: wm_colormapwindows
  """
  Declared as `colormapwindows = wm_colormapwindows`.
  """

  def wm_command(self, value: str | None=None) -> str:
    """
    Store VALUE in WM_COMMAND property. It is the command which shall be used to invoke the application. Return current command if VALUE is None.
    """
    ...

  command: wm_command
  """
  Declared as `command = wm_command`.
  """

  def wm_deiconify(self) -> None:
    """
    Deiconify this widget. If it was never mapped it will not be mapped. On Windows it will raise this widget and give it the focus.
    """
    ...

  deiconify: wm_deiconify
  """
  Declared as `deiconify = wm_deiconify`.
  """

  def wm_focusmodel(self, model: Literal['active', 'passive'] | None=None) -> Literal['active', 'passive', '']:
    """
    Set focus model to MODEL. "active" means that this widget will claim the focus itself, "passive" means that the window manager shall give the focus. Return current focus model if MODEL is None.
    """
    ...

  focusmodel: wm_focusmodel
  """
  Declared as `focusmodel = wm_focusmodel`.
  """

  def wm_forget(self, window: Wm) -> None:
    """
    The window will be unmapped from the screen and will no longer be managed by wm. toplevel windows will be treated like frame windows once they are no longer managed by wm, however, the menu option configuration will be remembered and the menus will return once the widget is managed again.
    """
    ...

  forget: wm_forget
  """
  Declared as `forget = wm_forget`.
  """

  def wm_frame(self) -> str:
    """
    Return identifier for decorative frame of this widget if present.
    """
    ...

  frame: wm_frame
  """
  Declared as `frame = wm_frame`.
  """

  def wm_geometry(self, newGeometry: None=None) -> str:
    """
    Set geometry to NEWGEOMETRY of the form =widthxheight+x+y. Return current value if None is given.
    """
    ...

  def wm_geometry(self, newGeometry: str) -> None:
    """
    Set geometry to NEWGEOMETRY of the form =widthxheight+x+y. Return current value if None is given.
    """
    ...

  geometry: wm_geometry
  """
  Declared as `geometry = wm_geometry`.
  """

  def wm_grid(self, baseWidth=None, baseHeight=None, widthInc=None, heightInc=None) -> Any:
    """
    Instruct the window manager that this widget shall only be resized on grid boundaries. WIDTHINC and HEIGHTINC are the width and height of a grid unit in pixels. BASEWIDTH and BASEHEIGHT are the number of grid units requested in Tk_GeometryRequest.
    """
    ...

  grid: wm_grid
  """
  Declared as `grid = wm_grid`.
  """

  def wm_group(self, pathName=None) -> Any:
    """
    Set the group leader widgets for related widgets to PATHNAME. Return the group leader of this widget if None is given.
    """
    ...

  group: wm_group
  """
  Declared as `group = wm_group`.
  """

  def wm_iconbitmap(self, bitmap=None, default=None) -> Any:
    """
    Set bitmap for the iconified widget to BITMAP. Return the bitmap if None is given.
    """
    ...

  iconbitmap: wm_iconbitmap
  """
  Declared as `iconbitmap = wm_iconbitmap`.
  """

  def wm_iconify(self) -> None:
    """
    Display widget as icon.
    """
    ...

  iconify: wm_iconify
  """
  Declared as `iconify = wm_iconify`.
  """

  def wm_iconmask(self, bitmap=None) -> Any:
    """
    Set mask for the icon bitmap of this widget. Return the mask if None is given.
    """
    ...

  iconmask: wm_iconmask
  """
  Declared as `iconmask = wm_iconmask`.
  """

  def wm_iconname(self, newName=None) -> str:
    """
    Set the name of the icon for this widget. Return the name if None is given.
    """
    ...

  iconname: wm_iconname
  """
  Declared as `iconname = wm_iconname`.
  """

  def wm_iconphoto(self, default: bool, image1: _PhotoImageLike | str, /, *args: _PhotoImageLike | str) -> None:
    """
    Sets the titlebar icon for this window based on the named photo images passed through args. If default is True, this is applied to all future created toplevels as well.
    """
    ...

  iconphoto: wm_iconphoto
  """
  Declared as `iconphoto = wm_iconphoto`.
  """

  def wm_iconposition(self, x: int | None=None, y: int | None=None) -> tuple[int, int] | None:
    """
    Set the position of the icon of this widget to X and Y. Return a tuple of the current values of X and Y if None is given.
    """
    ...

  iconposition: wm_iconposition
  """
  Declared as `iconposition = wm_iconposition`.
  """

  def wm_iconwindow(self, pathName=None) -> Any:
    """
    Set widget PATHNAME to be displayed instead of icon. Return the current value if None is given.
    """
    ...

  iconwindow: wm_iconwindow
  """
  Declared as `iconwindow = wm_iconwindow`.
  """

  def wm_manage(self, widget) -> None:
    """
    The widget specified will become a stand alone top-level window. The window will be decorated with the window managers title bar, etc.
    """
    ...

  manage: wm_manage
  """
  Declared as `manage = wm_manage`.
  """

  def wm_maxsize(self, width: None=None, height: None=None) -> tuple[int, int]:
    """
    Set max WIDTH and HEIGHT for this widget. If the window is gridded the values are given in grid units. Return the current values if None is given.
    """
    ...

  def wm_maxsize(self, width: int, height: int) -> None:
    """
    Set max WIDTH and HEIGHT for this widget. If the window is gridded the values are given in grid units. Return the current values if None is given.
    """
    ...

  maxsize: wm_maxsize
  """
  Declared as `maxsize = wm_maxsize`.
  """

  def wm_minsize(self, width: None=None, height: None=None) -> tuple[int, int]:
    """
    Set min WIDTH and HEIGHT for this widget. If the window is gridded the values are given in grid units. Return the current values if None is given.
    """
    ...

  def wm_minsize(self, width: int, height: int) -> None:
    """
    Set min WIDTH and HEIGHT for this widget. If the window is gridded the values are given in grid units. Return the current values if None is given.
    """
    ...

  minsize: wm_minsize
  """
  Declared as `minsize = wm_minsize`.
  """

  def wm_overrideredirect(self, boolean: None=None) -> bool | None:
    """
    Instruct the window manager to ignore this widget if BOOLEAN is given with 1. Return the current value if None is given.
    """
    ...

  def wm_overrideredirect(self, boolean: bool) -> None:
    """
    Instruct the window manager to ignore this widget if BOOLEAN is given with 1. Return the current value if None is given.
    """
    ...

  overrideredirect: wm_overrideredirect
  """
  Declared as `overrideredirect = wm_overrideredirect`.
  """

  def wm_positionfrom(self, who: Literal['program', 'user'] | None=None) -> Literal['', 'program', 'user']:
    """
    Instruct the window manager that the position of this widget shall be defined by the user if WHO is "user", and by its own policy if WHO is "program".
    """
    ...

  positionfrom: wm_positionfrom
  """
  Declared as `positionfrom = wm_positionfrom`.
  """

  def wm_protocol(self, name: str, func: Callable[[], object] | str) -> None:
    """
    Bind function FUNC to command NAME for this widget. Return the function bound to NAME if None is given. NAME could be e.g. "WM_SAVE_YOURSELF" or "WM_DELETE_WINDOW".
    """
    ...

  def wm_protocol(self, name: str, func: None=None) -> str:
    """
    Bind function FUNC to command NAME for this widget. Return the function bound to NAME if None is given. NAME could be e.g. "WM_SAVE_YOURSELF" or "WM_DELETE_WINDOW".
    """
    ...

  def wm_protocol(self, name: None=None, func: None=None) -> tuple[str, ...]:
    """
    Bind function FUNC to command NAME for this widget. Return the function bound to NAME if None is given. NAME could be e.g. "WM_SAVE_YOURSELF" or "WM_DELETE_WINDOW".
    """
    ...

  protocol: wm_protocol
  """
  Declared as `protocol = wm_protocol`.
  """

  def wm_resizable(self, width: None=None, height: None=None) -> tuple[bool, bool]:
    """
    Instruct the window manager whether this width can be resized in WIDTH or HEIGHT. Both values are boolean values.
    """
    ...

  def wm_resizable(self, width: bool, height: bool) -> None:
    """
    Instruct the window manager whether this width can be resized in WIDTH or HEIGHT. Both values are boolean values.
    """
    ...

  resizable: wm_resizable
  """
  Declared as `resizable = wm_resizable`.
  """

  def wm_sizefrom(self, who: Literal['program', 'user'] | None=None) -> Literal['', 'program', 'user']:
    """
    Instruct the window manager that the size of this widget shall be defined by the user if WHO is "user", and by its own policy if WHO is "program".
    """
    ...

  sizefrom: wm_sizefrom
  """
  Declared as `sizefrom = wm_sizefrom`.
  """

  def wm_state(self, newstate: None=None) -> str:
    """
    Query or set the state of this widget as one of normal, icon, iconic (see wm_iconwindow), withdrawn, or zoomed (Windows only).
    """
    ...

  def wm_state(self, newstate: str) -> None:
    """
    Query or set the state of this widget as one of normal, icon, iconic (see wm_iconwindow), withdrawn, or zoomed (Windows only).
    """
    ...

  state: wm_state
  """
  Declared as `state = wm_state`.
  """

  def wm_title(self, string: None=None) -> str:
    """
    Set the title of this widget.
    """
    ...

  def wm_title(self, string: str) -> None:
    """
    Set the title of this widget.
    """
    ...

  title: wm_title
  """
  Declared as `title = wm_title`.
  """

  def wm_transient(self, master: None=None) -> _tkinter.Tcl_Obj:
    """
    Instruct the window manager that this widget is transient with regard to widget MASTER.
    """
    ...

  def wm_transient(self, master: Wm | _tkinter.Tcl_Obj) -> None:
    """
    Instruct the window manager that this widget is transient with regard to widget MASTER.
    """
    ...

  transient: wm_transient
  """
  Declared as `transient = wm_transient`.
  """

  def wm_withdraw(self) -> None:
    """
    Withdraw this widget from the screen such that it is unmapped and forgotten by the window manager. Re-draw it with wm_deiconify.
    """
    ...

  withdraw: wm_withdraw
  """
  Declared as `withdraw = wm_withdraw`.
  """

class Tk(Misc, Wm):
  """
  Toplevel widget of Tk which represents mostly the main window of an application. It has an associated Tcl interpreter.
  """

  master: None
  """
  The widget object that contains this widget. For `Tk`, the `!master` is `None` because it is the main window. The terms *master* and *parent* are similar and sometimes used interchangeably as argument names; however, calling
  """

  def configure(self, cnf: dict[str, Any] | None=None, *, background: str=..., bd: float | str=..., bg: str=..., border: float | str=..., borderwidth: float | str=..., cursor: _Cursor=..., height: float | str=..., highlightbackground: str=..., highlightcolor: str=..., highlightthickness: float | str=..., menu: Menu=..., padx: float | str=..., pady: float | str=..., relief: Literal['raised', 'sunken', 'flat', 'ridge', 'solid', 'groove']=..., takefocus: bool | Literal[0, 1, ''] | Callable[[str], bool | None]=..., width: float | str=...) -> dict[str, tuple[str, str, str, Any, Any]] | None:
    """
    Query or modify the configuration options of the widget.
    """
    ...

  def configure(self, cnf: str) -> tuple[str, str, str, Any, Any]:
    """
    Query a single `Tk` option by name. The returned tuple includes the default setting and the current value.
    """
    ...

  config: configure
  """
  Declared as `config = configure`.
  """

  def destroy(self) -> None:
    """
    Destroy this and all descendants widgets. This will end the application of this Tcl interpreter.
    """
    ...

  def readprofile(self, baseName: str, className: str) -> None:
    """
    Internal function. It reads .BASENAME.tcl and .CLASSNAME.tcl into the Tcl Interpreter and calls exec on the contents of .BASENAME.py and .CLASSNAME.py if such a file exists in the home directory.
    """
    ...

  report_callback_exception: Callable[[type[BaseException], BaseException, TracebackType | None], object]
  """
  Report a callback exception. This is called when an exception propagates out of a Tkinter callback; *exc*, *val* and *tb* are the exception type, value and traceback as returned by `sys.exc_info`. The default implementation prints a traceback to `sys.stderr`. It can be overridden to customize error handling, for example to display the traceback in a dialog.
  """

  def adderrorinfo(self, msg: str, /) -> None:
    """
    Append context to the Tcl interpreter’s current error information for diagnostics.
    """
    ...

  def call(self, command: Any, /, *args: Any) -> Any:
    """
    Invoke a Tcl command using separately converted arguments. Pass the command name first to avoid assembling a Tcl script.
    """
    ...

  def createcommand(self, name: str, func: Callable[..., object], /) -> None:
    """
    Register a Python callable as a Tcl command. Delete the command when the callback is no longer needed.
    """
    ...

  def createfilehandler(self, file: FileDescriptorLike, mask: int, func: Callable[..., object], /) -> None:
    """
    Registers the file handler callback function *func*. The *file* argument may either be an object with a `io.IOBase.fileno` method (such as a file or socket object), or an integer file descriptor. The *mask* argument is an ORed combination of any of the three constants below. The callback is called as follows.
    """
    ...

  def deletefilehandler(self, file: FileDescriptorLike, /) -> None:
    """
    Unregisters a file handler.
    """
    ...

  def createtimerhandler(self, milliseconds: int, func: Callable[..., object], /) -> Any:
    """
    Schedule the callback on the Tcl event loop after the requested delay in milliseconds.
    """
    ...

  def dooneevent(self, flags: int=0, /) -> int:
    """
    Process one Tcl event subject to the supplied flags. Use a nonblocking flag when polling from another event loop.
    """
    ...

  def eval(self, script: str, /) -> str:
    """
    Evaluate a Tcl script in the interpreter and return its result. Supply separate values to `call` for ordinary command arguments.
    """
    ...

  def evalfile(self, fileName: str, /) -> str:
    """
    Read a Tcl script from the supplied file and evaluate it in the current interpreter.
    """
    ...

  def exprboolean(self, s: str, /) -> Literal[0, 1]:
    """
    Evaluate the Tcl expression and convert its value to the result type indicated by the method name.
    """
    ...

  def exprdouble(self, s: str, /) -> float:
    """
    Evaluate the Tcl expression and convert its value to the result type indicated by the method name.
    """
    ...

  def exprlong(self, s: str, /) -> int:
    """
    Evaluate the Tcl expression and convert its value to the result type indicated by the method name.
    """
    ...

  def exprstring(self, s: str, /) -> str:
    """
    Evaluate the Tcl expression and convert its value to the result type indicated by the method name.
    """
    ...

  def globalgetvar(self, *args, **kwargs) -> Any:
    """
    Access a variable in Tcl’s global scope. The optional second name identifies an array element.
    """
    ...

  def globalsetvar(self, *args, **kwargs) -> Any:
    """
    Access a variable in Tcl’s global scope. The optional second name identifies an array element.
    """
    ...

  def globalunsetvar(self, *args, **kwargs) -> Any:
    """
    Access a variable in Tcl’s global scope. The optional second name identifies an array element.
    """
    ...

  def interpaddr(self) -> int:
    """
    Return the address of the underlying Tcl interpreter for native integrations. The address is valid only while the interpreter exists.
    """
    ...

  def loadtk(self) -> None:
    """
    Finish loading and initializing the Tk subsystem. This is needed only when the interpreter was created without Tk (for example through `Tcl`); it is called automatically when *useTk* is true.
    """
    ...

  def record(self, script: str, /) -> str:
    """
    Record using `Tk`. The result is returned as `str`.
    """
    ...

  def split(self, arg, /) -> Any:
    """
    Split using `Tk`. Use `tkinter.Tk.split` from `tkinter`.
    """
    ...

  def splitlist(self, arg, /) -> tuple[Incomplete, ...]:
    """
    Parse a Tcl list into Python values, respecting Tcl quoting and escaping rules.
    """
    ...

  def unsetvar(self, *args, **kwargs) -> Any:
    """
    Remove a variable or array element from the current Tcl scope.
    """
    ...

  def wantobjects(self) -> Literal[0, 1]:
    """
    Query or select whether Tcl results retain their native Python representations during conversion.
    """
    ...

  def wantobjects(self) -> bool:
    """
    Query or select whether Tcl results retain their native Python representations during conversion.
    """
    ...

  def wantobjects(self, wantobjects: Literal[0, 1] | bool, /) -> None:
    """
    Query or select whether Tcl results retain their native Python representations during conversion.
    """
    ...

  def willdispatch(self) -> None:
    """
    Indicate that the application is servicing Tcl events so requests from other threads can be scheduled.
    """
    ...

def Tcl(screenName: str | None=None, baseName: str | None=None, className: str='Tk', useTk: bool=False) -> Tk:
  """
  The `Tcl` function is a factory function which creates an object much like that created by the `Tk` class, except that it does not initialize the Tk subsystem. This is most often useful when driving the Tcl interpreter in an environment where one doesn't want to create extraneous toplevel windows, or where one cannot (such as Unix/Linux systems without an X server).
  """
  ...

class Pack:
  """
  Geometry manager Pack.
  """

  def pack_configure(self, cnf: Mapping[str, Any] | None={}, *, after: Misc=..., anchor: Literal['nw', 'n', 'ne', 'w', 'center', 'e', 'sw', 's', 'se']=..., before: Misc=..., expand: bool | Literal[0, 1]=0, fill: Literal['none', 'x', 'y', 'both']=..., side: Literal['left', 'right', 'top', 'bottom']=..., ipadx: float | str=..., ipady: float | str=..., padx: float | str | tuple[float | str, float | str]=..., pady: float | str | tuple[float | str, float | str]=..., in_: Misc=..., **kw: Any) -> None:
    """
    Pack a widget in the parent widget.
    """
    ...

  def pack_forget(self) -> None:
    """
    Unmap this widget and do not use it for the packing order.
    """
    ...

  def pack_info(self) -> _PackInfo:
    """
    Return information about the packing options for this widget.
    """
    ...

  pack: pack_configure
  """
  Declared as `pack = pack_configure`.
  """

  forget: pack_forget
  """
  Declared as `forget = pack_forget`.
  """

  propagate: Misc.pack_propagate
  """
  Declared as `propagate = Misc.pack_propagate`.
  """

class Place:
  """
  Geometry manager Place.
  """

  def place_configure(self, cnf: Mapping[str, Any] | None={}, *, anchor: Literal['nw', 'n', 'ne', 'w', 'center', 'e', 'sw', 's', 'se']=..., bordermode: Literal['inside', 'outside', 'ignore']=..., width: float | str=..., height: float | str=..., x: float | str=..., y: float | str=..., relheight: str | float=..., relwidth: str | float=..., relx: str | float=..., rely: str | float=..., in_: Misc=..., **kw: Any) -> None:
    """
    Place a widget in the parent widget.
    """
    ...

  def place_forget(self) -> None:
    """
    Unmap this widget.
    """
    ...

  def place_info(self) -> _PlaceInfo:
    """
    Return information about the placing options for this widget.
    """
    ...

  place: place_configure
  """
  Declared as `place = place_configure`.
  """

  info: place_info
  """
  Declared as `info = place_info`.
  """

class Grid:
  """
  Geometry manager Grid.
  """

  def grid_configure(self, cnf: Mapping[str, Any] | None={}, *, column: int=..., columnspan: int=..., row: int=..., rowspan: int=..., ipadx: float | str=..., ipady: float | str=..., padx: float | str | tuple[float | str, float | str]=..., pady: float | str | tuple[float | str, float | str]=..., sticky: (str | list[str] | tuple[str, ...])=..., in_: Misc=..., **kw: Any) -> None:
    """
    Position a widget in the parent widget in a grid.
    """
    ...

  def grid_forget(self) -> None:
    """
    Unmap this widget.
    """
    ...

  def grid_remove(self) -> None:
    """
    Unmap this widget but remember the grid options.
    """
    ...

  def grid_info(self) -> _GridInfo:
    """
    Return information about the options for positioning this widget in a grid.
    """
    ...

  grid: grid_configure
  """
  Declared as `grid = grid_configure`.
  """

  location: Misc.grid_location
  """
  Declared as `location = Misc.grid_location`.
  """

  size: Misc.grid_size
  """
  Declared as `size = Misc.grid_size`.
  """

class BaseWidget(Misc):
  """
  Internal class.
  """

  master: Misc
  """
  Read `value.master` on a `BaseWidget` instance. The annotated type is `Misc`.
  """

  widgetName: str
  """
  Read `value.widgetName` on a `BaseWidget` instance. The annotated type is `str`.
  """

  def destroy(self) -> None:
    """
    Destroy this and all descendants widgets.
    """
    ...

class Widget(BaseWidget, Pack, Place, Grid):
  """
  Internal class.
  """

  def bind(self, sequence: str | None=None, func: Callable[[Event[_W]], object] | None=None, add: Literal['', '+'] | bool | None=None) -> str:
    """
    Bind the event pattern *sequence* on this widget to the callable *func*.
    """
    ...

  def bind(self, sequence: str | None, func: str, add: Literal['', '+'] | bool | None=None) -> None:
    """
    Bind the event pattern *sequence* on this widget to the callable *func*.
    """
    ...

  def bind(self, *, func: str, add: Literal['', '+'] | bool | None=None) -> None:
    """
    Bind the event pattern *sequence* on this widget to the callable *func*.
    """
    ...

class Toplevel(BaseWidget, Wm):
  """
  Toplevel widget, e.g. for dialogs.
  """

  def configure(self, cnf: dict[str, Any] | None=None, *, background: str=..., bd: float | str=..., bg: str=..., border: float | str=..., borderwidth: float | str=..., cursor: _Cursor=..., height: float | str=..., highlightbackground: str=..., highlightcolor: str=..., highlightthickness: float | str=..., menu: Menu=..., padx: float | str=..., pady: float | str=..., relief: Literal['raised', 'sunken', 'flat', 'ridge', 'solid', 'groove']=..., takefocus: bool | Literal[0, 1, ''] | Callable[[str], bool | None]=..., width: float | str=...) -> dict[str, tuple[str, str, str, Any, Any]] | None:
    """
    Query or change configuration options on `Toplevel`. Pass keyword arguments to update settings or omit them to inspect the supported options.
    """
    ...

  def configure(self, cnf: str) -> tuple[str, str, str, Any, Any]:
    """
    Query a single `Toplevel` option by name. The returned tuple includes the default setting and the current value.
    """
    ...

  config: configure
  """
  Declared as `config = configure`.
  """

class Button(Widget):
  """
  Button widget.
  """

  def configure(self, cnf: dict[str, Any] | None=None, *, activebackground: str=..., activeforeground: str=..., anchor: Literal['nw', 'n', 'ne', 'w', 'center', 'e', 'sw', 's', 'se']=..., background: str=..., bd: float | str=..., bg: str=..., bitmap: str=..., border: float | str=..., borderwidth: float | str=..., command: str | Callable[[], Any]=..., compound: Literal['top', 'left', 'center', 'right', 'bottom', 'none']=..., cursor: _Cursor=..., default: Literal['normal', 'active', 'disabled']=..., disabledforeground: str=..., fg: str=..., font: _FontDescription=..., foreground: str=..., height: float | str=..., highlightbackground: str=..., highlightcolor: str=..., highlightthickness: float | str=..., image: _Image | str=..., justify: Literal['left', 'center', 'right']=..., overrelief: Literal['raised', 'sunken', 'flat', 'ridge', 'solid', 'groove', '']=..., padx: float | str=..., pady: float | str=..., relief: Literal['raised', 'sunken', 'flat', 'ridge', 'solid', 'groove']=..., repeatdelay: int=..., repeatinterval: int=..., state: Literal['normal', 'active', 'disabled']=..., takefocus: bool | Literal[0, 1, ''] | Callable[[str], bool | None]=..., text: float | str=..., textvariable: Variable=..., underline: int=..., width: float | str=..., wraplength: float | str=...) -> dict[str, tuple[str, str, str, Any, Any]] | None:
    """
    Change the options of this `Button` with keyword arguments. With no arguments, return the dictionary of option descriptors.
    """
    ...

  def configure(self, cnf: str) -> tuple[str, str, str, Any, Any]:
    """
    Query a single `Button` option by name. The returned tuple includes the default setting and the current value.
    """
    ...

  config: configure
  """
  Declared as `config = configure`.
  """

  def flash(self) -> None:
    """
    Flash the button.
    """
    ...

  def invoke(self) -> Any:
    """
    Invoke the command associated with the button.
    """
    ...

class Canvas(Widget, XView, YView):
  """
  Canvas widget to display graphical elements like lines or text.
  """

  def configure(self, cnf: dict[str, Any] | None=None, *, background: str=..., bd: float | str=..., bg: str=..., border: float | str=..., borderwidth: float | str=..., closeenough: float=..., confine: bool=..., cursor: _Cursor=..., height: float | str=..., highlightbackground: str=..., highlightcolor: str=..., highlightthickness: float | str=..., insertbackground: str=..., insertborderwidth: float | str=..., insertofftime: int=..., insertontime: int=..., insertwidth: float | str=..., offset=..., relief: Literal['raised', 'sunken', 'flat', 'ridge', 'solid', 'groove']=..., scrollregion: tuple[float | str, float | str, float | str, float | str] | tuple[()]=..., selectbackground: str=..., selectborderwidth: float | str=..., selectforeground: str=..., state: Literal['normal', 'disabled']=..., takefocus: bool | Literal[0, 1, ''] | Callable[[str], bool | None]=..., width: float | str=..., xscrollcommand: str | Callable[[float, float], object]=..., xscrollincrement: float | str=..., yscrollcommand: str | Callable[[float, float], object]=..., yscrollincrement: float | str=...) -> dict[str, tuple[str, str, str, Any, Any]] | None:
    """
    Query or change configuration options on `Canvas`. Pass keyword arguments to update settings or omit them to inspect the supported options.
    """
    ...

  def configure(self, cnf: str) -> tuple[str, str, str, Any, Any]:
    """
    Query a single `Canvas` option by name. The returned tuple includes the default setting and the current value.
    """
    ...

  config: configure
  """
  Declared as `config = configure`.
  """

  def addtag(self, *args) -> Any:
    """
    Internal function.
    """
    ...

  def addtag_above(self, newtag: str, tagOrId: str | int) -> None:
    """
    Add tag NEWTAG to all items above TAGORID.
    """
    ...

  def addtag_all(self, newtag: str) -> None:
    """
    Add tag NEWTAG to all items.
    """
    ...

  def addtag_below(self, newtag: str, tagOrId: str | int) -> None:
    """
    Add tag NEWTAG to all items below TAGORID.
    """
    ...

  def addtag_closest(self, newtag: str, x: float | str, y: float | str, halo: float | str | None=None, start: str | int | None=None) -> None:
    """
    Add tag NEWTAG to item which is closest to pixel at X, Y. If several match take the top-most. All items closer than HALO are considered overlapping (all are closest). If START is specified the next below this tag is taken.
    """
    ...

  def addtag_enclosed(self, newtag: str, x1: float | str, y1: float | str, x2: float | str, y2: float | str) -> None:
    """
    Add tag NEWTAG to all items in the rectangle defined by X1,Y1,X2,Y2.
    """
    ...

  def addtag_overlapping(self, newtag: str, x1: float | str, y1: float | str, x2: float | str, y2: float | str) -> None:
    """
    Add tag NEWTAG to all items which overlap the rectangle defined by X1,Y1,X2,Y2.
    """
    ...

  def addtag_withtag(self, newtag: str, tagOrId: str | int) -> None:
    """
    Add tag NEWTAG to all items with TAGORID.
    """
    ...

  def find(self, *args) -> Any:
    """
    Internal function.
    """
    ...

  def find_above(self, tagOrId: str | int) -> tuple[int, ...]:
    """
    Return items above TAGORID.
    """
    ...

  def find_all(self) -> tuple[int, ...]:
    """
    Return all items.
    """
    ...

  def find_below(self, tagOrId: str | int) -> tuple[int, ...]:
    """
    Return all items below TAGORID.
    """
    ...

  def find_closest(self, x: float | str, y: float | str, halo: float | str | None=None, start: str | int | None=None) -> tuple[int, ...]:
    """
    Return item which is closest to pixel at X, Y. If several match take the top-most. All items closer than HALO are considered overlapping (all are closest). If START is specified the next below this tag is taken.
    """
    ...

  def find_enclosed(self, x1: float | str, y1: float | str, x2: float | str, y2: float | str) -> tuple[int, ...]:
    """
    Return all items in rectangle defined by X1,Y1,X2,Y2.
    """
    ...

  def find_overlapping(self, x1: float | str, y1: float | str, x2: float | str, y2: float) -> tuple[int, ...]:
    """
    Return all items which overlap the rectangle defined by X1,Y1,X2,Y2.
    """
    ...

  def find_withtag(self, tagOrId: str | int) -> tuple[int, ...]:
    """
    Return all items with TAGORID.
    """
    ...

  def bbox(self, *args: str | int) -> tuple[int, int, int, int]:
    """
    Return a tuple of X1,Y1,X2,Y2 coordinates for a rectangle which encloses all items with tags specified as arguments.
    """
    ...

  def tag_bind(self, tagOrId: str | int, sequence: str | None=None, func: Callable[[Event[Canvas]], object] | None=None, add: Literal['', '+'] | bool | None=None) -> str:
    """
    Bind to all items with TAGORID at event SEQUENCE a call to function FUNC.
    """
    ...

  def tag_bind(self, tagOrId: str | int, sequence: str | None, func: str, add: Literal['', '+'] | bool | None=None) -> None:
    """
    Bind to all items with TAGORID at event SEQUENCE a call to function FUNC.
    """
    ...

  def tag_bind(self, tagOrId: str | int, *, func: str, add: Literal['', '+'] | bool | None=None) -> None:
    """
    Bind to all items with TAGORID at event SEQUENCE a call to function FUNC.
    """
    ...

  def tag_unbind(self, tagOrId: str | int, sequence: str, funcid: str | None=None) -> None:
    """
    Unbind for all items with TAGORID for event SEQUENCE the function identified with FUNCID.
    """
    ...

  def canvasx(self, screenx: float | str, gridspacing: float | str | None=None) -> float:
    """
    Return the canvas x coordinate of pixel position SCREENX rounded to nearest multiple of GRIDSPACING units.
    """
    ...

  def canvasy(self, screeny: float | str, gridspacing: float | str | None=None) -> float:
    """
    Return the canvas y coordinate of pixel position SCREENY rounded to nearest multiple of GRIDSPACING units.
    """
    ...

  def coords(self, tagOrId: str | int, /) -> list[float]:
    """
    Return a list of coordinates for the item given in ARGS.
    """
    ...

  def coords(self, tagOrId: str | int, args: list[int] | list[float] | tuple[float, ...], /) -> None:
    """
    Return a list of coordinates for the item given in ARGS.
    """
    ...

  def coords(self, tagOrId: str | int, x1: float, y1: float, /, *args: float) -> None:
    """
    Return a list of coordinates for the item given in ARGS.
    """
    ...

  def create_arc(self, *args, **kw) -> int:
    """
    Create arc shaped region with coordinates x1,y1,x2,y2.
    """
    ...

  def create_bitmap(self, *args, **kw) -> int:
    """
    Create bitmap with coordinates x1,y1.
    """
    ...

  def create_image(self, *args, **kw) -> int:
    """
    Create image item with coordinates x1,y1.
    """
    ...

  def create_line(self, x0: float, y0: float, x1: float, y1: float, /, *, activedash: str | int | list[int] | tuple[int, ...]=..., activefill: str=..., activestipple: str=..., activewidth: float | str=..., arrow: Literal['first', 'last', 'both']=..., arrowshape: tuple[float, float, float]=..., capstyle: Literal['round', 'projecting', 'butt']=..., dash: str | int | list[int] | tuple[int, ...]=..., dashoffset: float | str=..., disableddash: str | int | list[int] | tuple[int, ...]=..., disabledfill: str=..., disabledstipple: str=..., disabledwidth: float | str=..., fill: str=..., joinstyle: Literal['round', 'bevel', 'miter']=..., offset: float | str=..., smooth: bool=..., splinesteps: float=..., state: Literal['normal', 'hidden', 'disabled']=..., stipple: str=..., tags: str | list[str] | tuple[str, ...]=..., width: float | str=...) -> int:
    """
    Create line with coordinates x1,y1,...,xn,yn.
    """
    ...

  def create_line(self, xy_pair_0: tuple[float, float], xy_pair_1: tuple[float, float], /, *, activedash: str | int | list[int] | tuple[int, ...]=..., activefill: str=..., activestipple: str=..., activewidth: float | str=..., arrow: Literal['first', 'last', 'both']=..., arrowshape: tuple[float, float, float]=..., capstyle: Literal['round', 'projecting', 'butt']=..., dash: str | int | list[int] | tuple[int, ...]=..., dashoffset: float | str=..., disableddash: str | int | list[int] | tuple[int, ...]=..., disabledfill: str=..., disabledstipple: str=..., disabledwidth: float | str=..., fill: str=..., joinstyle: Literal['round', 'bevel', 'miter']=..., offset: float | str=..., smooth: bool=..., splinesteps: float=..., state: Literal['normal', 'hidden', 'disabled']=..., stipple: str=..., tags: str | list[str] | tuple[str, ...]=..., width: float | str=...) -> int:
    """
    Create line with coordinates x1,y1,...,xn,yn.
    """
    ...

  def create_line(self, coords: tuple[float, float, float, float] | tuple[tuple[float, float], tuple[float, float]] | list[int] | list[float] | list[tuple[int, int]] | list[tuple[float, float]], /, *, activedash: str | int | list[int] | tuple[int, ...]=..., activefill: str=..., activestipple: str=..., activewidth: float | str=..., arrow: Literal['first', 'last', 'both']=..., arrowshape: tuple[float, float, float]=..., capstyle: Literal['round', 'projecting', 'butt']=..., dash: str | int | list[int] | tuple[int, ...]=..., dashoffset: float | str=..., disableddash: str | int | list[int] | tuple[int, ...]=..., disabledfill: str=..., disabledstipple: str=..., disabledwidth: float | str=..., fill: str=..., joinstyle: Literal['round', 'bevel', 'miter']=..., offset: float | str=..., smooth: bool=..., splinesteps: float=..., state: Literal['normal', 'hidden', 'disabled']=..., stipple: str=..., tags: str | list[str] | tuple[str, ...]=..., width: float | str=...) -> int:
    """
    Create line with coordinates x1,y1,...,xn,yn.
    """
    ...

  def create_oval(self, x0: float, y0: float, x1: float, y1: float, /, *, activedash: str | int | list[int] | tuple[int, ...]=..., activefill: str=..., activeoutline: str=..., activeoutlinestipple: str=..., activestipple: str=..., activewidth: float | str=..., dash: str | int | list[int] | tuple[int, ...]=..., dashoffset: float | str=..., disableddash: str | int | list[int] | tuple[int, ...]=..., disabledfill: str=..., disabledoutline: str=..., disabledoutlinestipple: str=..., disabledstipple: str=..., disabledwidth: float | str=..., fill: str=..., offset: float | str=..., outline: str=..., outlineoffset: float | str=..., outlinestipple: str=..., state: Literal['normal', 'hidden', 'disabled']=..., stipple: str=..., tags: str | list[str] | tuple[str, ...]=..., width: float | str=...) -> int:
    """
    Create oval with coordinates x1,y1,x2,y2.
    """
    ...

  def create_oval(self, xy_pair_0: tuple[float, float], xy_pair_1: tuple[float, float], /, *, activedash: str | int | list[int] | tuple[int, ...]=..., activefill: str=..., activeoutline: str=..., activeoutlinestipple: str=..., activestipple: str=..., activewidth: float | str=..., dash: str | int | list[int] | tuple[int, ...]=..., dashoffset: float | str=..., disableddash: str | int | list[int] | tuple[int, ...]=..., disabledfill: str=..., disabledoutline: str=..., disabledoutlinestipple: str=..., disabledstipple: str=..., disabledwidth: float | str=..., fill: str=..., offset: float | str=..., outline: str=..., outlineoffset: float | str=..., outlinestipple: str=..., state: Literal['normal', 'hidden', 'disabled']=..., stipple: str=..., tags: str | list[str] | tuple[str, ...]=..., width: float | str=...) -> int:
    """
    Create oval with coordinates x1,y1,x2,y2.
    """
    ...

  def create_oval(self, coords: tuple[float, float, float, float] | tuple[tuple[float, float], tuple[float, float]] | list[int] | list[float] | list[tuple[int, int]] | list[tuple[float, float]], /, *, activedash: str | int | list[int] | tuple[int, ...]=..., activefill: str=..., activeoutline: str=..., activeoutlinestipple: str=..., activestipple: str=..., activewidth: float | str=..., dash: str | int | list[int] | tuple[int, ...]=..., dashoffset: float | str=..., disableddash: str | int | list[int] | tuple[int, ...]=..., disabledfill: str=..., disabledoutline: str=..., disabledoutlinestipple: str=..., disabledstipple: str=..., disabledwidth: float | str=..., fill: str=..., offset: float | str=..., outline: str=..., outlineoffset: float | str=..., outlinestipple: str=..., state: Literal['normal', 'hidden', 'disabled']=..., stipple: str=..., tags: str | list[str] | tuple[str, ...]=..., width: float | str=...) -> int:
    """
    Create oval with coordinates x1,y1,x2,y2.
    """
    ...

  def create_polygon(self, x0: float, y0: float, x1: float, y1: float, /, *xy_pairs: float, activedash: str | int | list[int] | tuple[int, ...]=..., activefill: str=..., activeoutline: str=..., activeoutlinestipple: str=..., activestipple: str=..., activewidth: float | str=..., dash: str | int | list[int] | tuple[int, ...]=..., dashoffset: float | str=..., disableddash: str | int | list[int] | tuple[int, ...]=..., disabledfill: str=..., disabledoutline: str=..., disabledoutlinestipple: str=..., disabledstipple: str=..., disabledwidth: float | str=..., fill: str=..., joinstyle: Literal['round', 'bevel', 'miter']=..., offset: float | str=..., outline: str=..., outlineoffset: float | str=..., outlinestipple: str=..., smooth: bool=..., splinesteps: float=..., state: Literal['normal', 'hidden', 'disabled']=..., stipple: str=..., tags: str | list[str] | tuple[str, ...]=..., width: float | str=...) -> int:
    """
    Create polygon with coordinates x1,y1,...,xn,yn.
    """
    ...

  def create_polygon(self, xy_pair_0: tuple[float, float], xy_pair_1: tuple[float, float], /, *xy_pairs: tuple[float, float], activedash: str | int | list[int] | tuple[int, ...]=..., activefill: str=..., activeoutline: str=..., activeoutlinestipple: str=..., activestipple: str=..., activewidth: float | str=..., dash: str | int | list[int] | tuple[int, ...]=..., dashoffset: float | str=..., disableddash: str | int | list[int] | tuple[int, ...]=..., disabledfill: str=..., disabledoutline: str=..., disabledoutlinestipple: str=..., disabledstipple: str=..., disabledwidth: float | str=..., fill: str=..., joinstyle: Literal['round', 'bevel', 'miter']=..., offset: float | str=..., outline: str=..., outlineoffset: float | str=..., outlinestipple: str=..., smooth: bool=..., splinesteps: float=..., state: Literal['normal', 'hidden', 'disabled']=..., stipple: str=..., tags: str | list[str] | tuple[str, ...]=..., width: float | str=...) -> int:
    """
    Create polygon with coordinates x1,y1,...,xn,yn.
    """
    ...

  def create_polygon(self, coords: tuple[float, ...] | tuple[tuple[float, float], ...] | list[int] | list[float] | list[tuple[int, int]] | list[tuple[float, float]], /, *, activedash: str | int | list[int] | tuple[int, ...]=..., activefill: str=..., activeoutline: str=..., activeoutlinestipple: str=..., activestipple: str=..., activewidth: float | str=..., dash: str | int | list[int] | tuple[int, ...]=..., dashoffset: float | str=..., disableddash: str | int | list[int] | tuple[int, ...]=..., disabledfill: str=..., disabledoutline: str=..., disabledoutlinestipple: str=..., disabledstipple: str=..., disabledwidth: float | str=..., fill: str=..., joinstyle: Literal['round', 'bevel', 'miter']=..., offset: float | str=..., outline: str=..., outlineoffset: float | str=..., outlinestipple: str=..., smooth: bool=..., splinesteps: float=..., state: Literal['normal', 'hidden', 'disabled']=..., stipple: str=..., tags: str | list[str] | tuple[str, ...]=..., width: float | str=...) -> int:
    """
    Create polygon with coordinates x1,y1,...,xn,yn.
    """
    ...

  def create_rectangle(self, x0: float, y0: float, x1: float, y1: float, /, *, activedash: str | int | list[int] | tuple[int, ...]=..., activefill: str=..., activeoutline: str=..., activeoutlinestipple: str=..., activestipple: str=..., activewidth: float | str=..., dash: str | int | list[int] | tuple[int, ...]=..., dashoffset: float | str=..., disableddash: str | int | list[int] | tuple[int, ...]=..., disabledfill: str=..., disabledoutline: str=..., disabledoutlinestipple: str=..., disabledstipple: str=..., disabledwidth: float | str=..., fill: str=..., offset: float | str=..., outline: str=..., outlineoffset: float | str=..., outlinestipple: str=..., state: Literal['normal', 'hidden', 'disabled']=..., stipple: str=..., tags: str | list[str] | tuple[str, ...]=..., width: float | str=...) -> int:
    """
    Create rectangle with coordinates x1,y1,x2,y2.
    """
    ...

  def create_rectangle(self, xy_pair_0: tuple[float, float], xy_pair_1: tuple[float, float], /, *, activedash: str | int | list[int] | tuple[int, ...]=..., activefill: str=..., activeoutline: str=..., activeoutlinestipple: str=..., activestipple: str=..., activewidth: float | str=..., dash: str | int | list[int] | tuple[int, ...]=..., dashoffset: float | str=..., disableddash: str | int | list[int] | tuple[int, ...]=..., disabledfill: str=..., disabledoutline: str=..., disabledoutlinestipple: str=..., disabledstipple: str=..., disabledwidth: float | str=..., fill: str=..., offset: float | str=..., outline: str=..., outlineoffset: float | str=..., outlinestipple: str=..., state: Literal['normal', 'hidden', 'disabled']=..., stipple: str=..., tags: str | list[str] | tuple[str, ...]=..., width: float | str=...) -> int:
    """
    Create rectangle with coordinates x1,y1,x2,y2.
    """
    ...

  def create_rectangle(self, coords: tuple[float, float, float, float] | tuple[tuple[float, float], tuple[float, float]] | list[int] | list[float] | list[tuple[int, int]] | list[tuple[float, float]], /, *, activedash: str | int | list[int] | tuple[int, ...]=..., activefill: str=..., activeoutline: str=..., activeoutlinestipple: str=..., activestipple: str=..., activewidth: float | str=..., dash: str | int | list[int] | tuple[int, ...]=..., dashoffset: float | str=..., disableddash: str | int | list[int] | tuple[int, ...]=..., disabledfill: str=..., disabledoutline: str=..., disabledoutlinestipple: str=..., disabledstipple: str=..., disabledwidth: float | str=..., fill: str=..., offset: float | str=..., outline: str=..., outlineoffset: float | str=..., outlinestipple: str=..., state: Literal['normal', 'hidden', 'disabled']=..., stipple: str=..., tags: str | list[str] | tuple[str, ...]=..., width: float | str=...) -> int:
    """
    Create rectangle with coordinates x1,y1,x2,y2.
    """
    ...

  def create_text(self, x: float, y: float, /, *, activefill: str=..., activestipple: str=..., anchor: Literal['nw', 'n', 'ne', 'w', 'center', 'e', 'sw', 's', 'se']=..., angle: float | str=..., disabledfill: str=..., disabledstipple: str=..., fill: str=..., font: _FontDescription=..., justify: Literal['left', 'center', 'right']=..., offset: float | str=..., state: Literal['normal', 'hidden', 'disabled']=..., stipple: str=..., tags: str | list[str] | tuple[str, ...]=..., text: float | str=..., width: float | str=...) -> int:
    """
    Create text with coordinates x1,y1.
    """
    ...

  def create_text(self, coords: tuple[float, float] | list[int] | list[float], /, *, activefill: str=..., activestipple: str=..., anchor: Literal['nw', 'n', 'ne', 'w', 'center', 'e', 'sw', 's', 'se']=..., angle: float | str=..., disabledfill: str=..., disabledstipple: str=..., fill: str=..., font: _FontDescription=..., justify: Literal['left', 'center', 'right']=..., offset: float | str=..., state: Literal['normal', 'hidden', 'disabled']=..., stipple: str=..., tags: str | list[str] | tuple[str, ...]=..., text: float | str=..., width: float | str=...) -> int:
    """
    Create text with coordinates x1,y1.
    """
    ...

  def create_window(self, x: float, y: float, /, *, anchor: Literal['nw', 'n', 'ne', 'w', 'center', 'e', 'sw', 's', 'se']=..., height: float | str=..., state: Literal['normal', 'hidden', 'disabled']=..., tags: str | list[str] | tuple[str, ...]=..., width: float | str=..., window: Widget=...) -> int:
    """
    Create window with coordinates x1,y1,x2,y2.
    """
    ...

  def create_window(self, coords: tuple[float, float] | list[int] | list[float], /, *, anchor: Literal['nw', 'n', 'ne', 'w', 'center', 'e', 'sw', 's', 'se']=..., height: float | str=..., state: Literal['normal', 'hidden', 'disabled']=..., tags: str | list[str] | tuple[str, ...]=..., width: float | str=..., window: Widget=...) -> int:
    """
    Create window with coordinates x1,y1,x2,y2.
    """
    ...

  def dchars(self, *args) -> None:
    """
    Delete characters of text items identified by tag or id in ARGS (possibly several times) from FIRST to LAST character (including).
    """
    ...

  def delete(self, *tagsOrCanvasIds: str | int) -> None:
    """
    Delete items identified by all tag or ids contained in ARGS.
    """
    ...

  def dtag(self, tag: str, tag_to_delete: str | None=..., /) -> None:
    """
    Delete tag or id given as last arguments in ARGS from items identified by first argument in ARGS.
    """
    ...

  def dtag(self, id: int, tag_to_delete: str, /) -> None:
    """
    Delete tag or id given as last arguments in ARGS from items identified by first argument in ARGS.
    """
    ...

  def focus(self, *args) -> Any:
    """
    Set focus to the first item specified in ARGS.
    """
    ...

  def gettags(self, tagOrId: str | int, /) -> tuple[str, ...]:
    """
    Return tags associated with the first item specified in ARGS.
    """
    ...

  def icursor(self, *args) -> None:
    """
    Set cursor at position POS in the item identified by TAGORID. In ARGS TAGORID must be first.
    """
    ...

  def index(self, *args) -> Any:
    """
    Return position of cursor as integer in item specified in ARGS.
    """
    ...

  def insert(self, *args) -> None:
    """
    Insert TEXT in item TAGORID at position POS. ARGS must be TAGORID POS TEXT.
    """
    ...

  def itemcget(self, tagOrId, option) -> Any:
    """
    Return the value of OPTION for item TAGORID.
    """
    ...

  def itemconfigure(self, tagOrId: str | int, cnf: dict[str, Any] | None=None, **kw: Any) -> dict[str, tuple[str, str, str, str, str]] | None:
    """
    Query or modify the configuration options of an item TAGORID.
    """
    ...

  itemconfig: itemconfigure
  """
  Declared as `itemconfig = itemconfigure`.
  """

  def move(self, *args) -> None:
    """
    Move an item TAGORID given in ARGS.
    """
    ...

  def moveto(self, tagOrId: str | int, x: Literal[''] | float='', y: Literal[''] | float='') -> None:
    """
    Move the items given by TAGORID in the canvas coordinate space so that the first coordinate pair of the bottommost item with tag TAGORID is located at position (X,Y). X and Y may be the empty string, in which case the corresponding coordinate will be unchanged. All items matching TAGORID remain in the same positions relative to each other.
    """
    ...

  def postscript(self, cnf={}, **kw) -> Any:
    """
    Print the contents of the canvas to a postscript file. Valid options: colormap, colormode, file, fontmap, height, pageanchor, pageheight, pagewidth, pagex, pagey, rotate, width, x, y.
    """
    ...

  def tag_lower(self, first: str | int, second: str | int | None=..., /) -> None:
    """
    Lower an item TAGORID given in ARGS (optional below another item).
    """
    ...

  def lower(self, first: str | int, second: str | int | None=..., /) -> None:
    """
    Lower this widget in the stacking order so that it is drawn beneath its siblings. If *belowThis* is given, the widget is moved to be just below it in the stacking order instead.
    """
    ...

  def tag_raise(self, first: str | int, second: str | int | None=..., /) -> None:
    """
    Raise an item TAGORID given in ARGS (optional above another item).
    """
    ...

  def tkraise(self, first: str | int, second: str | int | None=..., /) -> None:
    """
    Raise this widget in the stacking order so that it is drawn on top of its siblings. If *aboveThis* is given, the widget is moved to be just above it in the stacking order instead.
    """
    ...

  def lift(self, first: str | int, second: str | int | None=..., /) -> None:
    """
    Raise this widget in the stacking order so that it is drawn on top of its siblings. If *aboveThis* is given, the widget is moved to be just above it in the stacking order instead.
    """
    ...

  def scale(self, tagOrId: str | int, xOrigin: float | str, yOrigin: float | str, xScale: float, yScale: float, /) -> None:
    """
    Scale item TAGORID with XORIGIN, YORIGIN, XSCALE, YSCALE.
    """
    ...

  def scan_mark(self, x, y) -> None:
    """
    Remember the current X, Y coordinates.
    """
    ...

  def scan_dragto(self, x, y, gain: int=10) -> None:
    """
    Adjust the view of the canvas to GAIN times the difference between X and Y and the coordinates given in scan_mark.
    """
    ...

  def select_adjust(self, tagOrId, index) -> None:
    """
    Adjust the end of the selection near the cursor of an item TAGORID to index.
    """
    ...

  def select_clear(self) -> None:
    """
    Clear the selection if it is in this widget.
    """
    ...

  def select_from(self, tagOrId, index) -> None:
    """
    Set the fixed end of a selection in item TAGORID to INDEX.
    """
    ...

  def select_item(self) -> Any:
    """
    Return the item which has the selection.
    """
    ...

  def select_to(self, tagOrId, index) -> None:
    """
    Set the variable end of a selection in item TAGORID to INDEX.
    """
    ...

  def type(self, tagOrId: str | int) -> int | None:
    """
    Return the type of the item TAGORID.
    """
    ...

class Checkbutton(Widget):
  """
  Checkbutton widget which is either in on- or off-state.
  """

  def configure(self, cnf: dict[str, Any] | None=None, *, activebackground: str=..., activeforeground: str=..., anchor: Literal['nw', 'n', 'ne', 'w', 'center', 'e', 'sw', 's', 'se']=..., background: str=..., bd: float | str=..., bg: str=..., bitmap: str=..., border: float | str=..., borderwidth: float | str=..., command: str | Callable[[], Any]=..., compound: Literal['top', 'left', 'center', 'right', 'bottom', 'none']=..., cursor: _Cursor=..., disabledforeground: str=..., fg: str=..., font: _FontDescription=..., foreground: str=..., height: float | str=..., highlightbackground: str=..., highlightcolor: str=..., highlightthickness: float | str=..., image: _Image | str=..., indicatoron: bool=..., justify: Literal['left', 'center', 'right']=..., offrelief: Literal['raised', 'sunken', 'flat', 'ridge', 'solid', 'groove']=..., offvalue: Any=..., onvalue: Any=..., overrelief: Literal['raised', 'sunken', 'flat', 'ridge', 'solid', 'groove', '']=..., padx: float | str=..., pady: float | str=..., relief: Literal['raised', 'sunken', 'flat', 'ridge', 'solid', 'groove']=..., selectcolor: str=..., selectimage: _Image | str=..., state: Literal['normal', 'active', 'disabled']=..., takefocus: bool | Literal[0, 1, ''] | Callable[[str], bool | None]=..., text: float | str=..., textvariable: Variable=..., tristateimage: _Image | str=..., tristatevalue: Any=..., underline: int=..., variable: Variable | Literal['']=..., width: float | str=..., wraplength: float | str=...) -> dict[str, tuple[str, str, str, Any, Any]] | None:
    """
    Change the options of this `Checkbutton` with keyword arguments. With no arguments, return the dictionary of option descriptors.
    """
    ...

  def configure(self, cnf: str) -> tuple[str, str, str, Any, Any]:
    """
    Query a single `Checkbutton` option by name. The returned tuple includes the default setting and the current value.
    """
    ...

  config: configure
  """
  Declared as `config = configure`.
  """

  def deselect(self) -> None:
    """
    Put the button in off-state.
    """
    ...

  def flash(self) -> None:
    """
    Flash the button.
    """
    ...

  def invoke(self) -> Any:
    """
    Toggle the button and invoke a command if given as option.
    """
    ...

  def select(self) -> None:
    """
    Put the button in on-state.
    """
    ...

  def toggle(self) -> None:
    """
    Toggle the button.
    """
    ...

class Entry(Widget, XView):
  """
  Entry widget which allows displaying simple text.
  """

  def configure(self, cnf: dict[str, Any] | None=None, *, background: str=..., bd: float | str=..., bg: str=..., border: float | str=..., borderwidth: float | str=..., cursor: _Cursor=..., disabledbackground: str=..., disabledforeground: str=..., exportselection: bool=..., fg: str=..., font: _FontDescription=..., foreground: str=..., highlightbackground: str=..., highlightcolor: str=..., highlightthickness: float | str=..., insertbackground: str=..., insertborderwidth: float | str=..., insertofftime: int=..., insertontime: int=..., insertwidth: float | str=..., invalidcommand: str | list[str] | tuple[str, ...] | Callable[[], bool]=..., invcmd: str | list[str] | tuple[str, ...] | Callable[[], bool]=..., justify: Literal['left', 'center', 'right']=..., readonlybackground: str=..., relief: Literal['raised', 'sunken', 'flat', 'ridge', 'solid', 'groove']=..., selectbackground: str=..., selectborderwidth: float | str=..., selectforeground: str=..., show: str=..., state: Literal['normal', 'disabled', 'readonly']=..., takefocus: bool | Literal[0, 1, ''] | Callable[[str], bool | None]=..., textvariable: Variable=..., validate: Literal['none', 'focus', 'focusin', 'focusout', 'key', 'all']=..., validatecommand: str | list[str] | tuple[str, ...] | Callable[[], bool]=..., vcmd: str | list[str] | tuple[str, ...] | Callable[[], bool]=..., width: int=..., xscrollcommand: str | Callable[[float, float], object]=...) -> dict[str, tuple[str, str, str, Any, Any]] | None:
    """
    Change the options of this `Entry` with keyword arguments. With no arguments, return the dictionary of option descriptors.
    """
    ...

  def configure(self, cnf: str) -> tuple[str, str, str, Any, Any]:
    """
    Query a single `Entry` option by name. The returned tuple includes the default setting and the current value.
    """
    ...

  config: configure
  """
  Declared as `config = configure`.
  """

  def delete(self, first: str | int, last: str | int | None=None) -> None:
    """
    Delete text from FIRST to LAST (not included).
    """
    ...

  def get(self) -> str:
    """
    Return the text.
    """
    ...

  def icursor(self, index: str | int) -> None:
    """
    Insert cursor at INDEX.
    """
    ...

  def index(self, index: str | int) -> int:
    """
    Return position of cursor.
    """
    ...

  def insert(self, index: str | int, string: str) -> None:
    """
    Insert STRING at INDEX.
    """
    ...

  def scan_mark(self, x) -> None:
    """
    Remember the current X, Y coordinates.
    """
    ...

  def scan_dragto(self, x) -> None:
    """
    Adjust the view of the canvas to 10 times the difference between X and Y and the coordinates given in scan_mark.
    """
    ...

  def selection_adjust(self, index: str | int) -> None:
    """
    Adjust the end of the selection near the cursor to INDEX.
    """
    ...

  def selection_clear(self) -> None:
    """
    Clear the selection if it is in this widget.
    """
    ...

  def selection_from(self, index: str | int) -> None:
    """
    Set the fixed end of a selection to INDEX.
    """
    ...

  def selection_present(self) -> bool:
    """
    Return True if there are characters selected in the entry, False otherwise.
    """
    ...

  def selection_range(self, start: str | int, end: str | int) -> None:
    """
    Set the selection from START to END (not included).
    """
    ...

  def selection_to(self, index: str | int) -> None:
    """
    Set the variable end of a selection to INDEX.
    """
    ...

  select_adjust: selection_adjust
  """
  Declared as `select_adjust = selection_adjust`.
  """

  select_clear: selection_clear
  """
  Declared as `select_clear = selection_clear`.
  """

  select_from: selection_from
  """
  Declared as `select_from = selection_from`.
  """

  select_present: selection_present
  """
  Declared as `select_present = selection_present`.
  """

  select_range: selection_range
  """
  Declared as `select_range = selection_range`.
  """

  select_to: selection_to
  """
  Declared as `select_to = selection_to`.
  """

class Frame(Widget):
  """
  Frame widget which may contain other widgets and can have a 3D border.
  """

  def configure(self, cnf: dict[str, Any] | None=None, *, background: str=..., bd: float | str=..., bg: str=..., border: float | str=..., borderwidth: float | str=..., cursor: _Cursor=..., height: float | str=..., highlightbackground: str=..., highlightcolor: str=..., highlightthickness: float | str=..., padx: float | str=..., pady: float | str=..., relief: Literal['raised', 'sunken', 'flat', 'ridge', 'solid', 'groove']=..., takefocus: bool | Literal[0, 1, ''] | Callable[[str], bool | None]=..., width: float | str=...) -> dict[str, tuple[str, str, str, Any, Any]] | None:
    """
    Query or change configuration options on `Frame`. Pass keyword arguments to update settings or omit them to inspect the supported options.
    """
    ...

  def configure(self, cnf: str) -> tuple[str, str, str, Any, Any]:
    """
    Query a single `Frame` option by name. The returned tuple includes the default setting and the current value.
    """
    ...

  config: configure
  """
  Declared as `config = configure`.
  """

class Label(Widget):
  """
  Label widget which can display text and bitmaps.
  """

  def configure(self, cnf: dict[str, Any] | None=None, *, activebackground: str=..., activeforeground: str=..., anchor: Literal['nw', 'n', 'ne', 'w', 'center', 'e', 'sw', 's', 'se']=..., background: str=..., bd: float | str=..., bg: str=..., bitmap: str=..., border: float | str=..., borderwidth: float | str=..., compound: Literal['top', 'left', 'center', 'right', 'bottom', 'none']=..., cursor: _Cursor=..., disabledforeground: str=..., fg: str=..., font: _FontDescription=..., foreground: str=..., height: float | str=..., highlightbackground: str=..., highlightcolor: str=..., highlightthickness: float | str=..., image: _Image | str=..., justify: Literal['left', 'center', 'right']=..., padx: float | str=..., pady: float | str=..., relief: Literal['raised', 'sunken', 'flat', 'ridge', 'solid', 'groove']=..., state: Literal['normal', 'active', 'disabled']=..., takefocus: bool | Literal[0, 1, ''] | Callable[[str], bool | None]=..., text: float | str=..., textvariable: Variable=..., underline: int=..., width: float | str=..., wraplength: float | str=...) -> dict[str, tuple[str, str, str, Any, Any]] | None:
    """
    Query or change configuration options on `Label`. Pass keyword arguments to update settings or omit them to inspect the supported options.
    """
    ...

  def configure(self, cnf: str) -> tuple[str, str, str, Any, Any]:
    """
    Query a single `Label` option by name. The returned tuple includes the default setting and the current value.
    """
    ...

  config: configure
  """
  Declared as `config = configure`.
  """

class Listbox(Widget, XView, YView):
  """
  Listbox widget which can display a list of strings.
  """

  def configure(self, cnf: dict[str, Any] | None=None, *, activestyle: Literal['dotbox', 'none', 'underline']=..., background: str=..., bd: float | str=..., bg: str=..., border: float | str=..., borderwidth: float | str=..., cursor: _Cursor=..., disabledforeground: str=..., exportselection: bool=..., fg: str=..., font: _FontDescription=..., foreground: str=..., height: int=..., highlightbackground: str=..., highlightcolor: str=..., highlightthickness: float | str=..., justify: Literal['left', 'center', 'right']=..., listvariable: Variable=..., relief: Literal['raised', 'sunken', 'flat', 'ridge', 'solid', 'groove']=..., selectbackground: str=..., selectborderwidth: float | str=..., selectforeground: str=..., selectmode: str | Literal['single', 'browse', 'multiple', 'extended']=..., setgrid: bool=..., state: Literal['normal', 'disabled']=..., takefocus: bool | Literal[0, 1, ''] | Callable[[str], bool | None]=..., width: int=..., xscrollcommand: str | Callable[[float, float], object]=..., yscrollcommand: str | Callable[[float, float], object]=...) -> dict[str, tuple[str, str, str, Any, Any]] | None:
    """
    Query or change configuration options on `Listbox`. Pass keyword arguments to update settings or omit them to inspect the supported options.
    """
    ...

  def configure(self, cnf: str) -> tuple[str, str, str, Any, Any]:
    """
    Query a single `Listbox` option by name. The returned tuple includes the default setting and the current value.
    """
    ...

  config: configure
  """
  Declared as `config = configure`.
  """

  def activate(self, index: str | int) -> None:
    """
    Activate item identified by INDEX.
    """
    ...

  def bbox(self, index: str | int) -> tuple[int, int, int, int] | None:
    """
    Return a tuple of X1,Y1,X2,Y2 coordinates for a rectangle which encloses the item identified by the given index.
    """
    ...

  def curselection(self) -> Any:
    """
    Return the indices of currently selected item.
    """
    ...

  def delete(self, first: str | int, last: str | int | None=None) -> None:
    """
    Delete items from FIRST to LAST (included).
    """
    ...

  def get(self, first: str | int, last: str | int | None=None) -> Any:
    """
    Get list of items from FIRST to LAST (included).
    """
    ...

  def index(self, index: str | int) -> int:
    """
    Return index of item identified with INDEX.
    """
    ...

  def insert(self, index: str | int, *elements: str | float) -> None:
    """
    Insert ELEMENTS at INDEX.
    """
    ...

  def nearest(self, y) -> Any:
    """
    Get index of item which is nearest to y coordinate Y.
    """
    ...

  def scan_mark(self, x, y) -> None:
    """
    Remember the current X, Y coordinates.
    """
    ...

  def scan_dragto(self, x, y) -> None:
    """
    Adjust the view of the listbox to 10 times the difference between X and Y and the coordinates given in scan_mark.
    """
    ...

  def see(self, index: str | int) -> None:
    """
    Scroll such that INDEX is visible.
    """
    ...

  def selection_anchor(self, index: str | int) -> None:
    """
    Set the fixed end oft the selection to INDEX.
    """
    ...

  select_anchor: selection_anchor
  """
  Declared as `select_anchor = selection_anchor`.
  """

  def selection_clear(self, first: str | int, last: str | int | None=None) -> None:
    """
    Clear the selection from FIRST to LAST (included).
    """
    ...

  select_clear: selection_clear
  """
  Declared as `select_clear = selection_clear`.
  """

  def selection_includes(self, index: str | int) -> Any:
    """
    Return True if INDEX is part of the selection.
    """
    ...

  select_includes: selection_includes
  """
  Declared as `select_includes = selection_includes`.
  """

  def selection_set(self, first: str | int, last: str | int | None=None) -> None:
    """
    Set the selection from FIRST to LAST (included) without changing the currently selected elements.
    """
    ...

  select_set: selection_set
  """
  Declared as `select_set = selection_set`.
  """

  def size(self) -> int:
    """
    Return the number of elements in the listbox.
    """
    ...

  def itemcget(self, index: str | int, option) -> Any:
    """
    Return the value of OPTION for item at INDEX.
    """
    ...

  def itemconfigure(self, index: str | int, cnf=None, **kw) -> Any:
    """
    Query or modify the configuration options of an item at INDEX.
    """
    ...

  itemconfig: itemconfigure
  """
  Declared as `itemconfig = itemconfigure`.
  """

class Menu(Widget):
  """
  Menu widget which allows displaying menu bars, pull-down menus and pop-up menus.
  """

  def configure(self, cnf: dict[str, Any] | None=None, *, activebackground: str=..., activeborderwidth: float | str=..., activeforeground: str=..., background: str=..., bd: float | str=..., bg: str=..., border: float | str=..., borderwidth: float | str=..., cursor: _Cursor=..., disabledforeground: str=..., fg: str=..., font: _FontDescription=..., foreground: str=..., postcommand: Callable[[], object] | str=..., relief: Literal['raised', 'sunken', 'flat', 'ridge', 'solid', 'groove']=..., selectcolor: str=..., takefocus: bool | Literal[0, 1, ''] | Callable[[str], bool | None]=..., tearoff: bool=..., tearoffcommand: Callable[[str, str], object] | str=..., title: str=..., type: Literal['menubar', 'tearoff', 'normal']=...) -> dict[str, tuple[str, str, str, Any, Any]] | None:
    """
    Query or change configuration options on `Menu`. Pass keyword arguments to update settings or omit them to inspect the supported options.
    """
    ...

  def configure(self, cnf: str) -> tuple[str, str, str, Any, Any]:
    """
    Query a single `Menu` option by name. The returned tuple includes the default setting and the current value.
    """
    ...

  config: configure
  """
  Declared as `config = configure`.
  """

  def tk_popup(self, x: int, y: int, entry: str | int='') -> None:
    """
    Post the menu at position X,Y with entry ENTRY.
    """
    ...

  def activate(self, index: str | int) -> None:
    """
    Activate entry at INDEX.
    """
    ...

  def add(self, itemType, cnf={}, **kw) -> Any:
    """
    Internal function.
    """
    ...

  def insert(self, index, itemType, cnf={}, **kw) -> Any:
    """
    Internal function.
    """
    ...

  def add_cascade(self, cnf: dict[str, Any] | None={}, *, accelerator: str=..., activebackground: str=..., activeforeground: str=..., background: str=..., bitmap: str=..., columnbreak: int=..., command: Callable[[], object] | str=..., compound: Literal['top', 'left', 'center', 'right', 'bottom', 'none']=..., font: _FontDescription=..., foreground: str=..., hidemargin: bool=..., image: _Image | str=..., label: str=..., menu: Menu=..., state: Literal['normal', 'active', 'disabled']=..., underline: int=...) -> None:
    """
    Add hierarchical menu item.
    """
    ...

  def add_checkbutton(self, cnf: dict[str, Any] | None={}, *, accelerator: str=..., activebackground: str=..., activeforeground: str=..., background: str=..., bitmap: str=..., columnbreak: int=..., command: Callable[[], object] | str=..., compound: Literal['top', 'left', 'center', 'right', 'bottom', 'none']=..., font: _FontDescription=..., foreground: str=..., hidemargin: bool=..., image: _Image | str=..., indicatoron: bool=..., label: str=..., offvalue: Any=..., onvalue: Any=..., selectcolor: str=..., selectimage: _Image | str=..., state: Literal['normal', 'active', 'disabled']=..., underline: int=..., variable: Variable=...) -> None:
    """
    Add checkbutton menu item.
    """
    ...

  def add_command(self, cnf: dict[str, Any] | None={}, *, accelerator: str=..., activebackground: str=..., activeforeground: str=..., background: str=..., bitmap: str=..., columnbreak: int=..., command: Callable[[], object] | str=..., compound: Literal['top', 'left', 'center', 'right', 'bottom', 'none']=..., font: _FontDescription=..., foreground: str=..., hidemargin: bool=..., image: _Image | str=..., label: str=..., state: Literal['normal', 'active', 'disabled']=..., underline: int=...) -> None:
    """
    Add command menu item.
    """
    ...

  def add_radiobutton(self, cnf: dict[str, Any] | None={}, *, accelerator: str=..., activebackground: str=..., activeforeground: str=..., background: str=..., bitmap: str=..., columnbreak: int=..., command: Callable[[], object] | str=..., compound: Literal['top', 'left', 'center', 'right', 'bottom', 'none']=..., font: _FontDescription=..., foreground: str=..., hidemargin: bool=..., image: _Image | str=..., indicatoron: bool=..., label: str=..., selectcolor: str=..., selectimage: _Image | str=..., state: Literal['normal', 'active', 'disabled']=..., underline: int=..., value: Any=..., variable: Variable=...) -> None:
    """
    Add radio menu item.
    """
    ...

  def add_separator(self, cnf: dict[str, Any] | None={}, *, background: str=...) -> None:
    """
    Add separator.
    """
    ...

  def insert_cascade(self, index: str | int, cnf: dict[str, Any] | None={}, *, accelerator: str=..., activebackground: str=..., activeforeground: str=..., background: str=..., bitmap: str=..., columnbreak: int=..., command: Callable[[], object] | str=..., compound: Literal['top', 'left', 'center', 'right', 'bottom', 'none']=..., font: _FontDescription=..., foreground: str=..., hidemargin: bool=..., image: _Image | str=..., label: str=..., menu: Menu=..., state: Literal['normal', 'active', 'disabled']=..., underline: int=...) -> None:
    """
    Add hierarchical menu item at INDEX.
    """
    ...

  def insert_checkbutton(self, index: str | int, cnf: dict[str, Any] | None={}, *, accelerator: str=..., activebackground: str=..., activeforeground: str=..., background: str=..., bitmap: str=..., columnbreak: int=..., command: Callable[[], object] | str=..., compound: Literal['top', 'left', 'center', 'right', 'bottom', 'none']=..., font: _FontDescription=..., foreground: str=..., hidemargin: bool=..., image: _Image | str=..., indicatoron: bool=..., label: str=..., offvalue: Any=..., onvalue: Any=..., selectcolor: str=..., selectimage: _Image | str=..., state: Literal['normal', 'active', 'disabled']=..., underline: int=..., variable: Variable=...) -> None:
    """
    Add checkbutton menu item at INDEX.
    """
    ...

  def insert_command(self, index: str | int, cnf: dict[str, Any] | None={}, *, accelerator: str=..., activebackground: str=..., activeforeground: str=..., background: str=..., bitmap: str=..., columnbreak: int=..., command: Callable[[], object] | str=..., compound: Literal['top', 'left', 'center', 'right', 'bottom', 'none']=..., font: _FontDescription=..., foreground: str=..., hidemargin: bool=..., image: _Image | str=..., label: str=..., state: Literal['normal', 'active', 'disabled']=..., underline: int=...) -> None:
    """
    Add command menu item at INDEX.
    """
    ...

  def insert_radiobutton(self, index: str | int, cnf: dict[str, Any] | None={}, *, accelerator: str=..., activebackground: str=..., activeforeground: str=..., background: str=..., bitmap: str=..., columnbreak: int=..., command: Callable[[], object] | str=..., compound: Literal['top', 'left', 'center', 'right', 'bottom', 'none']=..., font: _FontDescription=..., foreground: str=..., hidemargin: bool=..., image: _Image | str=..., indicatoron: bool=..., label: str=..., selectcolor: str=..., selectimage: _Image | str=..., state: Literal['normal', 'active', 'disabled']=..., underline: int=..., value: Any=..., variable: Variable=...) -> None:
    """
    Add radio menu item at INDEX.
    """
    ...

  def insert_separator(self, index: str | int, cnf: dict[str, Any] | None={}, *, background: str=...) -> None:
    """
    Add separator at INDEX.
    """
    ...

  def delete(self, index1: str | int, index2: str | int | None=None) -> None:
    """
    Delete menu items between INDEX1 and INDEX2 (included).
    """
    ...

  def entrycget(self, index: str | int, option: str) -> Any:
    """
    Return the value of OPTION for a menu item at INDEX.
    """
    ...

  def entryconfigure(self, index: str | int, cnf: dict[str, Any] | None=None, **kw: Any) -> dict[str, tuple[str, str, str, Any, Any]] | None:
    """
    Query or modify the configuration options of a menu item at INDEX.
    """
    ...

  entryconfig: entryconfigure
  """
  Declared as `entryconfig = entryconfigure`.
  """

  def index(self, index: str | int) -> int | None:
    """
    Return the index of a menu item identified by INDEX.
    """
    ...

  def invoke(self, index: str | int) -> Any:
    """
    Invoke a menu item identified by INDEX and execute the associated command.
    """
    ...

  def post(self, x: int, y: int) -> None:
    """
    Display a menu at position X,Y.
    """
    ...

  def type(self, index: str | int) -> Literal['cascade', 'checkbutton', 'command', 'radiobutton', 'separator']:
    """
    Return the type of the menu item at INDEX.
    """
    ...

  def unpost(self) -> None:
    """
    Unmap a menu.
    """
    ...

  def xposition(self, index: str | int) -> int:
    """
    Return the x-position of the leftmost pixel of the menu item at INDEX.
    """
    ...

  def yposition(self, index: str | int) -> int:
    """
    Return the y-position of the topmost pixel of the menu item at INDEX.
    """
    ...

class Menubutton(Widget):
  """
  Menubutton widget, obsolete since Tk8.0.
  """

  def configure(self, cnf: dict[str, Any] | None=None, *, activebackground: str=..., activeforeground: str=..., anchor: Literal['nw', 'n', 'ne', 'w', 'center', 'e', 'sw', 's', 'se']=..., background: str=..., bd: float | str=..., bg: str=..., bitmap: str=..., border: float | str=..., borderwidth: float | str=..., compound: Literal['top', 'left', 'center', 'right', 'bottom', 'none']=..., cursor: _Cursor=..., direction: Literal['above', 'below', 'left', 'right', 'flush']=..., disabledforeground: str=..., fg: str=..., font: _FontDescription=..., foreground: str=..., height: float | str=..., highlightbackground: str=..., highlightcolor: str=..., highlightthickness: float | str=..., image: _Image | str=..., indicatoron: bool=..., justify: Literal['left', 'center', 'right']=..., menu: Menu=..., padx: float | str=..., pady: float | str=..., relief: Literal['raised', 'sunken', 'flat', 'ridge', 'solid', 'groove']=..., state: Literal['normal', 'active', 'disabled']=..., takefocus: bool | Literal[0, 1, ''] | Callable[[str], bool | None]=..., text: float | str=..., textvariable: Variable=..., underline: int=..., width: float | str=..., wraplength: float | str=...) -> dict[str, tuple[str, str, str, Any, Any]] | None:
    """
    Change the options of this `Menubutton` with keyword arguments. With no arguments, return the dictionary of option descriptors.
    """
    ...

  def configure(self, cnf: str) -> tuple[str, str, str, Any, Any]:
    """
    Query a single `Menubutton` option by name. The returned tuple includes the default setting and the current value.
    """
    ...

  config: configure
  """
  Declared as `config = configure`.
  """

class Message(Widget):
  """
  Message widget to display multiline text. Obsolete since Label does it too.
  """

  def configure(self, cnf: dict[str, Any] | None=None, *, anchor: Literal['nw', 'n', 'ne', 'w', 'center', 'e', 'sw', 's', 'se']=..., aspect: int=..., background: str=..., bd: float | str=..., bg: str=..., border: float | str=..., borderwidth: float | str=..., cursor: _Cursor=..., fg: str=..., font: _FontDescription=..., foreground: str=..., highlightbackground: str=..., highlightcolor: str=..., highlightthickness: float | str=..., justify: Literal['left', 'center', 'right']=..., padx: float | str=..., pady: float | str=..., relief: Literal['raised', 'sunken', 'flat', 'ridge', 'solid', 'groove']=..., takefocus: bool | Literal[0, 1, ''] | Callable[[str], bool | None]=..., text: float | str=..., textvariable: Variable=..., width: float | str=...) -> dict[str, tuple[str, str, str, Any, Any]] | None:
    """
    Query or change configuration options on `Message`. Pass keyword arguments to update settings or omit them to inspect the supported options.
    """
    ...

  def configure(self, cnf: str) -> tuple[str, str, str, Any, Any]:
    """
    Query a single `Message` option by name. The returned tuple includes the default setting and the current value.
    """
    ...

  config: configure
  """
  Declared as `config = configure`.
  """

class Radiobutton(Widget):
  """
  Radiobutton widget which shows only one of several buttons in on-state.
  """

  def configure(self, cnf: dict[str, Any] | None=None, *, activebackground: str=..., activeforeground: str=..., anchor: Literal['nw', 'n', 'ne', 'w', 'center', 'e', 'sw', 's', 'se']=..., background: str=..., bd: float | str=..., bg: str=..., bitmap: str=..., border: float | str=..., borderwidth: float | str=..., command: str | Callable[[], Any]=..., compound: Literal['top', 'left', 'center', 'right', 'bottom', 'none']=..., cursor: _Cursor=..., disabledforeground: str=..., fg: str=..., font: _FontDescription=..., foreground: str=..., height: float | str=..., highlightbackground: str=..., highlightcolor: str=..., highlightthickness: float | str=..., image: _Image | str=..., indicatoron: bool=..., justify: Literal['left', 'center', 'right']=..., offrelief: Literal['raised', 'sunken', 'flat', 'ridge', 'solid', 'groove']=..., overrelief: Literal['raised', 'sunken', 'flat', 'ridge', 'solid', 'groove', '']=..., padx: float | str=..., pady: float | str=..., relief: Literal['raised', 'sunken', 'flat', 'ridge', 'solid', 'groove']=..., selectcolor: str=..., selectimage: _Image | str=..., state: Literal['normal', 'active', 'disabled']=..., takefocus: bool | Literal[0, 1, ''] | Callable[[str], bool | None]=..., text: float | str=..., textvariable: Variable=..., tristateimage: _Image | str=..., tristatevalue: Any=..., underline: int=..., value: Any=..., variable: Variable | Literal['']=..., width: float | str=..., wraplength: float | str=...) -> dict[str, tuple[str, str, str, Any, Any]] | None:
    """
    Change the options of this `Radiobutton` with keyword arguments. With no arguments, return the dictionary of option descriptors.
    """
    ...

  def configure(self, cnf: str) -> tuple[str, str, str, Any, Any]:
    """
    Query a single `Radiobutton` option by name. The returned tuple includes the default setting and the current value.
    """
    ...

  config: configure
  """
  Declared as `config = configure`.
  """

  def deselect(self) -> None:
    """
    Put the button in off-state.
    """
    ...

  def flash(self) -> None:
    """
    Flash the button.
    """
    ...

  def invoke(self) -> Any:
    """
    Toggle the button and invoke a command if given as option.
    """
    ...

  def select(self) -> None:
    """
    Put the button in on-state.
    """
    ...

class Scale(Widget):
  """
  Scale widget which can display a numerical scale.
  """

  def configure(self, cnf: dict[str, Any] | None=None, *, activebackground: str=..., background: str=..., bd: float | str=..., bg: str=..., bigincrement: float=..., border: float | str=..., borderwidth: float | str=..., command: str | Callable[[str], object]=..., cursor: _Cursor=..., digits: int=..., fg: str=..., font: _FontDescription=..., foreground: str=..., from_: float=..., highlightbackground: str=..., highlightcolor: str=..., highlightthickness: float | str=..., label: str=..., length: float | str=..., orient: Literal['horizontal', 'vertical']=..., relief: Literal['raised', 'sunken', 'flat', 'ridge', 'solid', 'groove']=..., repeatdelay: int=..., repeatinterval: int=..., resolution: float=..., showvalue: bool=..., sliderlength: float | str=..., sliderrelief: Literal['raised', 'sunken', 'flat', 'ridge', 'solid', 'groove']=..., state: Literal['normal', 'active', 'disabled']=..., takefocus: bool | Literal[0, 1, ''] | Callable[[str], bool | None]=..., tickinterval: float=..., to: float=..., troughcolor: str=..., variable: IntVar | DoubleVar=..., width: float | str=...) -> dict[str, tuple[str, str, str, Any, Any]] | None:
    """
    Query or change configuration options on `Scale`. Pass keyword arguments to update settings or omit them to inspect the supported options.
    """
    ...

  def configure(self, cnf: str) -> tuple[str, str, str, Any, Any]:
    """
    Query a single `Scale` option by name. The returned tuple includes the default setting and the current value.
    """
    ...

  config: configure
  """
  Declared as `config = configure`.
  """

  def get(self) -> float:
    """
    Get the current value as integer or float.
    """
    ...

  def set(self, value) -> None:
    """
    Set the value to VALUE.
    """
    ...

  def coords(self, value: float | None=None) -> tuple[int, int]:
    """
    Return a tuple (X,Y) of the point along the centerline of the trough that corresponds to VALUE or the current value if None is given.
    """
    ...

  def identify(self, x, y) -> Literal['', 'slider', 'trough1', 'trough2']:
    """
    Return where the point X,Y lies. Valid return values are "slider", "though1" and "though2".
    """
    ...

class Scrollbar(Widget):
  """
  Scrollbar widget which displays a slider at a certain position.
  """

  def configure(self, cnf: dict[str, Any] | None=None, *, activebackground: str=..., activerelief: Literal['raised', 'sunken', 'flat', 'ridge', 'solid', 'groove']=..., background: str=..., bd: float | str=..., bg: str=..., border: float | str=..., borderwidth: float | str=..., command: Callable[..., tuple[float, float] | None] | str=..., cursor: _Cursor=..., elementborderwidth: float | str=..., highlightbackground: str=..., highlightcolor: str=..., highlightthickness: float | str=..., jump: bool=..., orient: Literal['horizontal', 'vertical']=..., relief: Literal['raised', 'sunken', 'flat', 'ridge', 'solid', 'groove']=..., repeatdelay: int=..., repeatinterval: int=..., takefocus: bool | Literal[0, 1, ''] | Callable[[str], bool | None]=..., troughcolor: str=..., width: float | str=...) -> dict[str, tuple[str, str, str, Any, Any]] | None:
    """
    Query or change configuration options on `Scrollbar`. Pass keyword arguments to update settings or omit them to inspect the supported options.
    """
    ...

  def configure(self, cnf: str) -> tuple[str, str, str, Any, Any]:
    """
    Query a single `Scrollbar` option by name. The returned tuple includes the default setting and the current value.
    """
    ...

  config: configure
  """
  Declared as `config = configure`.
  """

  def activate(self, index=None) -> Any:
    """
    Marks the element indicated by index as active. The only index values understood by this method are "arrow1", "slider", or "arrow2". If any other value is specified then no element of the scrollbar will be active. If index is not specified, the method returns the name of the element that is currently active, or None if no element is active.
    """
    ...

  def delta(self, deltax: int, deltay: int) -> float:
    """
    Return the fractional change of the scrollbar setting if it would be moved by DELTAX or DELTAY pixels.
    """
    ...

  def fraction(self, x: int, y: int) -> float:
    """
    Return the fractional value which corresponds to a slider position of X,Y.
    """
    ...

  def identify(self, x: int, y: int) -> Literal['arrow1', 'arrow2', 'slider', 'trough1', 'trough2', '']:
    """
    Return the element under position X,Y as one of "arrow1","slider","arrow2" or "".
    """
    ...

  def get(self) -> tuple[float, float, float, float] | tuple[float, float]:
    """
    Return the current fractional values (upper and lower end) of the slider position.
    """
    ...

  def set(self, first: float | str, last: float | str) -> None:
    """
    Set the fractional values of the slider position (upper and lower ends as value between 0 and 1).
    """
    ...

class Text(Widget, XView, YView):
  """
  Text widget which can display text in various forms.
  """

  def configure(self, cnf: dict[str, Any] | None=None, *, autoseparators: bool=..., background: str=..., bd: float | str=..., bg: str=..., blockcursor: bool=..., border: float | str=..., borderwidth: float | str=..., cursor: _Cursor=..., endline: int | Literal['']=..., exportselection: bool=..., fg: str=..., font: _FontDescription=..., foreground: str=..., height: float | str=..., highlightbackground: str=..., highlightcolor: str=..., highlightthickness: float | str=..., inactiveselectbackground: str=..., insertbackground: str=..., insertborderwidth: float | str=..., insertofftime: int=..., insertontime: int=..., insertunfocussed: Literal['none', 'hollow', 'solid']=..., insertwidth: float | str=..., maxundo: int=..., padx: float | str=..., pady: float | str=..., relief: Literal['raised', 'sunken', 'flat', 'ridge', 'solid', 'groove']=..., selectbackground: str=..., selectborderwidth: float | str=..., selectforeground: str=..., setgrid: bool=..., spacing1: float | str=..., spacing2: float | str=..., spacing3: float | str=..., startline: int | Literal['']=..., state: Literal['normal', 'disabled']=..., tabs: float | str | tuple[float | str, ...]=..., tabstyle: Literal['tabular', 'wordprocessor']=..., takefocus: bool | Literal[0, 1, ''] | Callable[[str], bool | None]=..., undo: bool=..., width: int=..., wrap: Literal['none', 'char', 'word']=..., xscrollcommand: str | Callable[[float, float], object]=..., yscrollcommand: str | Callable[[float, float], object]=...) -> dict[str, tuple[str, str, str, Any, Any]] | None:
    """
    Change the options of this `Text` with keyword arguments. With no arguments, return the dictionary of option descriptors.
    """
    ...

  def configure(self, cnf: str) -> tuple[str, str, str, Any, Any]:
    """
    Query a single `Text` option by name. The returned tuple includes the default setting and the current value.
    """
    ...

  config: configure
  """
  Declared as `config = configure`.
  """

  def bbox(self, index: str | float | _tkinter.Tcl_Obj | Widget) -> tuple[int, int, int, int] | None:
    """
    Return a tuple of (x,y,width,height) which gives the bounding box of the visible part of the character at the given index.
    """
    ...

  def compare(self, index1: str | float | _tkinter.Tcl_Obj | Widget, op: Literal['<', '<=', '==', '>=', '>', '!='], index2: str | float | _tkinter.Tcl_Obj | Widget) -> bool:
    """
    Return whether between index INDEX1 and index INDEX2 the relation OP is satisfied. OP is one of <, <=, ==, >=, >, or !=.
    """
    ...

  def count(self, index1: str | float | _tkinter.Tcl_Obj | Widget, index2: str | float | _tkinter.Tcl_Obj | Widget, *, return_ints: Literal[True]) -> int:
    """
    Counts the number of relevant things between the two indices.
    """
    ...

  def count(self, index1: str | float | _tkinter.Tcl_Obj | Widget, index2: str | float | _tkinter.Tcl_Obj | Widget, arg: _WhatToCount | Literal['update'], /, *, return_ints: Literal[True]) -> int:
    """
    Counts the number of relevant things between the two indices.
    """
    ...

  def count(self, index1: str | float | _tkinter.Tcl_Obj | Widget, index2: str | float | _tkinter.Tcl_Obj | Widget, arg1: Literal['update'], arg2: _WhatToCount, /, *, return_ints: Literal[True]) -> int:
    """
    Counts the number of relevant things between the two indices.
    """
    ...

  def count(self, index1: str | float | _tkinter.Tcl_Obj | Widget, index2: str | float | _tkinter.Tcl_Obj | Widget, arg1: _WhatToCount, arg2: Literal['update'], /, *, return_ints: Literal[True]) -> int:
    """
    Counts the number of relevant things between the two indices.
    """
    ...

  def count(self, index1: str | float | _tkinter.Tcl_Obj | Widget, index2: str | float | _tkinter.Tcl_Obj | Widget, arg1: _WhatToCount, arg2: _WhatToCount, /, *, return_ints: Literal[True]) -> tuple[int, int]:
    """
    Counts the number of relevant things between the two indices.
    """
    ...

  def count(self, index1: str | float | _tkinter.Tcl_Obj | Widget, index2: str | float | _tkinter.Tcl_Obj | Widget, arg1: _WhatToCount | Literal['update'], arg2: _WhatToCount | Literal['update'], arg3: _WhatToCount | Literal['update'], /, *args: _WhatToCount | Literal['update'], return_ints: Literal[True]) -> tuple[int, ...]:
    """
    Counts the number of relevant things between the two indices.
    """
    ...

  def count(self, index1: str | float | _tkinter.Tcl_Obj | Widget, index2: str | float | _tkinter.Tcl_Obj | Widget, *, return_ints: Literal[False]=False) -> tuple[int] | None:
    """
    Counts the number of relevant things between the two indices.
    """
    ...

  def count(self, index1: str | float | _tkinter.Tcl_Obj | Widget, index2: str | float | _tkinter.Tcl_Obj | Widget, arg: _WhatToCount | Literal['update'], /, *, return_ints: Literal[False]=False) -> tuple[int] | None:
    """
    Counts the number of relevant things between the two indices.
    """
    ...

  def count(self, index1: str | float | _tkinter.Tcl_Obj | Widget, index2: str | float | _tkinter.Tcl_Obj | Widget, arg1: Literal['update'], arg2: _WhatToCount, /, *, return_ints: Literal[False]=False) -> int | None:
    """
    Counts the number of relevant things between the two indices.
    """
    ...

  def count(self, index1: str | float | _tkinter.Tcl_Obj | Widget, index2: str | float | _tkinter.Tcl_Obj | Widget, arg1: _WhatToCount, arg2: Literal['update'], /, *, return_ints: Literal[False]=False) -> int | None:
    """
    Counts the number of relevant things between the two indices.
    """
    ...

  def count(self, index1: str | float | _tkinter.Tcl_Obj | Widget, index2: str | float | _tkinter.Tcl_Obj | Widget, arg1: _WhatToCount, arg2: _WhatToCount, /, *, return_ints: Literal[False]=False) -> tuple[int, int]:
    """
    Counts the number of relevant things between the two indices.
    """
    ...

  def count(self, index1: str | float | _tkinter.Tcl_Obj | Widget, index2: str | float | _tkinter.Tcl_Obj | Widget, arg1: _WhatToCount | Literal['update'], arg2: _WhatToCount | Literal['update'], arg3: _WhatToCount | Literal['update'], /, *args: _WhatToCount | Literal['update'], return_ints: Literal[False]=False) -> tuple[int, ...]:
    """
    Counts the number of relevant things between the two indices.
    """
    ...

  def count(self, index1: str | float | _tkinter.Tcl_Obj | Widget, index2: str | float | _tkinter.Tcl_Obj | Widget) -> tuple[int] | None:
    """
    Counts the number of relevant things between the two indices.
    """
    ...

  def count(self, index1: str | float | _tkinter.Tcl_Obj | Widget, index2: str | float | _tkinter.Tcl_Obj | Widget, arg: _WhatToCount | Literal['update'], /) -> tuple[int] | None:
    """
    Counts the number of relevant things between the two indices.
    """
    ...

  def count(self, index1: str | float | _tkinter.Tcl_Obj | Widget, index2: str | float | _tkinter.Tcl_Obj | Widget, arg1: Literal['update'], arg2: _WhatToCount, /) -> int | None:
    """
    Counts the number of relevant things between the two indices.
    """
    ...

  def count(self, index1: str | float | _tkinter.Tcl_Obj | Widget, index2: str | float | _tkinter.Tcl_Obj | Widget, arg1: _WhatToCount, arg2: Literal['update'], /) -> int | None:
    """
    Counts the number of relevant things between the two indices.
    """
    ...

  def count(self, index1: str | float | _tkinter.Tcl_Obj | Widget, index2: str | float | _tkinter.Tcl_Obj | Widget, arg1: _WhatToCount, arg2: _WhatToCount, /) -> tuple[int, int]:
    """
    Counts the number of relevant things between the two indices.
    """
    ...

  def count(self, index1: str | float | _tkinter.Tcl_Obj | Widget, index2: str | float | _tkinter.Tcl_Obj | Widget, arg1: _WhatToCount | Literal['update'], arg2: _WhatToCount | Literal['update'], arg3: _WhatToCount | Literal['update'], /, *args: _WhatToCount | Literal['update']) -> tuple[int, ...]:
    """
    Counts the number of relevant things between the two indices.
    """
    ...

  def debug(self, boolean: None=None) -> bool:
    """
    Turn on the internal consistency checks of the B-Tree inside the text widget according to BOOLEAN.
    """
    ...

  def debug(self, boolean: bool) -> None:
    """
    Turn on the internal consistency checks of the B-Tree inside the text widget according to BOOLEAN.
    """
    ...

  def delete(self, index1: str | float | _tkinter.Tcl_Obj | Widget, index2: str | float | _tkinter.Tcl_Obj | Widget | None=None) -> None:
    """
    Delete the characters between INDEX1 and INDEX2 (not included).
    """
    ...

  def dlineinfo(self, index: str | float | _tkinter.Tcl_Obj | Widget) -> tuple[int, int, int, int, int] | None:
    """
    Return tuple (x,y,width,height,baseline) giving the bounding box and baseline position of the visible part of the line containing the character at INDEX.
    """
    ...

  def dump(self, index1: str | float | _tkinter.Tcl_Obj | Widget, index2: str | float | _tkinter.Tcl_Obj | Widget | None=None, command: None=None, *, all: bool=..., image: bool=..., mark: bool=..., tag: bool=..., text: bool=..., window: bool=...) -> list[tuple[str, str, str]]:
    """
    Return the contents of the widget between index1 and index2.
    """
    ...

  def dump(self, index1: str | float | _tkinter.Tcl_Obj | Widget, index2: str | float | _tkinter.Tcl_Obj | Widget | None, command: Callable[[str, str, str], object] | str, *, all: bool=..., image: bool=..., mark: bool=..., tag: bool=..., text: bool=..., window: bool=...) -> None:
    """
    Return the contents of the widget between index1 and index2.
    """
    ...

  def dump(self, index1: str | float | _tkinter.Tcl_Obj | Widget, index2: str | float | _tkinter.Tcl_Obj | Widget | None=None, *, command: Callable[[str, str, str], object] | str, all: bool=..., image: bool=..., mark: bool=..., tag: bool=..., text: bool=..., window: bool=...) -> None:
    """
    Return the contents of the widget between index1 and index2.
    """
    ...

  def edit(self, *args) -> Any:
    """
    Internal method
    """
    ...

  def edit_modified(self, arg: None=None) -> bool:
    """
    Get or Set the modified flag
    """
    ...

  def edit_modified(self, arg: bool) -> None:
    """
    Get or Set the modified flag
    """
    ...

  def edit_redo(self) -> None:
    """
    Redo the last undone edit
    """
    ...

  def edit_reset(self) -> None:
    """
    Clears the undo and redo stacks
    """
    ...

  def edit_separator(self) -> None:
    """
    Inserts a separator (boundary) on the undo stack.
    """
    ...

  def edit_undo(self) -> None:
    """
    Undoes the last edit action
    """
    ...

  def get(self, index1: str | float | _tkinter.Tcl_Obj | Widget, index2: str | float | _tkinter.Tcl_Obj | Widget | None=None) -> str:
    """
    Return the text from INDEX1 to INDEX2 (not included).
    """
    ...

  def image_cget(self, index: str | float | _tkinter.Tcl_Obj | Widget, option: Literal['image', 'name']) -> str:
    """
    Return the value of OPTION of an embedded image at INDEX.
    """
    ...

  def image_cget(self, index: str | float | _tkinter.Tcl_Obj | Widget, option: Literal['padx', 'pady']) -> int:
    """
    Return the value of OPTION of an embedded image at INDEX.
    """
    ...

  def image_cget(self, index: str | float | _tkinter.Tcl_Obj | Widget, option: Literal['align']) -> Literal['baseline', 'bottom', 'center', 'top']:
    """
    Return the value of OPTION of an embedded image at INDEX.
    """
    ...

  def image_cget(self, index: str | float | _tkinter.Tcl_Obj | Widget, option: str) -> Any:
    """
    Return the value of OPTION of an embedded image at INDEX.
    """
    ...

  def image_configure(self, index: str | float | _tkinter.Tcl_Obj | Widget, cnf: str) -> tuple[str, str, str, str, str | int]:
    """
    Query or modify the configuration options of an embedded image at INDEX.
    """
    ...

  def image_configure(self, index: str | float | _tkinter.Tcl_Obj | Widget, cnf: dict[str, Any] | None=None, *, align: Literal['baseline', 'bottom', 'center', 'top']=..., image: _Image | str=..., name: str=..., padx: float | str=..., pady: float | str=...) -> dict[str, tuple[str, str, str, str, str | int]] | None:
    """
    Query or modify the configuration options of an embedded image at INDEX.
    """
    ...

  def image_create(self, index: str | float | _tkinter.Tcl_Obj | Widget, cnf: dict[str, Any] | None={}, *, align: Literal['baseline', 'bottom', 'center', 'top']=..., image: _Image | str=..., name: str=..., padx: float | str=..., pady: float | str=...) -> str:
    """
    Create an embedded image at INDEX.
    """
    ...

  def image_names(self) -> tuple[str, ...]:
    """
    Return all names of embedded images in this widget.
    """
    ...

  def index(self, index: str | float | _tkinter.Tcl_Obj | Widget) -> str:
    """
    Return the index in the form line.char for INDEX.
    """
    ...

  def insert(self, index: str | float | _tkinter.Tcl_Obj | Widget, chars: str, *args: str | list[str] | tuple[str, ...]) -> None:
    """
    Insert CHARS before the characters at INDEX. An additional tag can be given in ARGS. Additional CHARS and tags can follow in ARGS.
    """
    ...

  def mark_gravity(self, markName: str, direction: None=None) -> Literal['left', 'right']:
    """
    Change the gravity of a mark MARKNAME to DIRECTION (LEFT or RIGHT). Return the current value if None is given for DIRECTION.
    """
    ...

  def mark_gravity(self, markName: str, direction: Literal['left', 'right']) -> None:
    """
    Change the gravity of a mark MARKNAME to DIRECTION (LEFT or RIGHT). Return the current value if None is given for DIRECTION.
    """
    ...

  def mark_names(self) -> tuple[str, ...]:
    """
    Return all mark names.
    """
    ...

  def mark_set(self, markName: str, index: str | float | _tkinter.Tcl_Obj | Widget) -> None:
    """
    Set mark MARKNAME before the character at INDEX.
    """
    ...

  def mark_unset(self, *markNames: str) -> None:
    """
    Delete all marks in MARKNAMES.
    """
    ...

  def mark_next(self, index: str | float | _tkinter.Tcl_Obj | Widget) -> str | None:
    """
    Return the name of the next mark after INDEX.
    """
    ...

  def mark_previous(self, index: str | float | _tkinter.Tcl_Obj | Widget) -> str | None:
    """
    Return the name of the previous mark before INDEX.
    """
    ...

  def peer_create(self, newPathName: str | Text, cnf: dict[str, Any]={}, **kw) -> None:
    """
    Creates a peer text widget with the given newPathName, and any optional standard configuration options. By default the peer will have the same start and end line as the parent widget, but these can be overridden with the standard configuration options.
    """
    ...

  def peer_names(self) -> tuple[_tkinter.Tcl_Obj, ...]:
    """
    Returns a list of peers of this widget (this does not include the widget itself).
    """
    ...

  def replace(self, index1: str | float | _tkinter.Tcl_Obj | Widget, index2: str | float | _tkinter.Tcl_Obj | Widget, chars: str, *args: str | list[str] | tuple[str, ...]) -> None:
    """
    Replaces the range of characters between index1 and index2 with the given characters and tags specified by args.
    """
    ...

  def scan_mark(self, x: int, y: int) -> None:
    """
    Remember the current X, Y coordinates.
    """
    ...

  def scan_dragto(self, x: int, y: int) -> None:
    """
    Adjust the view of the text to 10 times the difference between X and Y and the coordinates given in scan_mark.
    """
    ...

  def search(self, pattern: str, index: str | float | _tkinter.Tcl_Obj | Widget, stopindex: str | float | _tkinter.Tcl_Obj | Widget | None=None, forwards: bool | None=None, backwards: bool | None=None, exact: bool | None=None, regexp: bool | None=None, nocase: bool | None=None, count: Variable | None=None, elide: bool | None=None, *, nolinestop: bool | None=None, strictlimits: bool | None=None) -> str:
    """
    Search PATTERN beginning from INDEX until STOPINDEX. Return the index of the first character of a match or an empty string.
    """
    ...

  def search_all(self, pattern: str, index: str | float | _tkinter.Tcl_Obj | Widget, stopindex: str | float | _tkinter.Tcl_Obj | Widget | None=None, *, forwards: bool | None=None, backwards: bool | None=None, exact: bool | None=None, regexp: bool | None=None, nocase: bool | None=None, count: Variable | None=None, elide: bool | None=None, nolinestop: bool | None=None, overlap: bool | None=None, strictlimits: bool | None=None) -> tuple[_tkinter.Tcl_Obj, ...]:
    """
    Return the matching ranges in the text widget. Supply the search bounds to restrict the scan.
    """
    ...

  def search(self, pattern: str, index: str | float | _tkinter.Tcl_Obj | Widget, stopindex: str | float | _tkinter.Tcl_Obj | Widget | None=None, forwards: bool | None=None, backwards: bool | None=None, exact: bool | None=None, regexp: bool | None=None, nocase: bool | None=None, count: Variable | None=None, elide: bool | None=None) -> str:
    """
    Search PATTERN beginning from INDEX until STOPINDEX. Return the index of the first character of a match or an empty string.
    """
    ...

  def see(self, index: str | float | _tkinter.Tcl_Obj | Widget) -> None:
    """
    Scroll such that the character at INDEX is visible.
    """
    ...

  def tag_add(self, tagName: str, index1: str | float | _tkinter.Tcl_Obj | Widget, *args: str | float | _tkinter.Tcl_Obj | Widget) -> None:
    """
    Add tag TAGNAME to all characters between INDEX1 and index2 in ARGS. Additional pairs of indices may follow in ARGS.
    """
    ...

  def tag_bind(self, tagName: str, sequence: str | None, func: Callable[[Event[Text]], object] | None, add: Literal['', '+'] | bool | None=None) -> str:
    """
    Bind to all characters with TAGNAME at event SEQUENCE a call to function FUNC.
    """
    ...

  def tag_bind(self, tagName: str, sequence: str | None, func: str, add: Literal['', '+'] | bool | None=None) -> None:
    """
    Bind to all characters with TAGNAME at event SEQUENCE a call to function FUNC.
    """
    ...

  def tag_unbind(self, tagName: str, sequence: str, funcid: str | None=None) -> None:
    """
    Unbind for all characters with TAGNAME for event SEQUENCE the function identified with FUNCID.
    """
    ...

  def tag_cget(self, tagName: str, option: str) -> Any:
    """
    Return the value of OPTION for tag TAGNAME.
    """
    ...

  def tag_configure(self, tagName: str, cnf: dict[str, Any] | None=None, *, background: str=..., bgstipple: str=..., borderwidth: float | str=..., border: float | str=..., elide: bool=..., fgstipple: str=..., font: _FontDescription=..., foreground: str=..., justify: Literal['left', 'right', 'center']=..., lmargin1: float | str=..., lmargin2: float | str=..., lmargincolor: str=..., offset: float | str=..., overstrike: bool=..., overstrikefg: str=..., relief: Literal['raised', 'sunken', 'flat', 'ridge', 'solid', 'groove']=..., rmargin: float | str=..., rmargincolor: str=..., selectbackground: str=..., selectforeground: str=..., spacing1: float | str=..., spacing2: float | str=..., spacing3: float | str=..., tabs: Any=..., tabstyle: Literal['tabular', 'wordprocessor']=..., underline: bool=..., underlinefg: str=..., wrap: Literal['none', 'char', 'word']=...) -> dict[str, tuple[str, str, str, Any, Any]] | None:
    """
    Query or modify the configuration options of a tag TAGNAME.
    """
    ...

  def tag_configure(self, tagName: str, cnf: str) -> tuple[str, str, str, Any, Any]:
    """
    Query or modify the configuration options of a tag TAGNAME.
    """
    ...

  tag_config: tag_configure
  """
  Declared as `tag_config = tag_configure`.
  """

  def tag_delete(self, first_tag_name: str, /, *tagNames: str) -> None:
    """
    Delete all tags in TAGNAMES.
    """
    ...

  def tag_lower(self, tagName: str, belowThis: str | None=None) -> None:
    """
    Change the priority of tag TAGNAME such that it is lower than the priority of BELOWTHIS.
    """
    ...

  def tag_names(self, index: str | float | _tkinter.Tcl_Obj | Widget | None=None) -> tuple[str, ...]:
    """
    Return a list of all tag names.
    """
    ...

  def tag_nextrange(self, tagName: str, index1: str | float | _tkinter.Tcl_Obj | Widget, index2: str | float | _tkinter.Tcl_Obj | Widget | None=None) -> tuple[str, str] | tuple[()]:
    """
    Return a list of start and end index for the first sequence of characters between INDEX1 and INDEX2 which all have tag TAGNAME. The text is searched forward from INDEX1.
    """
    ...

  def tag_prevrange(self, tagName: str, index1: str | float | _tkinter.Tcl_Obj | Widget, index2: str | float | _tkinter.Tcl_Obj | Widget | None=None) -> tuple[str, str] | tuple[()]:
    """
    Return a list of start and end index for the first sequence of characters between INDEX1 and INDEX2 which all have tag TAGNAME. The text is searched backwards from INDEX1.
    """
    ...

  def tag_raise(self, tagName: str, aboveThis: str | None=None) -> None:
    """
    Change the priority of tag TAGNAME such that it is higher than the priority of ABOVETHIS.
    """
    ...

  def tag_ranges(self, tagName: str) -> tuple[_tkinter.Tcl_Obj, ...]:
    """
    Return a list of ranges of text which have tag TAGNAME.
    """
    ...

  def tag_remove(self, tagName: str, index1: str | float | _tkinter.Tcl_Obj | Widget, index2: str | float | _tkinter.Tcl_Obj | Widget | None=None) -> None:
    """
    Remove tag TAGNAME from all characters between INDEX1 and INDEX2.
    """
    ...

  def window_cget(self, index: str | float | _tkinter.Tcl_Obj | Widget, option: Literal['padx', 'pady']) -> int:
    """
    Return the value of OPTION of an embedded window at INDEX.
    """
    ...

  def window_cget(self, index: str | float | _tkinter.Tcl_Obj | Widget, option: Literal['stretch']) -> bool:
    """
    Return the value of OPTION of an embedded window at INDEX.
    """
    ...

  def window_cget(self, index: str | float | _tkinter.Tcl_Obj | Widget, option: Literal['align']) -> Literal['baseline', 'bottom', 'center', 'top']:
    """
    Return the value of OPTION of an embedded window at INDEX.
    """
    ...

  def window_cget(self, index: str | float | _tkinter.Tcl_Obj | Widget, option: Literal['create', 'window']) -> str:
    """
    Return the value of OPTION of an embedded window at INDEX.
    """
    ...

  def window_cget(self, index: str | float | _tkinter.Tcl_Obj | Widget, option: str) -> Any:
    """
    Return the value of OPTION of an embedded window at INDEX.
    """
    ...

  def window_configure(self, index: str | float | _tkinter.Tcl_Obj | Widget, cnf: str) -> tuple[str, str, str, str, str | int]:
    """
    Query or modify the configuration options of an embedded window at INDEX.
    """
    ...

  def window_configure(self, index: str | float | _tkinter.Tcl_Obj | Widget, cnf: dict[str, Any] | None=None, *, align: Literal['baseline', 'bottom', 'center', 'top']=..., create: str=..., padx: float | str=..., pady: float | str=..., stretch: bool | Literal[0, 1]=..., window: Misc | str=...) -> dict[str, tuple[str, str, str, str, str | int]] | None:
    """
    Query or modify the configuration options of an embedded window at INDEX.
    """
    ...

  window_config: window_configure
  """
  Declared as `window_config = window_configure`.
  """

  def window_create(self, index: str | float | _tkinter.Tcl_Obj | Widget, cnf: dict[str, Any] | None={}, *, align: Literal['baseline', 'bottom', 'center', 'top']=..., create: str=..., padx: float | str=..., pady: float | str=..., stretch: bool | Literal[0, 1]=..., window: Misc | str=...) -> None:
    """
    Create a window at INDEX.
    """
    ...

  def window_names(self) -> tuple[str, ...]:
    """
    Return all names of embedded windows in this widget.
    """
    ...

  def yview_pickplace(self, *what) -> Any:
    """
    Obsolete function, use see.
    """
    ...

class OptionMenu(Menubutton):
  """
  OptionMenu which allows the user to select a value from a menu.
  """

  menuname: Incomplete
  """
  Read `value.menuname` on a `OptionMenu` instance. The annotated type is `Incomplete`.
  """

class Image:
  """
  Base class for Tk images. *imgtype* is the Tk image type, one of `'photo'` or `'bitmap'`. An image is a named object that can be displayed by widgets through their *image* option; deleting all references to the `!Image` object deletes the underlying Tk image. Usually you create a `PhotoImage` or `BitmapImage` rather than an `!Image` directly.
  """

  name: Incomplete
  """
  Read `value.name` on a `Image` instance. The annotated type is `Incomplete`.
  """

  tk: _tkinter.TkappType
  """
  Read `value.tk` on a `Image` instance. The annotated type is `_tkinter.TkappType`.
  """

  configure: Incomplete
  """
  Modify one or more configuration options of the image. The valid options depend on the image type; see `PhotoImage` and
  """

  config: Incomplete
  """
  Read `value.config` on a `Image` instance. The annotated type is `Incomplete`.
  """

  def type(self) -> Any:
    """
    Return the type of the image, e.g. "photo" or "bitmap".
    """
    ...

  def width(self) -> int:
    """
    Return the width of the image, in pixels.
    """
    ...

  def height(self) -> int:
    """
    Return the height of the image, in pixels.
    """
    ...

class PhotoImage(Image):
  """
  A full-color image (the Tk `photo` image type), stored internally with a varying degree of transparency per pixel. It can read and write GIF, PPM/PGM and (in Tk 8.6 and later) PNG files, read SVG files (in Tk 9.0 and later), and be drawn in widgets. Inherits from `Image`.
  """

  def configure(self, *, data: str | bytes=..., format: str=..., file: StrOrBytesPath=..., gamma: float=..., height: int=..., palette: int | str=..., width: int=...) -> None:
    """
    Configure the image.
    """
    ...

  config: configure
  """
  Declared as `config = configure`.
  """

  def blank(self) -> None:
    """
    Display a transparent image.
    """
    ...

  def cget(self, option: str) -> str:
    """
    Return the value of OPTION.
    """
    ...

  def copy(self, *, from_coords: Iterable[int] | None=None, zoom: int | tuple[int, int] | list[int] | None=None, subsample: int | tuple[int, int] | list[int] | None=None) -> PhotoImage:
    """
    Return a new PhotoImage with the same image as this widget.
    """
    ...

  def subsample(self, x: int, y: int | Literal['']='', *, from_coords: Iterable[int] | None=None) -> PhotoImage:
    """
    Return a new PhotoImage based on the same image as this widget but use only every Xth or Yth pixel. If Y is not given, the default value is the same as X.
    """
    ...

  def zoom(self, x: int, y: int | Literal['']='', *, from_coords: Iterable[int] | None=None) -> PhotoImage:
    """
    Return a new PhotoImage with the same image as this widget but zoom it with a factor of X in the X direction and Y in the Y direction. If Y is not given, the default value is the same as X.
    """
    ...

  def copy_replace(self, sourceImage: PhotoImage | str, *, from_coords: Iterable[int] | None=None, to: Iterable[int] | None=None, shrink: bool=False, zoom: int | tuple[int, int] | list[int] | None=None, subsample: int | tuple[int, int] | list[int] | None=None, compositingrule: Literal['overlay', 'set'] | None=None) -> None:
    """
    Copy a region from the source image (which must be a PhotoImage) to this image, possibly with pixel zooming and/or subsampling. If no options are specified, this command copies the whole of the source image into this image, starting at coordinates (0, 0).
    """
    ...

  def copy(self) -> PhotoImage:
    """
    Return a new PhotoImage with the same image as this widget.
    """
    ...

  def zoom(self, x: int, y: int | Literal['']='') -> PhotoImage:
    """
    Return a new PhotoImage with the same image as this widget but zoom it with a factor of X in the X direction and Y in the Y direction. If Y is not given, the default value is the same as X.
    """
    ...

  def subsample(self, x: int, y: int | Literal['']='') -> PhotoImage:
    """
    Return a new PhotoImage based on the same image as this widget but use only every Xth or Yth pixel. If Y is not given, the default value is the same as X.
    """
    ...

  def get(self, x: int, y: int) -> tuple[int, int, int]:
    """
    Return the color (red, green, blue) of the pixel at X,Y.
    """
    ...

  def put(self, data: str | bytes | list[str] | list[list[str]] | list[tuple[str, ...]] | tuple[str, ...] | tuple[list[str], ...] | tuple[tuple[str, ...], ...], to: tuple[int, int] | tuple[int, int, int, int] | None=None) -> None:
    """
    Put row formatted colors to image starting from position TO, e.g. image.put("{red green} {blue yellow}", to=(4,6))
    """
    ...

  def read(self, filename: StrOrBytesPath, format: str | None=None, *, from_coords: Iterable[int] | None=None, to: Iterable[int] | None=None, shrink: bool=False) -> None:
    """
    Reads image data from the file named FILENAME into the image.
    """
    ...

  def write(self, filename: StrOrBytesPath, format: str | None=None, from_coords: Iterable[int] | None=None, *, background: str | None=None, grayscale: bool=False) -> None:
    """
    Writes image data from the image to a file named FILENAME.
    """
    ...

  def data(self, format: str, *, from_coords: Iterable[int] | None=None, background: str | None=None, grayscale: bool=False) -> bytes:
    """
    Returns image data.
    """
    ...

  def data(self, format: None=None, *, from_coords: Iterable[int] | None=None, background: str | None=None, grayscale: bool=False) -> tuple[str, ...]:
    """
    Returns image data.
    """
    ...

  def write(self, filename: StrOrBytesPath, format: str | None=None, from_coords: tuple[int, int] | None=None) -> None:
    """
    Writes image data from the image to a file named FILENAME.
    """
    ...

  def transparency_get(self, x: int, y: int) -> bool:
    """
    Return True if the pixel at x,y is transparent.
    """
    ...

  def transparency_set(self, x: int, y: int, boolean: bool) -> None:
    """
    Set the transparency of the pixel at x,y.
    """
    ...

class BitmapImage(Image):
  """
  A two-color image (the Tk `bitmap` image type) created from an X11 bitmap. Each pixel displays a foreground color, a background color, or nothing (producing a transparent effect). Inherits from `Image`.
  """

def image_names() -> tuple[str, ...]:
  """
  Return the names of all existing images in the default root's interpreter.
  """
  ...

def image_types() -> tuple[str, ...]:
  """
  Return the available image types (such as `'photo'` and `'bitmap'`) in the default root's interpreter.
  """
  ...

class Spinbox(Widget, XView):
  """
  spinbox widget.
  """

  def configure(self, cnf: dict[str, Any] | None=None, *, activebackground: str=..., background: str=..., bd: float | str=..., bg: str=..., border: float | str=..., borderwidth: float | str=..., buttonbackground: str=..., buttoncursor: _Cursor=..., buttondownrelief: Literal['raised', 'sunken', 'flat', 'ridge', 'solid', 'groove']=..., buttonuprelief: Literal['raised', 'sunken', 'flat', 'ridge', 'solid', 'groove']=..., command: Callable[[], object] | str | list[str] | tuple[str, ...]=..., cursor: _Cursor=..., disabledbackground: str=..., disabledforeground: str=..., exportselection: bool=..., fg: str=..., font: _FontDescription=..., foreground: str=..., format: str=..., from_: float=..., highlightbackground: str=..., highlightcolor: str=..., highlightthickness: float | str=..., increment: float=..., insertbackground: str=..., insertborderwidth: float | str=..., insertofftime: int=..., insertontime: int=..., insertwidth: float | str=..., invalidcommand: str | list[str] | tuple[str, ...] | Callable[[], bool]=..., invcmd: str | list[str] | tuple[str, ...] | Callable[[], bool]=..., justify: Literal['left', 'center', 'right']=..., readonlybackground: str=..., relief: Literal['raised', 'sunken', 'flat', 'ridge', 'solid', 'groove']=..., repeatdelay: int=..., repeatinterval: int=..., selectbackground: str=..., selectborderwidth: float | str=..., selectforeground: str=..., state: Literal['normal', 'disabled', 'readonly']=..., takefocus: bool | Literal[0, 1, ''] | Callable[[str], bool | None]=..., textvariable: Variable=..., to: float=..., validate: Literal['none', 'focus', 'focusin', 'focusout', 'key', 'all']=..., validatecommand: str | list[str] | tuple[str, ...] | Callable[[], bool]=..., vcmd: str | list[str] | tuple[str, ...] | Callable[[], bool]=..., values: list[str] | tuple[str, ...]=..., width: int=..., wrap: bool=..., xscrollcommand: str | Callable[[float, float], object]=...) -> dict[str, tuple[str, str, str, Any, Any]] | None:
    """
    Change the options of this `Spinbox` with keyword arguments. With no arguments, return the dictionary of option descriptors.
    """
    ...

  def configure(self, cnf: str) -> tuple[str, str, str, Any, Any]:
    """
    Query a single `Spinbox` option by name. The returned tuple includes the default setting and the current value.
    """
    ...

  config: configure
  """
  Declared as `config = configure`.
  """

  def bbox(self, index) -> tuple[int, int, int, int] | None:
    """
    Return a tuple of X1,Y1,X2,Y2 coordinates for a rectangle which encloses the character given by index.
    """
    ...

  def delete(self, first, last=None) -> Literal['']:
    """
    Delete one or more elements of the spinbox.
    """
    ...

  def get(self) -> str:
    """
    Returns the spinbox's string
    """
    ...

  def icursor(self, index) -> Any:
    """
    Alter the position of the insertion cursor.
    """
    ...

  def identify(self, x: int, y: int) -> Literal['', 'buttondown', 'buttonup', 'entry']:
    """
    Returns the name of the widget at position x, y
    """
    ...

  def index(self, index: str | int) -> int:
    """
    Returns the numerical index corresponding to index
    """
    ...

  def insert(self, index: str | int, s: str) -> Literal['']:
    """
    Insert string s at index
    """
    ...

  def invoke(self, element: Literal['none', 'buttonup', 'buttondown']) -> Literal['']:
    """
    Causes the specified element to be invoked
    """
    ...

  def scan(self, *args) -> Any:
    """
    Internal function.
    """
    ...

  def scan_mark(self, x) -> Any:
    """
    Records x and the current view in the spinbox window;
    """
    ...

  def scan_dragto(self, x) -> Any:
    """
    Compute the difference between the given x argument and the x argument to the last scan mark command
    """
    ...

  def selection(self, *args) -> tuple[int, ...]:
    """
    Internal function.
    """
    ...

  def selection_adjust(self, index) -> Any:
    """
    Locate the end of the selection nearest to the character given by index,
    """
    ...

  def selection_clear(self) -> Any:
    """
    Clear the selection
    """
    ...

  def selection_element(self, element=None) -> Any:
    """
    Sets or gets the currently selected element.
    """
    ...

  def selection_from(self, index: int) -> None:
    """
    Set the fixed end of a selection to INDEX.
    """
    ...

  def selection_present(self) -> None:
    """
    Return True if there are characters selected in the spinbox, False otherwise.
    """
    ...

  def selection_range(self, start: int, end: int) -> None:
    """
    Set the selection from START to END (not included).
    """
    ...

  def selection_to(self, index: int) -> None:
    """
    Set the variable end of a selection to INDEX.
    """
    ...

class LabelFrame(Widget):
  """
  labelframe widget.
  """

  def configure(self, cnf: dict[str, Any] | None=None, *, background: str=..., bd: float | str=..., bg: str=..., border: float | str=..., borderwidth: float | str=..., cursor: _Cursor=..., fg: str=..., font: _FontDescription=..., foreground: str=..., height: float | str=..., highlightbackground: str=..., highlightcolor: str=..., highlightthickness: float | str=..., labelanchor: Literal['nw', 'n', 'ne', 'en', 'e', 'es', 'se', 's', 'sw', 'ws', 'w', 'wn']=..., labelwidget: Misc=..., padx: float | str=..., pady: float | str=..., relief: Literal['raised', 'sunken', 'flat', 'ridge', 'solid', 'groove']=..., takefocus: bool | Literal[0, 1, ''] | Callable[[str], bool | None]=..., text: float | str=..., width: float | str=...) -> dict[str, tuple[str, str, str, Any, Any]] | None:
    """
    Query or change configuration options on `LabelFrame`. Pass keyword arguments to update settings or omit them to inspect the supported options.
    """
    ...

  def configure(self, cnf: str) -> tuple[str, str, str, Any, Any]:
    """
    Query a single `LabelFrame` option by name. The returned tuple includes the default setting and the current value.
    """
    ...

  config: configure
  """
  Declared as `config = configure`.
  """

class PanedWindow(Widget):
  """
  panedwindow widget.
  """

  def configure(self, cnf: dict[str, Any] | None=None, *, background: str=..., bd: float | str=..., bg: str=..., border: float | str=..., borderwidth: float | str=..., cursor: _Cursor=..., handlepad: float | str=..., handlesize: float | str=..., height: float | str=..., opaqueresize: bool=..., orient: Literal['horizontal', 'vertical']=..., proxybackground: str=..., proxyborderwidth: float | str=..., proxyrelief: Literal['raised', 'sunken', 'flat', 'ridge', 'solid', 'groove']=..., relief: Literal['raised', 'sunken', 'flat', 'ridge', 'solid', 'groove']=..., sashcursor: _Cursor=..., sashpad: float | str=..., sashrelief: Literal['raised', 'sunken', 'flat', 'ridge', 'solid', 'groove']=..., sashwidth: float | str=..., showhandle: bool=..., width: float | str=...) -> dict[str, tuple[str, str, str, Any, Any]] | None:
    """
    Query or change configuration options on `PanedWindow`. Pass keyword arguments to update settings or omit them to inspect the supported options.
    """
    ...

  def configure(self, cnf: str) -> tuple[str, str, str, Any, Any]:
    """
    Query a single `PanedWindow` option by name. The returned tuple includes the default setting and the current value.
    """
    ...

  config: configure
  """
  Declared as `config = configure`.
  """

  def add(self, child: Widget, **kw) -> None:
    """
    Add a child widget to the panedwindow in a new pane.
    """
    ...

  def remove(self, child) -> None:
    """
    Remove the pane containing child from the panedwindow
    """
    ...

  forget: remove
  """
  Declared as `forget = remove`.
  """

  def identify(self, x: int, y: int) -> Any:
    """
    Identify the panedwindow component at point x, y
    """
    ...

  def proxy(self, *args) -> tuple[Incomplete, ...]:
    """
    Internal function.
    """
    ...

  def proxy_coord(self) -> tuple[Incomplete, ...]:
    """
    Return the x and y pair of the most recent proxy location
    """
    ...

  def proxy_forget(self) -> tuple[Incomplete, ...]:
    """
    Remove the proxy from the display.
    """
    ...

  def proxy_place(self, x, y) -> tuple[Incomplete, ...]:
    """
    Place the proxy at the given x and y coordinates.
    """
    ...

  def sash(self, *args) -> tuple[Incomplete, ...]:
    """
    Internal function.
    """
    ...

  def sash_coord(self, index) -> tuple[Incomplete, ...]:
    """
    Return the current x and y pair for the sash given by index.
    """
    ...

  def sash_mark(self, index) -> tuple[Incomplete, ...]:
    """
    Records x and y for the sash given by index;
    """
    ...

  def sash_place(self, index, x, y) -> tuple[Incomplete, ...]:
    """
    Place the sash given by index at the given coordinates
    """
    ...

  def panecget(self, child, option) -> Any:
    """
    Return the value of option for a child window.
    """
    ...

  def paneconfigure(self, tagOrId, cnf=None, **kw) -> Any:
    """
    Query or modify the configuration options for a child window.
    """
    ...

  paneconfig: paneconfigure
  """
  Declared as `paneconfig = paneconfigure`.
  """

  def panes(self) -> Any:
    """
    Returns an ordered list of the child panes.
    """
    ...

YES: bool
"""
Declared as `YES = True`. Use the symbolic name because values can differ between platforms or releases.
"""

NO: bool
"""
Declared as `NO = False`. Use the symbolic name because values can differ between platforms or releases.
"""

TRUE: bool
"""
Declared as `TRUE = True`. Use the symbolic name because values can differ between platforms or releases.
"""

FALSE: bool
"""
Declared as `FALSE = False`. Use the symbolic name because values can differ between platforms or releases.
"""

ON: bool
"""
Declared as `ON = True`. Use the symbolic name because values can differ between platforms or releases.
"""

OFF: bool
"""
Declared as `OFF = False`. Use the symbolic name because values can differ between platforms or releases.
"""

N: str
"""
Declared as `N = 'n'`. Use the symbolic name because values can differ between platforms or releases.
"""

S: str
"""
Declared as `S = 's'`. Use the symbolic name because values can differ between platforms or releases.
"""

W: str
"""
Declared as `W = 'w'`. Use the symbolic name because values can differ between platforms or releases.
"""

E: str
"""
Declared as `E = 'e'`. Use the symbolic name because values can differ between platforms or releases.
"""

NW: str
"""
Declared as `NW = 'nw'`. Use the symbolic name because values can differ between platforms or releases.
"""

SW: str
"""
Declared as `SW = 'sw'`. Use the symbolic name because values can differ between platforms or releases.
"""

NE: str
"""
Declared as `NE = 'ne'`. Use the symbolic name because values can differ between platforms or releases.
"""

SE: str
"""
Declared as `SE = 'se'`. Use the symbolic name because values can differ between platforms or releases.
"""

NS: str
"""
Declared as `NS = 'ns'`. Use the symbolic name because values can differ between platforms or releases.
"""

EW: str
"""
Declared as `EW = 'ew'`. Use the symbolic name because values can differ between platforms or releases.
"""

NSEW: str
"""
Declared as `NSEW = 'nsew'`. Use the symbolic name because values can differ between platforms or releases.
"""

CENTER: str
"""
Declared as `CENTER = 'center'`. Use the symbolic name because values can differ between platforms or releases.
"""

NONE: str
"""
Declared as `NONE = 'none'`. Use the symbolic name because values can differ between platforms or releases.
"""

X: str
"""
Declared as `X = 'x'`. Use the symbolic name because values can differ between platforms or releases.
"""

Y: str
"""
Declared as `Y = 'y'`. Use the symbolic name because values can differ between platforms or releases.
"""

BOTH: str
"""
Declared as `BOTH = 'both'`. Use the symbolic name because values can differ between platforms or releases.
"""

LEFT: str
"""
Declared as `LEFT = 'left'`. Use the symbolic name because values can differ between platforms or releases.
"""

TOP: str
"""
Declared as `TOP = 'top'`. Use the symbolic name because values can differ between platforms or releases.
"""

RIGHT: str
"""
Declared as `RIGHT = 'right'`. Use the symbolic name because values can differ between platforms or releases.
"""

BOTTOM: str
"""
Declared as `BOTTOM = 'bottom'`. Use the symbolic name because values can differ between platforms or releases.
"""

RAISED: str
"""
Declared as `RAISED = 'raised'`. Use the symbolic name because values can differ between platforms or releases.
"""

SUNKEN: str
"""
Declared as `SUNKEN = 'sunken'`. Use the symbolic name because values can differ between platforms or releases.
"""

FLAT: str
"""
Declared as `FLAT = 'flat'`. Use the symbolic name because values can differ between platforms or releases.
"""

RIDGE: str
"""
Declared as `RIDGE = 'ridge'`. Use the symbolic name because values can differ between platforms or releases.
"""

GROOVE: str
"""
Declared as `GROOVE = 'groove'`. Use the symbolic name because values can differ between platforms or releases.
"""

SOLID: str
"""
Declared as `SOLID = 'solid'`. Use the symbolic name because values can differ between platforms or releases.
"""

HORIZONTAL: str
"""
Declared as `HORIZONTAL = 'horizontal'`. Use the symbolic name because values can differ between platforms or releases.
"""

VERTICAL: str
"""
Declared as `VERTICAL = 'vertical'`. Use the symbolic name because values can differ between platforms or releases.
"""

NUMERIC: str
"""
Declared as `NUMERIC = 'numeric'`. Use the symbolic name because values can differ between platforms or releases.
"""

CHAR: str
"""
Declared as `CHAR = 'char'`. Use the symbolic name because values can differ between platforms or releases.
"""

WORD: str
"""
Declared as `WORD = 'word'`. Use the symbolic name because values can differ between platforms or releases.
"""

BASELINE: str
"""
Declared as `BASELINE = 'baseline'`. Use the symbolic name because values can differ between platforms or releases.
"""

INSIDE: str
"""
Declared as `INSIDE = 'inside'`. Use the symbolic name because values can differ between platforms or releases.
"""

OUTSIDE: str
"""
Declared as `OUTSIDE = 'outside'`. Use the symbolic name because values can differ between platforms or releases.
"""

SEL: str
"""
Declared as `SEL = 'sel'`. Use the symbolic name because values can differ between platforms or releases.
"""

SEL_FIRST: str
"""
Declared as `SEL_FIRST = 'sel.first'`. Use the symbolic name because values can differ between platforms or releases.
"""

SEL_LAST: str
"""
Declared as `SEL_LAST = 'sel.last'`. Use the symbolic name because values can differ between platforms or releases.
"""

END: str
"""
Declared as `END = 'end'`. Use the symbolic name because values can differ between platforms or releases.
"""

INSERT: str
"""
Declared as `INSERT = 'insert'`. Use the symbolic name because values can differ between platforms or releases.
"""

CURRENT: str
"""
Declared as `CURRENT = 'current'`. Use the symbolic name because values can differ between platforms or releases.
"""

ANCHOR: str
"""
Declared as `ANCHOR = 'anchor'`. Use the symbolic name because values can differ between platforms or releases.
"""

ALL: str
"""
Declared as `ALL = 'all'`. Use the symbolic name because values can differ between platforms or releases.
"""

NORMAL: str
"""
Declared as `NORMAL = 'normal'`. Use the symbolic name because values can differ between platforms or releases.
"""

DISABLED: str
"""
Declared as `DISABLED = 'disabled'`. Use the symbolic name because values can differ between platforms or releases.
"""

ACTIVE: str
"""
Declared as `ACTIVE = 'active'`. Use the symbolic name because values can differ between platforms or releases.
"""

HIDDEN: str
"""
Declared as `HIDDEN = 'hidden'`. Use the symbolic name because values can differ between platforms or releases.
"""

CASCADE: str
"""
Declared as `CASCADE = 'cascade'`. Use the symbolic name because values can differ between platforms or releases.
"""

CHECKBUTTON: str
"""
Declared as `CHECKBUTTON = 'checkbutton'`. Use the symbolic name because values can differ between platforms or releases.
"""

COMMAND: str
"""
Declared as `COMMAND = 'command'`. Use the symbolic name because values can differ between platforms or releases.
"""

RADIOBUTTON: str
"""
Declared as `RADIOBUTTON = 'radiobutton'`. Use the symbolic name because values can differ between platforms or releases.
"""

SEPARATOR: str
"""
Declared as `SEPARATOR = 'separator'`. Use the symbolic name because values can differ between platforms or releases.
"""

SINGLE: str
"""
Declared as `SINGLE = 'single'`. Use the symbolic name because values can differ between platforms or releases.
"""

BROWSE: str
"""
Declared as `BROWSE = 'browse'`. Use the symbolic name because values can differ between platforms or releases.
"""

MULTIPLE: str
"""
Declared as `MULTIPLE = 'multiple'`. Use the symbolic name because values can differ between platforms or releases.
"""

EXTENDED: str
"""
Declared as `EXTENDED = 'extended'`. Use the symbolic name because values can differ between platforms or releases.
"""

DOTBOX: str
"""
Declared as `DOTBOX = 'dotbox'`. Use the symbolic name because values can differ between platforms or releases.
"""

UNDERLINE: str
"""
Declared as `UNDERLINE = 'underline'`. Use the symbolic name because values can differ between platforms or releases.
"""

PIESLICE: str
"""
Declared as `PIESLICE = 'pieslice'`. Use the symbolic name because values can differ between platforms or releases.
"""

CHORD: str
"""
Declared as `CHORD = 'chord'`. Use the symbolic name because values can differ between platforms or releases.
"""

ARC: str
"""
Declared as `ARC = 'arc'`. Use the symbolic name because values can differ between platforms or releases.
"""

FIRST: str
"""
Declared as `FIRST = 'first'`. Use the symbolic name because values can differ between platforms or releases.
"""

LAST: str
"""
Declared as `LAST = 'last'`. Use the symbolic name because values can differ between platforms or releases.
"""

BUTT: str
"""
Declared as `BUTT = 'butt'`. Use the symbolic name because values can differ between platforms or releases.
"""

PROJECTING: str
"""
Declared as `PROJECTING = 'projecting'`. Use the symbolic name because values can differ between platforms or releases.
"""

ROUND: str
"""
Declared as `ROUND = 'round'`. Use the symbolic name because values can differ between platforms or releases.
"""

BEVEL: str
"""
Declared as `BEVEL = 'bevel'`. Use the symbolic name because values can differ between platforms or releases.
"""

MITER: str
"""
Declared as `MITER = 'miter'`. Use the symbolic name because values can differ between platforms or releases.
"""

MOVETO: str
"""
Declared as `MOVETO = 'moveto'`. Use the symbolic name because values can differ between platforms or releases.
"""

SCROLL: str
"""
Declared as `SCROLL = 'scroll'`. Use the symbolic name because values can differ between platforms or releases.
"""

UNITS: str
"""
Declared as `UNITS = 'units'`. Use the symbolic name because values can differ between platforms or releases.
"""

PAGES: str
"""
Declared as `PAGES = 'pages'`. Use the symbolic name because values can differ between platforms or releases.
"""
