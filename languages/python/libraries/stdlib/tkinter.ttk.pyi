"""
This module provides classes to allow using Tk themed widget set.
"""

def tclobjs_to_py(adict: dict[Any, Any]) -> dict[Any, Any]:
  """
  Returns adict with its values converted from Tcl objects to Python objects.
  """
  ...

def setup_master(master: tkinter.Misc | None=None) -> Any:
  """
  If master is not None, itself is returned. If master is None, the default master is returned if there is one, otherwise a new master is created and returned.
  """
  ...

class Style:
  """
  Manipulate style database.
  """

  master: tkinter.Misc
  """
  Read `value.master` on a `Style` instance. The annotated type is `tkinter.Misc`.
  """

  tk: _tkinter.TkappType
  """
  Read `value.tk` on a `Style` instance. The annotated type is `_tkinter.TkappType`.
  """

  def configure(self, style: str) -> dict[str, Any] | None:
    """
    Query or sets the default value of the specified option(s) in style.
    """
    ...

  def configure(self, style: str, query_opt: str, **kw: Any) -> Any:
    """
    Query or sets the default value of the specified option(s) in style.
    """
    ...

  def configure(self, style: str, query_opt: None=None, **kw: Any) -> None:
    """
    Query or sets the default value of the specified option(s) in style.
    """
    ...

  def map(self, style: str, query_opt: str) -> _Statespec:
    """
    Query or sets dynamic values of the specified option(s) in style.
    """
    ...

  def map(self, style: str, query_opt: None=None, **kw: Iterable[_Statespec]) -> dict[str, _Statespec]:
    """
    Query or sets dynamic values of the specified option(s) in style.
    """
    ...

  def lookup(self, style: str, option: str, state: Iterable[str] | None=None, default: Any | None=None) -> Any:
    """
    Returns the value specified for option in style.
    """
    ...

  def layout(self, style: str, layoutspec: _LayoutSpec) -> list[Never]:
    """
    Define the widget layout for given style. If layoutspec is omitted, return the layout specification for given style.
    """
    ...

  def layout(self, style: str, layoutspec: None=None) -> _LayoutSpec:
    """
    Define the widget layout for given style. If layoutspec is omitted, return the layout specification for given style.
    """
    ...

  def element_create(self, elementname: str, etype: Literal['image'], default_image: tkinter._Image | str, /, *imagespec: _ImageStatespec, border: _Padding=..., height: float | str=..., padding: _Padding=..., sticky: str=..., width: float | str=...) -> None:
    """
    Create a new element in the current theme of given etype.
    """
    ...

  def element_create(self, elementname: str, etype: Literal['from'], themename: str, fromelement: str=..., /) -> None:
    """
    Create a new element in the current theme of given etype.
    """
    ...

  def element_create(self, elementname: str, etype: Literal['vsapi'], class_: str, part: int, vs_statespec: _VsapiStatespec=..., /, *, padding: _Padding=...) -> None:
    """
    Create a new element in the current theme of given etype.
    """
    ...

  def element_create(self, elementname: str, etype: Literal['vsapi'], class_: str, part: int, vs_statespec: _VsapiStatespec=..., /, *, margin: _Padding=...) -> None:
    """
    Create a new element in the current theme of given etype.
    """
    ...

  def element_create(self, elementname: str, etype: Literal['vsapi'], class_: str, part: int, vs_statespec: _VsapiStatespec=..., /, *, width: float | str, height: float | str) -> None:
    """
    Create a new element in the current theme of given etype.
    """
    ...

  def element_names(self) -> tuple[str, ...]:
    """
    Returns the list of elements defined in the current theme.
    """
    ...

  def element_options(self, elementname: str) -> tuple[str, ...]:
    """
    Return the list of elementname's options.
    """
    ...

  def theme_create(self, themename: str, parent: str | None=None, settings: _ThemeSettings | None=None) -> None:
    """
    Creates a new theme.
    """
    ...

  def theme_settings(self, themename: str, settings: _ThemeSettings) -> None:
    """
    Temporarily sets the current theme to themename, apply specified settings and then restore the previous theme.
    """
    ...

  def theme_names(self) -> tuple[str, ...]:
    """
    Returns a list of all known themes.
    """
    ...

  def theme_use(self, themename: str) -> None:
    """
    If themename is None, returns the theme in use, otherwise, set the current theme to themename, refreshes all widgets and emits a <<ThemeChanged>> event.
    """
    ...

  def theme_use(self, themename: None=None) -> str:
    """
    If themename is None, returns the theme in use, otherwise, set the current theme to themename, refreshes all widgets and emits a <<ThemeChanged>> event.
    """
    ...

class Widget:
  """
  Base class for Tk themed widgets.
  """

  def identify(self, x: int, y: int) -> str:
    """
    Returns the name of the element at position x, y, or the empty string if the point does not lie within any element.
    """
    ...

  def instate(self, statespec: Sequence[str], callback: None=None) -> bool:
    """
    Test the widget's state.
    """
    ...

  def instate(self, statespec: Sequence[str], callback: Callable[_P, _T], *args: _P.args, **kw: _P.kwargs) -> Literal[False] | _T:
    """
    Test the widget's state.
    """
    ...

  def state(self, statespec: Sequence[str] | None=None) -> tuple[str, ...]:
    """
    Modify or inquire widget state.
    """
    ...

class Button(Widget):
  """
  Ttk Button widget, displays a textual label and/or image, and evaluates a command when pressed.
  """

  def configure(self, cnf: dict[str, Any] | None=None, *, command: str | Callable[[], Any]=..., compound: Literal['', 'text', 'image', 'top', 'left', 'center', 'right', 'bottom', 'none']=..., cursor: tkinter._Cursor=..., default: Literal['normal', 'active', 'disabled']=..., image: tkinter._Image | str=..., padding=..., state: str=..., style: str=..., takefocus: bool | Literal[0, 1, ''] | Callable[[str], bool | None]=..., text: float | str=..., textvariable: tkinter.Variable=..., underline: int=..., width: int | Literal['']=...) -> dict[str, tuple[str, str, str, Any, Any]] | None:
    """
    Query or change configuration options on `Button`. Pass keyword arguments to update settings or omit them to inspect the supported options.
    """
    ...

  def configure(self, cnf: str) -> tuple[str, str, str, Any, Any]:
    """
    Query or change configuration options on `Button`. Pass keyword arguments to update settings or omit them to inspect the supported options.
    """
    ...

  config: configure
  """
  Declared as `config = configure`.
  """

  def invoke(self) -> Any:
    """
    Invokes the command associated with the button.
    """
    ...

class Checkbutton(Widget):
  """
  Ttk Checkbutton widget which is either in on- or off-state.
  """

  def configure(self, cnf: dict[str, Any] | None=None, *, command: str | Callable[[], Any]=..., compound: Literal['', 'text', 'image', 'top', 'left', 'center', 'right', 'bottom', 'none']=..., cursor: tkinter._Cursor=..., image: tkinter._Image | str=..., offvalue: Any=..., onvalue: Any=..., padding=..., state: str=..., style: str=..., takefocus: bool | Literal[0, 1, ''] | Callable[[str], bool | None]=..., text: float | str=..., textvariable: tkinter.Variable=..., underline: int=..., variable: tkinter.Variable=..., width: int | Literal['']=...) -> dict[str, tuple[str, str, str, Any, Any]] | None:
    """
    Query or change configuration options on `Checkbutton`. Pass keyword arguments to update settings or omit them to inspect the supported options.
    """
    ...

  def configure(self, cnf: str) -> tuple[str, str, str, Any, Any]:
    """
    Query or change configuration options on `Checkbutton`. Pass keyword arguments to update settings or omit them to inspect the supported options.
    """
    ...

  config: configure
  """
  Declared as `config = configure`.
  """

  def invoke(self) -> Any:
    """
    Toggles between the selected and deselected states and invokes the associated command. If the widget is currently selected, sets the option variable to the offvalue option and deselects the widget; otherwise, sets the option variable to the option onvalue.
    """
    ...

class Entry(Widget):
  """
  Ttk Entry widget displays a one-line text string and allows that string to be edited by the user.
  """

  def configure(self, cnf: dict[str, Any] | None=None, *, background: str=..., cursor: tkinter._Cursor=..., exportselection: bool=..., font: _FontDescription=..., foreground: str=..., invalidcommand: str | list[str] | tuple[str, ...] | Callable[[], bool]=..., justify: Literal['left', 'center', 'right']=..., show: str=..., state: str=..., style: str=..., takefocus: bool | Literal[0, 1, ''] | Callable[[str], bool | None]=..., textvariable: tkinter.Variable=..., validate: Literal['none', 'focus', 'focusin', 'focusout', 'key', 'all']=..., validatecommand: str | list[str] | tuple[str, ...] | Callable[[], bool]=..., width: int=..., xscrollcommand: str | Callable[[float, float], object]=...) -> dict[str, tuple[str, str, str, Any, Any]] | None:
    """
    Query or change configuration options on `Entry`. Pass keyword arguments to update settings or omit them to inspect the supported options.
    """
    ...

  def configure(self, cnf: str) -> tuple[str, str, str, Any, Any]:
    """
    Query or change configuration options on `Entry`. Pass keyword arguments to update settings or omit them to inspect the supported options.
    """
    ...

  def config(self, cnf: dict[str, Any] | None=None, *, background: str=..., cursor: tkinter._Cursor=..., exportselection: bool=..., font: _FontDescription=..., foreground: str=..., invalidcommand: str | list[str] | tuple[str, ...] | Callable[[], bool]=..., justify: Literal['left', 'center', 'right']=..., show: str=..., state: str=..., style: str=..., takefocus: bool | Literal[0, 1, ''] | Callable[[str], bool | None]=..., textvariable: tkinter.Variable=..., validate: Literal['none', 'focus', 'focusin', 'focusout', 'key', 'all']=..., validatecommand: str | list[str] | tuple[str, ...] | Callable[[], bool]=..., width: int=..., xscrollcommand: str | Callable[[float, float], object]=...) -> dict[str, tuple[str, str, str, Any, Any]] | None:
    """
    Query or change configuration options on `Entry`. Pass keyword arguments to update settings or omit them to inspect the supported options.
    """
    ...

  def config(self, cnf: str) -> tuple[str, str, str, Any, Any]:
    """
    Query or change configuration options on `Entry`. Pass keyword arguments to update settings or omit them to inspect the supported options.
    """
    ...

  def bbox(self, index) -> tuple[int, int, int, int]:
    """
    Return a tuple of (x, y, width, height) which describes the bounding box of the character given by index.
    """
    ...

  def identify(self, x: int, y: int) -> str:
    """
    Returns the name of the element at position x, y, or the empty string if the coordinates are outside the window.
    """
    ...

  def validate(self) -> Any:
    """
    Force revalidation, independent of the conditions specified by the validate option. Returns False if validation fails, True if it succeeds. Sets or clears the invalid state accordingly.
    """
    ...

class Combobox(Entry):
  """
  Ttk Combobox widget combines a text field with a pop-down list of values.
  """

  def configure(self, cnf: dict[str, Any] | None=None, *, background: str=..., cursor: tkinter._Cursor=..., exportselection: bool=..., font: _FontDescription=..., foreground: str=..., height: int=..., invalidcommand: str | list[str] | tuple[str, ...] | Callable[[], bool]=..., justify: Literal['left', 'center', 'right']=..., postcommand: Callable[[], object] | str=..., show=..., state: str=..., style: str=..., takefocus: bool | Literal[0, 1, ''] | Callable[[str], bool | None]=..., textvariable: tkinter.Variable=..., validate: Literal['none', 'focus', 'focusin', 'focusout', 'key', 'all']=..., validatecommand: str | list[str] | tuple[str, ...] | Callable[[], bool]=..., values: list[str] | tuple[str, ...]=..., width: int=..., xscrollcommand: str | Callable[[float, float], object]=...) -> dict[str, tuple[str, str, str, Any, Any]] | None:
    """
    Query or change configuration options on `Combobox`. Pass keyword arguments to update settings or omit them to inspect the supported options.
    """
    ...

  def configure(self, cnf: str) -> tuple[str, str, str, Any, Any]:
    """
    Query or change configuration options on `Combobox`. Pass keyword arguments to update settings or omit them to inspect the supported options.
    """
    ...

  def config(self, cnf: dict[str, Any] | None=None, *, background: str=..., cursor: tkinter._Cursor=..., exportselection: bool=..., font: _FontDescription=..., foreground: str=..., height: int=..., invalidcommand: str | list[str] | tuple[str, ...] | Callable[[], bool]=..., justify: Literal['left', 'center', 'right']=..., postcommand: Callable[[], object] | str=..., show=..., state: str=..., style: str=..., takefocus: bool | Literal[0, 1, ''] | Callable[[str], bool | None]=..., textvariable: tkinter.Variable=..., validate: Literal['none', 'focus', 'focusin', 'focusout', 'key', 'all']=..., validatecommand: str | list[str] | tuple[str, ...] | Callable[[], bool]=..., values: list[str] | tuple[str, ...]=..., width: int=..., xscrollcommand: str | Callable[[float, float], object]=...) -> dict[str, tuple[str, str, str, Any, Any]] | None:
    """
    Query or change configuration options on `Combobox`. Pass keyword arguments to update settings or omit them to inspect the supported options.
    """
    ...

  def config(self, cnf: str) -> tuple[str, str, str, Any, Any]:
    """
    Query or change configuration options on `Combobox`. Pass keyword arguments to update settings or omit them to inspect the supported options.
    """
    ...

  def current(self, newindex: int | None=None) -> int:
    """
    If newindex is supplied, sets the combobox value to the element at position newindex in the list of values. Otherwise, returns the index of the current value in the list of values or -1 if the current value does not appear in the list.
    """
    ...

  def set(self, value: Any) -> None:
    """
    Sets the value of the combobox to value.
    """
    ...

class Frame(Widget):
  """
  Ttk Frame widget is a container, used to group other widgets together.
  """

  def configure(self, cnf: dict[str, Any] | None=None, *, border: float | str=..., borderwidth: float | str=..., cursor: tkinter._Cursor=..., height: float | str=..., padding: _Padding=..., relief: Literal['raised', 'sunken', 'flat', 'ridge', 'solid', 'groove']=..., style: str=..., takefocus: bool | Literal[0, 1, ''] | Callable[[str], bool | None]=..., width: float | str=...) -> dict[str, tuple[str, str, str, Any, Any]] | None:
    """
    Query or change configuration options on `Frame`. Pass keyword arguments to update settings or omit them to inspect the supported options.
    """
    ...

  def configure(self, cnf: str) -> tuple[str, str, str, Any, Any]:
    """
    Query or change configuration options on `Frame`. Pass keyword arguments to update settings or omit them to inspect the supported options.
    """
    ...

  config: configure
  """
  Declared as `config = configure`.
  """

class Label(Widget):
  """
  Ttk Label widget displays a textual label and/or image.
  """

  def configure(self, cnf: dict[str, Any] | None=None, *, anchor: Literal['nw', 'n', 'ne', 'w', 'center', 'e', 'sw', 's', 'se']=..., background: str=..., border: float | str=..., borderwidth: float | str=..., compound: Literal['', 'text', 'image', 'top', 'left', 'center', 'right', 'bottom', 'none']=..., cursor: tkinter._Cursor=..., font: _FontDescription=..., foreground: str=..., image: tkinter._Image | str=..., justify: Literal['left', 'center', 'right']=..., padding: _Padding=..., relief: Literal['raised', 'sunken', 'flat', 'ridge', 'solid', 'groove']=..., state: str=..., style: str=..., takefocus: bool | Literal[0, 1, ''] | Callable[[str], bool | None]=..., text: float | str=..., textvariable: tkinter.Variable=..., underline: int=..., width: int | Literal['']=..., wraplength: float | str=...) -> dict[str, tuple[str, str, str, Any, Any]] | None:
    """
    Query or change configuration options on `Label`. Pass keyword arguments to update settings or omit them to inspect the supported options.
    """
    ...

  def configure(self, cnf: str) -> tuple[str, str, str, Any, Any]:
    """
    Query or change configuration options on `Label`. Pass keyword arguments to update settings or omit them to inspect the supported options.
    """
    ...

  config: configure
  """
  Declared as `config = configure`.
  """

class Labelframe(Widget):
  """
  Ttk Labelframe widget is a container used to group other widgets together. It has an optional label, which may be a plain text string or another widget.
  """

  def configure(self, cnf: dict[str, Any] | None=None, *, border: float | str=..., borderwidth: float | str=..., cursor: tkinter._Cursor=..., height: float | str=..., labelanchor: Literal['nw', 'n', 'ne', 'en', 'e', 'es', 'se', 's', 'sw', 'ws', 'w', 'wn']=..., labelwidget: tkinter.Misc=..., padding: _Padding=..., relief: Literal['raised', 'sunken', 'flat', 'ridge', 'solid', 'groove']=..., style: str=..., takefocus: bool | Literal[0, 1, ''] | Callable[[str], bool | None]=..., text: float | str=..., underline: int=..., width: float | str=...) -> dict[str, tuple[str, str, str, Any, Any]] | None:
    """
    Query or change configuration options on `Labelframe`. Pass keyword arguments to update settings or omit them to inspect the supported options.
    """
    ...

  def configure(self, cnf: str) -> tuple[str, str, str, Any, Any]:
    """
    Query or change configuration options on `Labelframe`. Pass keyword arguments to update settings or omit them to inspect the supported options.
    """
    ...

  config: configure
  """
  Declared as `config = configure`.
  """

LabelFrame: Labelframe
"""
Declared as `LabelFrame = Labelframe`.
"""

class Menubutton(Widget):
  """
  Ttk Menubutton widget displays a textual label and/or image, and displays a menu when pressed.
  """

  def configure(self, cnf: dict[str, Any] | None=None, *, compound: Literal['', 'text', 'image', 'top', 'left', 'center', 'right', 'bottom', 'none']=..., cursor: tkinter._Cursor=..., direction: Literal['above', 'below', 'left', 'right', 'flush']=..., image: tkinter._Image | str=..., menu: tkinter.Menu=..., padding=..., state: str=..., style: str=..., takefocus: bool | Literal[0, 1, ''] | Callable[[str], bool | None]=..., text: float | str=..., textvariable: tkinter.Variable=..., underline: int=..., width: int | Literal['']=...) -> dict[str, tuple[str, str, str, Any, Any]] | None:
    """
    Query or change configuration options on `Menubutton`. Pass keyword arguments to update settings or omit them to inspect the supported options.
    """
    ...

  def configure(self, cnf: str) -> tuple[str, str, str, Any, Any]:
    """
    Query or change configuration options on `Menubutton`. Pass keyword arguments to update settings or omit them to inspect the supported options.
    """
    ...

  config: configure
  """
  Declared as `config = configure`.
  """

class Notebook(Widget):
  """
  Ttk Notebook widget manages a collection of windows and displays a single one at a time. Each child window is associated with a tab, which the user may select to change the currently-displayed window.
  """

  def configure(self, cnf: dict[str, Any] | None=None, *, cursor: tkinter._Cursor=..., height: int=..., padding: _Padding=..., style: str=..., takefocus: bool | Literal[0, 1, ''] | Callable[[str], bool | None]=..., width: int=...) -> dict[str, tuple[str, str, str, Any, Any]] | None:
    """
    Query or change configuration options on `Notebook`. Pass keyword arguments to update settings or omit them to inspect the supported options.
    """
    ...

  def configure(self, cnf: str) -> tuple[str, str, str, Any, Any]:
    """
    Query or change configuration options on `Notebook`. Pass keyword arguments to update settings or omit them to inspect the supported options.
    """
    ...

  config: configure
  """
  Declared as `config = configure`.
  """

  def add(self, child: tkinter.Widget, *, state: Literal['normal', 'disabled', 'hidden']=..., sticky: str=..., padding: _Padding=..., text: str=..., image=..., compound: Literal['top', 'left', 'center', 'right', 'bottom', 'none']=..., underline: int=...) -> None:
    """
    Adds a new tab to the notebook.
    """
    ...

  def forget(self, tab_id) -> None:
    """
    Removes the tab specified by tab_id, unmaps and unmanages the associated window.
    """
    ...

  def hide(self, tab_id) -> None:
    """
    Hides the tab specified by tab_id.
    """
    ...

  def identify(self, x: int, y: int) -> str:
    """
    Returns the name of the tab element at position x, y, or the empty string if none.
    """
    ...

  def index(self, tab_id) -> Any:
    """
    Returns the numeric index of the tab specified by tab_id, or the total number of tabs if tab_id is the string "end".
    """
    ...

  def insert(self, pos, child, **kw) -> None:
    """
    Inserts a pane at the specified position.
    """
    ...

  def select(self, tab_id=None) -> Any:
    """
    Selects the specified tab.
    """
    ...

  def tab(self, tab_id, option=None, **kw) -> Any:
    """
    Query or modify the options of the specific tab_id.
    """
    ...

  def tabs(self) -> Any:
    """
    Returns a list of windows managed by the notebook.
    """
    ...

  def enable_traversal(self) -> None:
    """
    Enable keyboard traversal for a toplevel window containing this notebook.
    """
    ...

class Panedwindow(Widget):
  """
  Ttk Panedwindow widget displays a number of subwindows, stacked either vertically or horizontally.
  """

  def add(self, child: tkinter.Widget, *, weight: int=..., **kw) -> None:
    """
    Adds a new tab to the notebook.
    """
    ...

  def configure(self, cnf: dict[str, Any] | None=None, *, cursor: tkinter._Cursor=..., height: int=..., style: str=..., takefocus: bool | Literal[0, 1, ''] | Callable[[str], bool | None]=..., width: int=...) -> dict[str, tuple[str, str, str, Any, Any]] | None:
    """
    Query or change configuration options on `Panedwindow`. Pass keyword arguments to update settings or omit them to inspect the supported options.
    """
    ...

  def configure(self, cnf: str) -> tuple[str, str, str, Any, Any]:
    """
    Query or change configuration options on `Panedwindow`. Pass keyword arguments to update settings or omit them to inspect the supported options.
    """
    ...

  def config(self, cnf: dict[str, Any] | None=None, *, cursor: tkinter._Cursor=..., height: int=..., style: str=..., takefocus: bool | Literal[0, 1, ''] | Callable[[str], bool | None]=..., width: int=...) -> dict[str, tuple[str, str, str, Any, Any]] | None:
    """
    Query or change configuration options on `Panedwindow`. Pass keyword arguments to update settings or omit them to inspect the supported options.
    """
    ...

  def config(self, cnf: str) -> tuple[str, str, str, Any, Any]:
    """
    Query or change configuration options on `Panedwindow`. Pass keyword arguments to update settings or omit them to inspect the supported options.
    """
    ...

  forget: tkinter.PanedWindow.forget
  """
  Declared as `forget = tkinter.PanedWindow.forget`.
  """

  def insert(self, pos, child, **kw) -> None:
    """
    Inserts a pane at the specified positions.
    """
    ...

  def pane(self, pane, option=None, **kw) -> Any:
    """
    Query or modify the options of the specified pane.
    """
    ...

  def sashpos(self, index, newpos=None) -> Any:
    """
    If newpos is specified, sets the position of sash number index.
    """
    ...

PanedWindow: Panedwindow
"""
Declared as `PanedWindow = Panedwindow`.
"""

class Progressbar(Widget):
  """
  Ttk Progressbar widget shows the status of a long-running operation. They can operate in two modes: determinate mode shows the amount completed relative to the total amount of work to be done, and indeterminate mode provides an animated display to let the user know that something is happening.
  """

  def configure(self, cnf: dict[str, Any] | None=None, *, cursor: tkinter._Cursor=..., length: float | str=..., maximum: float=..., mode: Literal['determinate', 'indeterminate']=..., orient: Literal['horizontal', 'vertical']=..., phase: int=..., style: str=..., takefocus: bool | Literal[0, 1, ''] | Callable[[str], bool | None]=..., value: float=..., variable: tkinter.IntVar | tkinter.DoubleVar=...) -> dict[str, tuple[str, str, str, Any, Any]] | None:
    """
    Query or change configuration options on `Progressbar`. Pass keyword arguments to update settings or omit them to inspect the supported options.
    """
    ...

  def configure(self, cnf: str) -> tuple[str, str, str, Any, Any]:
    """
    Query or change configuration options on `Progressbar`. Pass keyword arguments to update settings or omit them to inspect the supported options.
    """
    ...

  config: configure
  """
  Declared as `config = configure`.
  """

  def start(self, interval: Literal['idle'] | int | None=None) -> None:
    """
    Begin autoincrement mode: schedules a recurring timer event that calls method step every interval milliseconds.
    """
    ...

  def step(self, amount: float | None=None) -> None:
    """
    Increments the value option by amount.
    """
    ...

  def stop(self) -> None:
    """
    Stop autoincrement mode: cancels any recurring timer event initiated by start.
    """
    ...

class Radiobutton(Widget):
  """
  Ttk Radiobutton widgets are used in groups to show or change a set of mutually-exclusive options.
  """

  def configure(self, cnf: dict[str, Any] | None=None, *, command: str | Callable[[], Any]=..., compound: Literal['', 'text', 'image', 'top', 'left', 'center', 'right', 'bottom', 'none']=..., cursor: tkinter._Cursor=..., image: tkinter._Image | str=..., padding=..., state: str=..., style: str=..., takefocus: bool | Literal[0, 1, ''] | Callable[[str], bool | None]=..., text: float | str=..., textvariable: tkinter.Variable=..., underline: int=..., value: Any=..., variable: tkinter.Variable | Literal['']=..., width: int | Literal['']=...) -> dict[str, tuple[str, str, str, Any, Any]] | None:
    """
    Query or change configuration options on `Radiobutton`. Pass keyword arguments to update settings or omit them to inspect the supported options.
    """
    ...

  def configure(self, cnf: str) -> tuple[str, str, str, Any, Any]:
    """
    Query or change configuration options on `Radiobutton`. Pass keyword arguments to update settings or omit them to inspect the supported options.
    """
    ...

  config: configure
  """
  Declared as `config = configure`.
  """

  def invoke(self) -> Any:
    """
    Sets the option variable to the option value, selects the widget, and invokes the associated command.
    """
    ...

class Scale(Widget):
  """
  Ttk Scale widget is typically used to control the numeric value of a linked variable that varies uniformly over some range.
  """

  def configure(self, cnf: dict[str, Any] | None=None, *, command: str | Callable[[str], object]=..., cursor: tkinter._Cursor=..., from_: float=..., length: float | str=..., orient: Literal['horizontal', 'vertical']=..., state: str=..., style: str=..., takefocus: bool | Literal[0, 1, ''] | Callable[[str], bool | None]=..., to: float=..., value: float=..., variable: tkinter.IntVar | tkinter.DoubleVar=...) -> dict[str, tuple[str, str, str, Any, Any]] | None:
    """
    Modify or query scale options.
    """
    ...

  def configure(self, cnf: str) -> tuple[str, str, str, Any, Any]:
    """
    Modify or query scale options.
    """
    ...

  def config(self, cnf: dict[str, Any] | None=None, *, command: str | Callable[[str], object]=..., cursor: tkinter._Cursor=..., from_: float=..., length: float | str=..., orient: Literal['horizontal', 'vertical']=..., state: str=..., style: str=..., takefocus: bool | Literal[0, 1, ''] | Callable[[str], bool | None]=..., to: float=..., value: float=..., variable: tkinter.IntVar | tkinter.DoubleVar=...) -> dict[str, tuple[str, str, str, Any, Any]] | None:
    """
    Query or change configuration options on `Scale`. Pass keyword arguments to update settings or omit them to inspect the supported options.
    """
    ...

  def config(self, cnf: str) -> tuple[str, str, str, Any, Any]:
    """
    Query or change configuration options on `Scale`. Pass keyword arguments to update settings or omit them to inspect the supported options.
    """
    ...

  def get(self, x: int | None=None, y: int | None=None) -> float:
    """
    Get the current value of the value option, or the value corresponding to the coordinates x, y if they are specified.
    """
    ...

class Scrollbar(Widget):
  """
  Ttk Scrollbar controls the viewport of a scrollable widget.
  """

  def configure(self, cnf: dict[str, Any] | None=None, *, command: Callable[..., tuple[float, float] | None] | str=..., cursor: tkinter._Cursor=..., orient: Literal['horizontal', 'vertical']=..., style: str=..., takefocus: bool | Literal[0, 1, ''] | Callable[[str], bool | None]=...) -> dict[str, tuple[str, str, str, Any, Any]] | None:
    """
    Query or change configuration options on `Scrollbar`. Pass keyword arguments to update settings or omit them to inspect the supported options.
    """
    ...

  def configure(self, cnf: str) -> tuple[str, str, str, Any, Any]:
    """
    Query or change configuration options on `Scrollbar`. Pass keyword arguments to update settings or omit them to inspect the supported options.
    """
    ...

  def config(self, cnf: dict[str, Any] | None=None, *, command: Callable[..., tuple[float, float] | None] | str=..., cursor: tkinter._Cursor=..., orient: Literal['horizontal', 'vertical']=..., style: str=..., takefocus: bool | Literal[0, 1, ''] | Callable[[str], bool | None]=...) -> dict[str, tuple[str, str, str, Any, Any]] | None:
    """
    Query or change configuration options on `Scrollbar`. Pass keyword arguments to update settings or omit them to inspect the supported options.
    """
    ...

  def config(self, cnf: str) -> tuple[str, str, str, Any, Any]:
    """
    Query or change configuration options on `Scrollbar`. Pass keyword arguments to update settings or omit them to inspect the supported options.
    """
    ...

class Separator(Widget):
  """
  Ttk Separator widget displays a horizontal or vertical separator bar.
  """

  def configure(self, cnf: dict[str, Any] | None=None, *, cursor: tkinter._Cursor=..., orient: Literal['horizontal', 'vertical']=..., style: str=..., takefocus: bool | Literal[0, 1, ''] | Callable[[str], bool | None]=...) -> dict[str, tuple[str, str, str, Any, Any]] | None:
    """
    Query or change configuration options on `Separator`. Pass keyword arguments to update settings or omit them to inspect the supported options.
    """
    ...

  def configure(self, cnf: str) -> tuple[str, str, str, Any, Any]:
    """
    Query or change configuration options on `Separator`. Pass keyword arguments to update settings or omit them to inspect the supported options.
    """
    ...

  config: configure
  """
  Declared as `config = configure`.
  """

class Sizegrip(Widget):
  """
  Ttk Sizegrip allows the user to resize the containing toplevel window by pressing and dragging the grip.
  """

  def configure(self, cnf: dict[str, Any] | None=None, *, cursor: tkinter._Cursor=..., style: str=..., takefocus: bool | Literal[0, 1, ''] | Callable[[str], bool | None]=...) -> dict[str, tuple[str, str, str, Any, Any]] | None:
    """
    Query or change configuration options on `Sizegrip`. Pass keyword arguments to update settings or omit them to inspect the supported options.
    """
    ...

  def configure(self, cnf: str) -> tuple[str, str, str, Any, Any]:
    """
    Query or change configuration options on `Sizegrip`. Pass keyword arguments to update settings or omit them to inspect the supported options.
    """
    ...

  config: configure
  """
  Declared as `config = configure`.
  """

class Spinbox(Entry):
  """
  Ttk Spinbox is an Entry with increment and decrement arrows
  """

  def configure(self, cnf: dict[str, Any] | None=None, *, background: str=..., command: Callable[[], object] | str | list[str] | tuple[str, ...]=..., cursor: tkinter._Cursor=..., exportselection: bool=..., font: _FontDescription=..., foreground: str=..., format: str=..., from_: float=..., increment: float=..., invalidcommand: str | list[str] | tuple[str, ...] | Callable[[], bool]=..., justify: Literal['left', 'center', 'right']=..., show=..., state: str=..., style: str=..., takefocus: bool | Literal[0, 1, ''] | Callable[[str], bool | None]=..., textvariable: tkinter.Variable=..., to: float=..., validate: Literal['none', 'focus', 'focusin', 'focusout', 'key', 'all']=..., validatecommand: str | list[str] | tuple[str, ...] | Callable[[], bool]=..., values: list[str] | tuple[str, ...]=..., width: int=..., wrap: bool=..., xscrollcommand: str | Callable[[float, float], object]=...) -> dict[str, tuple[str, str, str, Any, Any]] | None:
    """
    Query or change configuration options on `Spinbox`. Pass keyword arguments to update settings or omit them to inspect the supported options.
    """
    ...

  def configure(self, cnf: str) -> tuple[str, str, str, Any, Any]:
    """
    Query or change configuration options on `Spinbox`. Pass keyword arguments to update settings or omit them to inspect the supported options.
    """
    ...

  config: configure
  """
  Declared as `config = configure`.
  """

  def set(self, value: Any) -> None:
    """
    Sets the value of the Spinbox to value.
    """
    ...

class Treeview(Widget):
  """
  Ttk Treeview widget displays a hierarchical collection of items.
  """

  def configure(self, cnf: dict[str, Any] | None=None, *, columns: str | list[str] | list[int] | list[str | int] | tuple[str | int, ...]=..., cursor: tkinter._Cursor=..., displaycolumns: str | int | list[str] | tuple[str, ...] | list[int] | tuple[int, ...]=..., height: int=..., padding: _Padding=..., selectmode: Literal['extended', 'browse', 'none']=..., show: Literal['tree', 'headings', 'tree headings', ''] | list[str] | tuple[str, ...]=..., style: str=..., takefocus: bool | Literal[0, 1, ''] | Callable[[str], bool | None]=..., xscrollcommand: str | Callable[[float, float], object]=..., yscrollcommand: str | Callable[[float, float], object]=...) -> dict[str, tuple[str, str, str, Any, Any]] | None:
    """
    Query or change configuration options on `Treeview`. Pass keyword arguments to update settings or omit them to inspect the supported options.
    """
    ...

  def configure(self, cnf: str) -> tuple[str, str, str, Any, Any]:
    """
    Query or change configuration options on `Treeview`. Pass keyword arguments to update settings or omit them to inspect the supported options.
    """
    ...

  config: configure
  """
  Declared as `config = configure`.
  """

  def bbox(self, item: str | int, column: str | int | None=None) -> tuple[int, int, int, int] | Literal['']:
    """
    Returns the bounding box (relative to the treeview widget's window) of the specified item in the form x y width height.
    """
    ...

  def get_children(self, item: str | int | None=None) -> tuple[str, ...]:
    """
    Returns a tuple of children belonging to item.
    """
    ...

  def set_children(self, item: str | int, *newchildren: str | int) -> None:
    """
    Replaces item's child with newchildren.
    """
    ...

  def column(self, column: str | int, option: Literal['width', 'minwidth']) -> int:
    """
    Query or modify the options for the specified column.
    """
    ...

  def column(self, column: str | int, option: Literal['stretch']) -> bool:
    """
    Query or modify the options for the specified column.
    """
    ...

  def column(self, column: str | int, option: Literal['anchor']) -> _tkinter.Tcl_Obj:
    """
    Query or modify the options for the specified column.
    """
    ...

  def column(self, column: str | int, option: Literal['id']) -> str:
    """
    Query or modify the options for the specified column.
    """
    ...

  def column(self, column: str | int, option: str) -> Any:
    """
    Query or modify the options for the specified column.
    """
    ...

  def column(self, column: str | int, option: None=None, *, width: int=..., minwidth: int=..., stretch: bool=..., anchor: Literal['nw', 'n', 'ne', 'w', 'center', 'e', 'sw', 's', 'se']=...) -> _TreeviewColumnDict | None:
    """
    Query or modify the options for the specified column.
    """
    ...

  def delete(self, *items: str | int) -> None:
    """
    Delete all specified items and all their descendants. The root item may not be deleted.
    """
    ...

  def detach(self, *items: str | int) -> None:
    """
    Unlinks all of the specified items from the tree.
    """
    ...

  def exists(self, item: str | int) -> bool:
    """
    Returns True if the specified item is present in the tree, False otherwise.
    """
    ...

  def focus(self, item: None=None) -> str:
    """
    If item is specified, sets the focus item to item. Otherwise, returns the current focus item, or '' if there is none.
    """
    ...

  def focus(self, item: str | int) -> Literal['']:
    """
    If item is specified, sets the focus item to item. Otherwise, returns the current focus item, or '' if there is none.
    """
    ...

  def heading(self, column: str | int, option: Literal['text']) -> str:
    """
    Query or modify the heading options for the specified column.
    """
    ...

  def heading(self, column: str | int, option: Literal['image']) -> tuple[str] | str:
    """
    Query or modify the heading options for the specified column.
    """
    ...

  def heading(self, column: str | int, option: Literal['anchor']) -> _tkinter.Tcl_Obj:
    """
    Query or modify the heading options for the specified column.
    """
    ...

  def heading(self, column: str | int, option: Literal['command']) -> str:
    """
    Query or modify the heading options for the specified column.
    """
    ...

  def heading(self, column: str | int, option: str) -> Any:
    """
    Query or modify the heading options for the specified column.
    """
    ...

  def heading(self, column: str | int, option: None=None) -> _TreeviewHeaderDict:
    """
    Query or modify the heading options for the specified column.
    """
    ...

  def heading(self, column: str | int, option: None=None, *, text: str=..., image: tkinter._Image | str=..., anchor: Literal['nw', 'n', 'ne', 'w', 'center', 'e', 'sw', 's', 'se']=..., command: str | Callable[[], object]=...) -> None:
    """
    Query or modify the heading options for the specified column.
    """
    ...

  def identify(self, component, x, y) -> Any:
    """
    Returns a description of the specified component under the point given by x and y, or the empty string if no such component is present at that position.
    """
    ...

  def identify_row(self, y: int) -> str:
    """
    Returns the item ID of the item at position y.
    """
    ...

  def identify_column(self, x: int) -> str:
    """
    Returns the data column identifier of the cell at position x.
    """
    ...

  def identify_region(self, x: int, y: int) -> Literal['heading', 'separator', 'tree', 'cell', 'nothing']:
    """
    heading: Tree heading area. separator: Space between two columns headings; tree: The tree area. cell: A data cell.
    """
    ...

  def identify_element(self, x: int, y: int) -> str:
    """
    Returns the element at position x, y.
    """
    ...

  def index(self, item: str | int) -> int:
    """
    Returns the integer index of item within its parent's list of children.
    """
    ...

  def insert(self, parent: str, index: int | Literal['end'], iid: str | int | None=None, *, id: str | int=..., text: str=..., image: tkinter._Image | str=..., values: list[Any] | tuple[Any, ...]=..., open: bool=..., tags: str | list[str] | tuple[str, ...]=...) -> str:
    """
    Creates a new item and return the item identifier of the newly created item.
    """
    ...

  def item(self, item: str | int, option: Literal['text']) -> str:
    """
    Query or modify the options for the specified item.
    """
    ...

  def item(self, item: str | int, option: Literal['image']) -> tuple[str] | Literal['']:
    """
    Query or modify the options for the specified item.
    """
    ...

  def item(self, item: str | int, option: Literal['values']) -> tuple[Any, ...] | Literal['']:
    """
    Query or modify the options for the specified item.
    """
    ...

  def item(self, item: str | int, option: Literal['open']) -> bool:
    """
    Query or modify the options for the specified item.
    """
    ...

  def item(self, item: str | int, option: Literal['tags']) -> tuple[str, ...] | Literal['']:
    """
    Query or modify the options for the specified item.
    """
    ...

  def item(self, item: str | int, option: str) -> Any:
    """
    Query or modify the options for the specified item.
    """
    ...

  def item(self, item: str | int, option: None=None) -> _TreeviewItemDict:
    """
    Query or modify the options for the specified item.
    """
    ...

  def item(self, item: str | int, option: None=None, *, text: str=..., image: tkinter._Image | str=..., values: list[Any] | tuple[Any, ...] | Literal['']=..., open: bool=..., tags: str | list[str] | tuple[str, ...]=...) -> None:
    """
    Query or modify the options for the specified item.
    """
    ...

  def move(self, item: str | int, parent: str, index: int | Literal['end']) -> None:
    """
    Moves item to position index in parent's list of children.
    """
    ...

  reattach: move
  """
  Declared as `reattach = move`.
  """

  def next(self, item: str | int) -> str:
    """
    Returns the identifier of item's next sibling, or '' if item is the last child of its parent.
    """
    ...

  def parent(self, item: str | int) -> str:
    """
    Returns the ID of the parent of item, or '' if item is at the top level of the hierarchy.
    """
    ...

  def prev(self, item: str | int) -> str:
    """
    Returns the identifier of item's previous sibling, or '' if item is the first child of its parent.
    """
    ...

  def see(self, item: str | int) -> None:
    """
    Ensure that item is visible.
    """
    ...

  def selection(self) -> tuple[str, ...]:
    """
    Returns the tuple of selected items.
    """
    ...

  def selection_set(self, items: list[str] | tuple[str, ...] | list[int] | tuple[int, ...], /) -> None:
    """
    The specified items becomes the new selection.
    """
    ...

  def selection_set(self, *items: str | int) -> None:
    """
    The specified items becomes the new selection.
    """
    ...

  def selection_add(self, items: list[str] | tuple[str, ...] | list[int] | tuple[int, ...], /) -> None:
    """
    Add all of the specified items to the selection.
    """
    ...

  def selection_add(self, *items: str | int) -> None:
    """
    Add all of the specified items to the selection.
    """
    ...

  def selection_remove(self, items: list[str] | tuple[str, ...] | list[int] | tuple[int, ...], /) -> None:
    """
    Remove all of the specified items from the selection.
    """
    ...

  def selection_remove(self, *items: str | int) -> None:
    """
    Remove all of the specified items from the selection.
    """
    ...

  def selection_toggle(self, items: list[str] | tuple[str, ...] | list[int] | tuple[int, ...], /) -> None:
    """
    Toggle the selection state of each specified item.
    """
    ...

  def selection_toggle(self, *items: str | int) -> None:
    """
    Toggle the selection state of each specified item.
    """
    ...

  def set(self, item: str | int, column: None=None, value: None=None) -> dict[str, Any]:
    """
    Query or set the value of given item.
    """
    ...

  def set(self, item: str | int, column: str | int, value: None=None) -> Any:
    """
    Query or set the value of given item.
    """
    ...

  def set(self, item: str | int, column: str | int, value: Any) -> Literal['']:
    """
    Query or set the value of given item.
    """
    ...

  def tag_bind(self, tagname: str, sequence: str | None=None, callback: Callable[[tkinter.Event[Treeview]], object] | None=None) -> str:
    """
    Bind a callback for the given event sequence to the tag tagname. When an event is delivered to an item, the callbacks for each of the item's tags option are called.
    """
    ...

  def tag_bind(self, tagname: str, sequence: str | None, callback: str) -> None:
    """
    Bind a callback for the given event sequence to the tag tagname. When an event is delivered to an item, the callbacks for each of the item's tags option are called.
    """
    ...

  def tag_bind(self, tagname: str, *, callback: str) -> None:
    """
    Bind a callback for the given event sequence to the tag tagname. When an event is delivered to an item, the callbacks for each of the item's tags option are called.
    """
    ...

  def tag_configure(self, tagname: str, option: Literal['foreground', 'background']) -> str:
    """
    Query or modify the options for the specified tagname.
    """
    ...

  def tag_configure(self, tagname: str, option: Literal['font']) -> _FontDescription:
    """
    Query or modify the options for the specified tagname.
    """
    ...

  def tag_configure(self, tagname: str, option: Literal['image']) -> str:
    """
    Query or modify the options for the specified tagname.
    """
    ...

  def tag_configure(self, tagname: str, option: None=None, *, foreground: str=..., background: str=..., font: _FontDescription=..., image: tkinter._Image | str=...) -> _TreeviewTagDict | MaybeNone:
    """
    Query or modify the options for the specified tagname.
    """
    ...

  def tag_has(self, tagname: str, item: None=None) -> tuple[str, ...]:
    """
    If item is specified, returns True if the specified item has the given tagname, False otherwise. Otherwise, returns a list of all items which have the specified tag.
    """
    ...

  def tag_has(self, tagname: str, item: str | int) -> bool:
    """
    If item is specified, returns True if the specified item has the given tagname, False otherwise. Otherwise, returns a list of all items which have the specified tag.
    """
    ...

class LabeledScale(Frame):
  """
  A Ttk Scale widget with a Ttk Label widget indicating its current value.
  """

  label: Label
  """
  Read `value.label` on a `LabeledScale` instance. The annotated type is `Label`.
  """

  scale: Scale
  """
  Read `value.scale` on a `LabeledScale` instance. The annotated type is `Scale`.
  """

  value: Any
  """
  Return current scale value.
  """

class OptionMenu(Menubutton):
  """
  Themed OptionMenu, based after tkinter's OptionMenu, which allows the user to select a value from a menu.
  """

  def set_menu(self, default: str | None=None, *values: str) -> None:
    """
    Build a new menu of radiobuttons with *values and optionally a default value.
    """
    ...
