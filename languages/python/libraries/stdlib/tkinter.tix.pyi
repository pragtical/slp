"""
Removed in Python 3.13. Extension widgets for Tk.
"""

WINDOW: str
"""
Declared as `WINDOW = 'window'`. Use the symbolic name because values can differ between platforms or releases.
"""

TEXT: str
"""
Declared as `TEXT = 'text'`. Use the symbolic name because values can differ between platforms or releases.
"""

STATUS: str
"""
Declared as `STATUS = 'status'`. Use the symbolic name because values can differ between platforms or releases.
"""

IMMEDIATE: str
"""
Declared as `IMMEDIATE = 'immediate'`. Use the symbolic name because values can differ between platforms or releases.
"""

IMAGE: str
"""
Declared as `IMAGE = 'image'`. Use the symbolic name because values can differ between platforms or releases.
"""

IMAGETEXT: str
"""
Declared as `IMAGETEXT = 'imagetext'`. Use the symbolic name because values can differ between platforms or releases.
"""

BALLOON: str
"""
Declared as `BALLOON = 'balloon'`. Use the symbolic name because values can differ between platforms or releases.
"""

AUTO: str
"""
Declared as `AUTO = 'auto'`. Use the symbolic name because values can differ between platforms or releases.
"""

ACROSSTOP: str
"""
Declared as `ACROSSTOP = 'acrosstop'`. Use the symbolic name because values can differ between platforms or releases.
"""

ASCII: str
"""
Declared as `ASCII = 'ascii'`. Use the symbolic name because values can differ between platforms or releases.
"""

CELL: str
"""
Declared as `CELL = 'cell'`. Use the symbolic name because values can differ between platforms or releases.
"""

COLUMN: str
"""
Declared as `COLUMN = 'column'`. Use the symbolic name because values can differ between platforms or releases.
"""

DECREASING: str
"""
Declared as `DECREASING = 'decreasing'`. Use the symbolic name because values can differ between platforms or releases.
"""

INCREASING: str
"""
Declared as `INCREASING = 'increasing'`. Use the symbolic name because values can differ between platforms or releases.
"""

INTEGER: str
"""
Declared as `INTEGER = 'integer'`. Use the symbolic name because values can differ between platforms or releases.
"""

MAIN: str
"""
Declared as `MAIN = 'main'`. Use the symbolic name because values can differ between platforms or releases.
"""

MAX: str
"""
Declared as `MAX = 'max'`. Use the symbolic name because values can differ between platforms or releases.
"""

REAL: str
"""
Declared as `REAL = 'real'`. Use the symbolic name because values can differ between platforms or releases.
"""

ROW: str
"""
Declared as `ROW = 'row'`. Use the symbolic name because values can differ between platforms or releases.
"""

S_REGION: str
"""
Declared as `S_REGION = 's-region'`. Use the symbolic name because values can differ between platforms or releases.
"""

X_REGION: str
"""
Declared as `X_REGION = 'x-region'`. Use the symbolic name because values can differ between platforms or releases.
"""

Y_REGION: str
"""
Declared as `Y_REGION = 'y-region'`. Use the symbolic name because values can differ between platforms or releases.
"""

TCL_DONT_WAIT: int
"""
Declared as `TCL_DONT_WAIT = 2`. Use the symbolic name because values can differ between platforms or releases.
"""

TCL_WINDOW_EVENTS: int
"""
Declared as `TCL_WINDOW_EVENTS = 4`. Use the symbolic name because values can differ between platforms or releases.
"""

TCL_FILE_EVENTS: int
"""
Declared as `TCL_FILE_EVENTS = 8`. Use the symbolic name because values can differ between platforms or releases.
"""

TCL_TIMER_EVENTS: int
"""
Declared as `TCL_TIMER_EVENTS = 16`. Use the symbolic name because values can differ between platforms or releases.
"""

TCL_IDLE_EVENTS: int
"""
Declared as `TCL_IDLE_EVENTS = 32`. Use the symbolic name because values can differ between platforms or releases.
"""

TCL_ALL_EVENTS: int
"""
Declared as `TCL_ALL_EVENTS = 0`. Use the symbolic name because values can differ between platforms or releases.
"""

class tixCommand:
  """
  The tix commands provide access to miscellaneous elements of Tix's internal state and the Tix application context. Most of the information manipulated by these commands pertains to the application as a whole, or to a screen or display, rather than to a particular window.
  """

  def tix_addbitmapdir(self, directory: str) -> None:
    """
    Tix maintains a list of directories under which the tix_getimage and tix_getbitmap commands will search for image files. The standard bitmap directory is $TIX_LIBRARY/bitmaps. The addbitmapdir command adds directory into this list. By using this command, the image files of an applications can also be located using the tix_getimage or tix_getbitmap command.
    """
    ...

  def tix_cget(self, option: str) -> Any:
    """
    Returns the current value of the configuration option given by option. Option may be any of the options described in the CONFIGURATION OPTIONS section.
    """
    ...

  def tix_configure(self, cnf: dict[str, Any] | None=None, **kw: Any) -> Any:
    """
    Query or modify the configuration options of the Tix application context. If no option is specified, returns a dictionary all of the available options. If option is specified with no value, then the command returns a list describing the one named option (this list will be identical to the corresponding sublist of the value returned if no option is specified).
    """
    ...

  def tix_filedialog(self, dlgclass: str | None=None) -> str:
    """
    Returns the file selection dialog that may be shared among different calls from this application. This command will create a file selection dialog widget when it is called the first time. This dialog will be returned by all subsequent calls to tix_filedialog. An optional dlgclass parameter can be passed to specified what type of file selection dialog widget is desired.
    """
    ...

  def tix_getbitmap(self, name: str) -> str:
    """
    Locates a bitmap file of the name name.xpm or name in one of the bitmap directories (see the tix_addbitmapdir command above). By using tix_getbitmap, you can avoid hard coding the pathnames of the bitmap files in your application. When successful, it returns the complete pathname of the bitmap file, prefixed with the character '@'. The returned value can be used to configure the -bitmap option of the TK and Tix widgets.
    """
    ...

  def tix_getimage(self, name: str) -> str:
    """
    Locates an image file of the name name.xpm, name.xbm or name.ppm in one of the bitmap directories (see the addbitmapdir command above). If more than one file with the same name (but different extensions) exist, then the image type is chosen according to the depth of the X display: xbm images are chosen on monochrome displays and color images are chosen on color displays.
    """
    ...

  def tix_option_get(self, name: str) -> Any:
    """
    Gets the options maintained by the Tix scheme mechanism.
    """
    ...

  def tix_resetoptions(self, newScheme: str, newFontSet: str, newScmPrio: str | None=None) -> None:
    """
    Resets the scheme and fontset of the Tix application to newScheme and newFontSet, respectively. This affects only those widgets created after this call. Therefore, it is best to call the resetoptions command before the creation of any widgets in a Tix application.
    """
    ...

class Tk(tixCommand):
  """
  Toplevel widget of Tix which represents mostly the main window of an application. It has an associated Tcl interpreter.
  """

class TixWidget:
  """
  A TixWidget class is used to package all (or most) Tix widgets.
  """

  def set_silent(self, value: str) -> None:
    """
    Set a variable without calling its action routine
    """
    ...

  def subwidget(self, name: str) -> tkinter.Widget:
    """
    Return the named subwidget (which must have been created by the sub-class).
    """
    ...

  def subwidgets_all(self) -> list[tkinter.Widget]:
    """
    Return all subwidgets.
    """
    ...

  def config_all(self, option: Any, value: Any) -> None:
    """
    Set configuration options for all subwidgets (and self).
    """
    ...

  def image_create(self, imgtype: str, cnf: dict[str, Any]={}, master: tkinter.Widget | None=None, **kw) -> None:
    """
    Embed an image at *index* and return the name assigned to this image instance, which may then be used as an index or passed to the other `image_*` methods. The options, given in *cnf* and *kw*, include *image* (the Tk image to display), *name* (a base name for the instance), *align*, *padx* and *pady*.
    """
    ...

  def image_delete(self, imgname: str) -> None:
    """
    Use `TixWidget.image_delete` to control image delete on this Tix widget. Tix is a legacy Tk extension removed from Python 3.13.
    """
    ...

class TixSubWidget(TixWidget):
  """
  Subwidget class.
  """

class DisplayStyle:
  """
  DisplayStyle - handle configuration options shared by (multiple) Display Items
  """

  def delete(self) -> None:
    """
    Delegates to `self.tk.call(self.stylename, 'delete')`.
    """
    ...

  def config(self, cnf: dict[str, Any]={}, **kw) -> Any:
    """
    Returns `self._getconfigure(self.stylename, 'configure', *self._options(cnf, kw))`.
    """
    ...

class Balloon(TixWidget):
  """
  Balloon help widget.
  """

  def bind_widget(self, widget: tkinter.Widget, cnf: dict[str, Any]={}, **kw) -> None:
    """
    Bind balloon widget to another. One balloon widget may be bound to several widgets at the same time
    """
    ...

  def unbind_widget(self, widget: tkinter.Widget) -> None:
    """
    Delegates to `self.tk.call(self._w, 'unbind', widget._w)`.
    """
    ...

class ButtonBox(TixWidget):
  """
  ButtonBox - A container for pushbuttons. Subwidgets are the buttons added with the add method.
  """

  def add(self, name: str, cnf: dict[str, Any]={}, **kw) -> tkinter.Widget:
    """
    Add a button with given name to box.
    """
    ...

  def invoke(self, name: str) -> None:
    """
    Invoke the command associated with the button, if there is one, and return its result, or an empty string if no command is associated with the button. This is ignored if the button's state is `disabled`.
    """
    ...

class ComboBox(TixWidget):
  """
  ComboBox - an Entry field with a dropdown menu. The user can select a choice by either typing in the entry subwidget or selecting from the listbox subwidget.
  """

  def add_history(self, str: str) -> None:
    """
    Delegates to `self.tk.call(self._w, 'addhistory', str)`.
    """
    ...

  def append_history(self, str: str) -> None:
    """
    Delegates to `self.tk.call(self._w, 'appendhistory', str)`.
    """
    ...

  def insert(self, index: int, str: str) -> None:
    """
    Delegates to `self.tk.call(self._w, 'insert', index, str)`.
    """
    ...

  def pick(self, index: int) -> None:
    """
    Delegates to `self.tk.call(self._w, 'pick', index)`.
    """
    ...

class Control(TixWidget):
  """
  Control - An entry field with value change arrows. The user can adjust the value by pressing the two arrow buttons or by entering the value directly into the entry. The new value will be checked against the user-defined upper and lower limits.
  """

  def decrement(self) -> None:
    """
    Delegates to `self.tk.call(self._w, 'decr')`.
    """
    ...

  def increment(self) -> None:
    """
    Delegates to `self.tk.call(self._w, 'incr')`.
    """
    ...

  def invoke(self) -> None:
    """
    Delegates to `self.tk.call(self._w, 'invoke')`.
    """
    ...

class LabelEntry(TixWidget):
  """
  LabelEntry - Entry field with label. Packages an entry widget and a label into one mega widget. It can be used to simplify the creation of ``entry-form'' type of interface.
  """

class LabelFrame(TixWidget):
  """
  LabelFrame - Labelled Frame container. Packages a frame widget and a label into one mega widget. To create widgets inside a LabelFrame widget, one creates the new widgets relative to the frame subwidget and manage them inside the frame subwidget.
  """

class Meter(TixWidget):
  """
  The Meter widget can be used to show the progress of a background job which may take a long time to execute.
  """

class OptionMenu(TixWidget):
  """
  OptionMenu - creates a menu button of options.
  """

  def add_command(self, name: str, cnf: dict[str, Any]={}, **kw) -> None:
    """
    Delegates to `self.tk.call(self._w, 'add', 'command', name, *self._options(cnf, kw))`.
    """
    ...

  def add_separator(self, name: str, cnf: dict[str, Any]={}, **kw) -> None:
    """
    Delegates to `self.tk.call(self._w, 'add', 'separator', name, *self._options(cnf, kw))`.
    """
    ...

  def delete(self, name: str) -> None:
    """
    Delegates to `self.tk.call(self._w, 'delete', name)`.
    """
    ...

  def disable(self, name: str) -> None:
    """
    Delegates to `self.tk.call(self._w, 'disable', name)`.
    """
    ...

  def enable(self, name: str) -> None:
    """
    Delegates to `self.tk.call(self._w, 'enable', name)`.
    """
    ...

class PopupMenu(TixWidget):
  """
  PopupMenu widget can be used as a replacement of the tk_popup command. The advantage of the Tix PopupMenu widget is it requires less application code to manipulate.
  """

  def bind_widget(self, widget: tkinter.Widget) -> None:
    """
    Delegates to `self.tk.call(self._w, 'bind', widget._w)`.
    """
    ...

  def unbind_widget(self, widget: tkinter.Widget) -> None:
    """
    Delegates to `self.tk.call(self._w, 'unbind', widget._w)`.
    """
    ...

  def post_widget(self, widget: tkinter.Widget, x: int, y: int) -> None:
    """
    Delegates to `self.tk.call(self._w, 'post', widget._w, x, y)`.
    """
    ...

class Select(TixWidget):
  """
  Select - Container of button subwidgets. It can be used to provide radio-box or check-box style of selection options for the user.
  """

  def add(self, name: str, cnf: dict[str, Any]={}, **kw) -> tkinter.Widget:
    """
    Use `Select.add` to control add on this Tix widget. Tix is a legacy Tk extension removed from Python 3.13.
    """
    ...

  def invoke(self, name: str) -> None:
    """
    Delegates to `self.tk.call(self._w, 'invoke', name)`.
    """
    ...

class StdButtonBox(TixWidget):
  """
  StdButtonBox - Standard Button Box (OK, Apply, Cancel and Help)
  """

  def invoke(self, name: str) -> None:
    """
    Invoke the command associated with the button, if there is one, and return its result, or an empty string if no command is associated with the button. This is ignored if the button's state is `disabled`.
    """
    ...

class DirList(TixWidget):
  """
  DirList - displays a list view of a directory, its previous directories and its sub-directories. The user can choose one of the directories displayed in the list or change to another directory.
  """

  def chdir(self, dir: str) -> None:
    """
    Delegates to `self.tk.call(self._w, 'chdir', dir)`.
    """
    ...

class DirTree(TixWidget):
  """
  DirTree - Directory Listing in a hierarchical view. Displays a tree view of a directory, its previous directories and its sub-directories. The user can choose one of the directories displayed in the list or change to another directory.
  """

  def chdir(self, dir: str) -> None:
    """
    Delegates to `self.tk.call(self._w, 'chdir', dir)`.
    """
    ...

class DirSelectDialog(TixWidget):
  """
  The DirSelectDialog widget presents the directories in the file system in a dialog window. The user can use this dialog window to navigate through the file system to select the desired directory.
  """

  def popup(self) -> None:
    """
    Delegates to `self.tk.call(self._w, 'popup')`.
    """
    ...

  def popdown(self) -> None:
    """
    Delegates to `self.tk.call(self._w, 'popdown')`.
    """
    ...

class DirSelectBox(TixWidget):
  """
  DirSelectBox - Motif style file select box. It is generally used for the user to choose a file. FileSelectBox stores the files mostly recently selected into a ComboBox widget so that they can be quickly selected again.
  """

class ExFileSelectBox(TixWidget):
  """
  ExFileSelectBox - MS Windows style file select box. It provides a convenient method for the user to select files.
  """

  def filter(self) -> None:
    """
    Delegates to `self.tk.call(self._w, 'filter')`.
    """
    ...

  def invoke(self) -> None:
    """
    Delegates to `self.tk.call(self._w, 'invoke')`.
    """
    ...

class FileSelectBox(TixWidget):
  """
  ExFileSelectBox - Motif style file select box. It is generally used for the user to choose a file. FileSelectBox stores the files mostly recently selected into a ComboBox widget so that they can be quickly selected again.
  """

  def apply_filter(self) -> None:
    """
    Delegates to `self.tk.call(self._w, 'filter')`.
    """
    ...

  def invoke(self) -> None:
    """
    Delegates to `self.tk.call(self._w, 'invoke')`.
    """
    ...

class FileEntry(TixWidget):
  """
  FileEntry - Entry field with button that invokes a FileSelectDialog. The user can type in the filename manually. Alternatively, the user can press the button widget that sits next to the entry, which will bring up a file selection dialog.
  """

  def invoke(self) -> None:
    """
    Delegates to `self.tk.call(self._w, 'invoke')`.
    """
    ...

  def file_dialog(self) -> None:
    """
    Use `FileEntry.file_dialog` to control file dialog on this Tix widget. Tix is a legacy Tk extension removed from Python 3.13.
    """
    ...

class HList(TixWidget):
  """
  HList - Hierarchy display widget can be used to display any data that have a hierarchical structure, for example, file system directory trees. The list entries are indented and connected by branch lines according to their places in the hierarchy.
  """

  def add(self, entry: str, cnf: dict[str, Any]={}, **kw) -> tkinter.Widget:
    """
    Returns `self.tk.call(self._w, 'add', entry, *self._options(cnf, kw))`.
    """
    ...

  def add_child(self, parent: str | None=None, cnf: dict[str, Any]={}, **kw) -> tkinter.Widget:
    """
    Register child for `HList`.
    """
    ...

  def anchor_set(self, entry: str) -> None:
    """
    Delegates to `self.tk.call(self._w, 'anchor', 'set', entry)`.
    """
    ...

  def anchor_clear(self) -> None:
    """
    Delegates to `self.tk.call(self._w, 'anchor', 'clear')`.
    """
    ...

  def column_width(self, col: int=0, width: int | None=None, chars: int | None=None) -> int | None:
    """
    Use `HList.column_width` to control column width on this Tix widget. Tix is a legacy Tk extension removed from Python 3.13.
    """
    ...

  def delete_all(self) -> None:
    """
    Delegates to `self.tk.call(self._w, 'delete', 'all')`.
    """
    ...

  def delete_entry(self, entry: str) -> None:
    """
    Delegates to `self.tk.call(self._w, 'delete', 'entry', entry)`.
    """
    ...

  def delete_offsprings(self, entry: str) -> None:
    """
    Delegates to `self.tk.call(self._w, 'delete', 'offsprings', entry)`.
    """
    ...

  def delete_siblings(self, entry: str) -> None:
    """
    Delegates to `self.tk.call(self._w, 'delete', 'siblings', entry)`.
    """
    ...

  def dragsite_set(self, index: int) -> None:
    """
    Delegates to `self.tk.call(self._w, 'dragsite', 'set', index)`.
    """
    ...

  def dragsite_clear(self) -> None:
    """
    Delegates to `self.tk.call(self._w, 'dragsite', 'clear')`.
    """
    ...

  def dropsite_set(self, index: int) -> None:
    """
    Delegates to `self.tk.call(self._w, 'dropsite', 'set', index)`.
    """
    ...

  def dropsite_clear(self) -> None:
    """
    Delegates to `self.tk.call(self._w, 'dropsite', 'clear')`.
    """
    ...

  def header_create(self, col: int, cnf: dict[str, Any]={}, **kw) -> None:
    """
    Delegates to `self.tk.call(self._w, 'header', 'create', col, *self._options(cnf, kw))`.
    """
    ...

  def header_configure(self, col: int, cnf: dict[str, Any]={}, **kw) -> Incomplete | None:
    """
    Use `HList.header_configure` to control header configure on this Tix widget. Tix is a legacy Tk extension removed from Python 3.13.
    """
    ...

  def header_cget(self, col: int, opt) -> Any:
    """
    Returns `self.tk.call(self._w, 'header', 'cget', col, opt)`.
    """
    ...

  def header_exists(self, col: int) -> bool:
    """
    Returns `self.tk.getboolean(self.tk.call(self._w, 'header', 'exist', col))`.
    """
    ...

  def header_exist(self, col: int) -> bool:
    """
    Use `HList.header_exist` to control header exist on this Tix widget. Tix is a legacy Tk extension removed from Python 3.13.
    """
    ...

  def header_delete(self, col: int) -> None:
    """
    Delegates to `self.tk.call(self._w, 'header', 'delete', col)`.
    """
    ...

  def header_size(self, col: int) -> int:
    """
    Returns `self.tk.call(self._w, 'header', 'size', col)`.
    """
    ...

  def hide_entry(self, entry: str) -> None:
    """
    Delegates to `self.tk.call(self._w, 'hide', 'entry', entry)`.
    """
    ...

  def indicator_create(self, entry: str, cnf: dict[str, Any]={}, **kw) -> None:
    """
    Delegates to `self.tk.call(self._w, 'indicator', 'create', entry, *self._options(cnf, kw))`.
    """
    ...

  def indicator_configure(self, entry: str, cnf: dict[str, Any]={}, **kw) -> Incomplete | None:
    """
    Use `HList.indicator_configure` to control indicator configure on this Tix widget. Tix is a legacy Tk extension removed from Python 3.13.
    """
    ...

  def indicator_cget(self, entry: str, opt) -> Any:
    """
    Returns `self.tk.call(self._w, 'indicator', 'cget', entry, opt)`.
    """
    ...

  def indicator_exists(self, entry: str) -> bool:
    """
    Returns `self.tk.call(self._w, 'indicator', 'exists', entry)`.
    """
    ...

  def indicator_delete(self, entry: str) -> None:
    """
    Delegates to `self.tk.call(self._w, 'indicator', 'delete', entry)`.
    """
    ...

  def indicator_size(self, entry: str) -> int:
    """
    Returns `self.tk.call(self._w, 'indicator', 'size', entry)`.
    """
    ...

  def info_anchor(self) -> str:
    """
    Returns `self.tk.call(self._w, 'info', 'anchor')`.
    """
    ...

  def info_bbox(self, entry: str) -> tuple[int, int, int, int]:
    """
    Use `HList.info_bbox` to control info bbox on this Tix widget. Tix is a legacy Tk extension removed from Python 3.13.
    """
    ...

  def info_children(self, entry: str | None=None) -> tuple[str, ...]:
    """
    Use `HList.info_children` to control info children on this Tix widget. Tix is a legacy Tk extension removed from Python 3.13.
    """
    ...

  def info_data(self, entry: str) -> Any:
    """
    Returns `self.tk.call(self._w, 'info', 'data', entry)`.
    """
    ...

  def info_dragsite(self) -> str:
    """
    Returns `self.tk.call(self._w, 'info', 'dragsite')`.
    """
    ...

  def info_dropsite(self) -> str:
    """
    Returns `self.tk.call(self._w, 'info', 'dropsite')`.
    """
    ...

  def info_exists(self, entry: str) -> bool:
    """
    Returns `self.tk.call(self._w, 'info', 'exists', entry)`.
    """
    ...

  def info_hidden(self, entry: str) -> bool:
    """
    Returns `self.tk.call(self._w, 'info', 'hidden', entry)`.
    """
    ...

  def info_next(self, entry: str) -> str:
    """
    Returns `self.tk.call(self._w, 'info', 'next', entry)`.
    """
    ...

  def info_parent(self, entry: str) -> str:
    """
    Returns `self.tk.call(self._w, 'info', 'parent', entry)`.
    """
    ...

  def info_prev(self, entry: str) -> str:
    """
    Returns `self.tk.call(self._w, 'info', 'prev', entry)`.
    """
    ...

  def info_selection(self) -> tuple[str, ...]:
    """
    Use `HList.info_selection` to control info selection on this Tix widget. Tix is a legacy Tk extension removed from Python 3.13.
    """
    ...

  def item_cget(self, entry: str, col: int, opt) -> Any:
    """
    Returns `self.tk.call(self._w, 'item', 'cget', entry, col, opt)`.
    """
    ...

  def item_configure(self, entry: str, col: int, cnf: dict[str, Any]={}, **kw) -> Incomplete | None:
    """
    Use `HList.item_configure` to control item configure on this Tix widget. Tix is a legacy Tk extension removed from Python 3.13.
    """
    ...

  def item_create(self, entry: str, col: int, cnf: dict[str, Any]={}, **kw) -> None:
    """
    Delegates to `self.tk.call(self._w, 'item', 'create', entry, col, *self._options(cnf, kw))`.
    """
    ...

  def item_exists(self, entry: str, col: int) -> bool:
    """
    Returns `self.tk.call(self._w, 'item', 'exists', entry, col)`.
    """
    ...

  def item_delete(self, entry: str, col: int) -> None:
    """
    Delegates to `self.tk.call(self._w, 'item', 'delete', entry, col)`.
    """
    ...

  def entrycget(self, entry: str, opt) -> Any:
    """
    Returns `self.tk.call(self._w, 'entrycget', entry, opt)`.
    """
    ...

  def entryconfigure(self, entry: str, cnf: dict[str, Any]={}, **kw) -> Incomplete | None:
    """
    Query or modify the configuration options of the entry given by *index*. This mirrors `Misc.configure`, except that it applies to an individual entry rather than to the menu as a whole. With no options, it returns a dictionary describing the current options of the entry; otherwise it sets the given options. The supported options are those accepted by `add` for the entry's type. `entryconfig` is an alias of `!entryconfigure`.
    """
    ...

  def nearest(self, y: int) -> str:
    """
    Returns `self.tk.call(self._w, 'nearest', y)`.
    """
    ...

  def see(self, entry: str) -> None:
    """
    Delegates to `self.tk.call(self._w, 'see', entry)`.
    """
    ...

  def selection_clear(self, cnf: dict[str, Any]={}, **kw) -> None:
    """
    Delegates to `self.tk.call(self._w, 'selection', 'clear', *self._options(cnf, kw))`.
    """
    ...

  def selection_includes(self, entry: str) -> bool:
    """
    Returns `self.tk.call(self._w, 'selection', 'includes', entry)`.
    """
    ...

  def selection_set(self, first: str, last: str | None=None) -> None:
    """
    Delegates to `self.tk.call(self._w, 'selection', 'set', first, last)`.
    """
    ...

  def show_entry(self, entry: str) -> None:
    """
    Returns `self.tk.call(self._w, 'show', 'entry', entry)`.
    """
    ...

class CheckList(TixWidget):
  """
  The CheckList widget displays a list of items to be selected by the user. CheckList acts similarly to the Tk checkbutton or radiobutton widgets, except it is capable of handling many more items than checkbuttons or radiobuttons.
  """

  def autosetmode(self) -> None:
    """
    This command calls the setmode method for all the entries in this Tree widget: if an entry has no child entries, its mode is set to none. Otherwise, if the entry has any hidden child entries, its mode is set to open; otherwise its mode is set to close.
    """
    ...

  def close(self, entrypath: str) -> None:
    """
    Close the entry given by entryPath if its mode is close.
    """
    ...

  def getmode(self, entrypath: str) -> str:
    """
    Returns the current mode of the entry given by entryPath.
    """
    ...

  def open(self, entrypath: str) -> None:
    """
    Open the entry given by entryPath if its mode is open.
    """
    ...

  def getselection(self, mode: str='on') -> tuple[str, ...]:
    """
    Returns a list of items whose status matches status. If status is not specified, the list of items in the "on" status will be returned. Mode can be on, off, default
    """
    ...

  def getstatus(self, entrypath: str) -> str:
    """
    Returns the current status of entryPath.
    """
    ...

  def setstatus(self, entrypath: str, mode: str='on') -> None:
    """
    Sets the status of entryPath to be status. A bitmap will be displayed next to the entry its status is on, off or default.
    """
    ...

class Tree(TixWidget):
  """
  Tree - The tixTree widget can be used to display hierarchical data in a tree form. The user can adjust the view of the tree by opening or closing parts of the tree.
  """

  def autosetmode(self) -> None:
    """
    This command calls the setmode method for all the entries in this Tree widget: if an entry has no child entries, its mode is set to none. Otherwise, if the entry has any hidden child entries, its mode is set to open; otherwise its mode is set to close.
    """
    ...

  def close(self, entrypath: str) -> None:
    """
    Close the entry given by entryPath if its mode is close.
    """
    ...

  def getmode(self, entrypath: str) -> str:
    """
    Returns the current mode of the entry given by entryPath.
    """
    ...

  def open(self, entrypath: str) -> None:
    """
    Open the entry given by entryPath if its mode is open.
    """
    ...

  def setmode(self, entrypath: str, mode: str='none') -> None:
    """
    This command is used to indicate whether the entry given by entryPath has children entries and whether the children are visible. mode must be one of open, close or none. If mode is set to open, a (+) indicator is drawn next the entry. If mode is set to close, a (-) indicator is drawn next the entry. If mode is set to none, no indicators will be drawn for this entry. The default mode is none.
    """
    ...

class TList(TixWidget):
  """
  TList - Hierarchy display widget which can be used to display data in a tabular format. The list entries of a TList widget are similar to the entries in the Tk listbox widget. The main differences are (1) the TList widget can display the list entries in a two dimensional format and (2) you can use graphical images as well as multiple colors and fonts for the list entries.
  """

  def active_set(self, index: int) -> None:
    """
    Delegates to `self.tk.call(self._w, 'active', 'set', index)`.
    """
    ...

  def active_clear(self) -> None:
    """
    Delegates to `self.tk.call(self._w, 'active', 'clear')`.
    """
    ...

  def anchor_set(self, index: int) -> None:
    """
    Delegates to `self.tk.call(self._w, 'anchor', 'set', index)`.
    """
    ...

  def anchor_clear(self) -> None:
    """
    Delegates to `self.tk.call(self._w, 'anchor', 'clear')`.
    """
    ...

  def delete(self, from_: int, to: int | None=None) -> None:
    """
    Delegates to `self.tk.call(self._w, 'delete', from_, to)`.
    """
    ...

  def dragsite_set(self, index: int) -> None:
    """
    Delegates to `self.tk.call(self._w, 'dragsite', 'set', index)`.
    """
    ...

  def dragsite_clear(self) -> None:
    """
    Delegates to `self.tk.call(self._w, 'dragsite', 'clear')`.
    """
    ...

  def dropsite_set(self, index: int) -> None:
    """
    Delegates to `self.tk.call(self._w, 'dropsite', 'set', index)`.
    """
    ...

  def dropsite_clear(self) -> None:
    """
    Delegates to `self.tk.call(self._w, 'dropsite', 'clear')`.
    """
    ...

  def insert(self, index: int, cnf: dict[str, Any]={}, **kw) -> None:
    """
    Delegates to `self.tk.call(self._w, 'insert', index, *self._options(cnf, kw))`.
    """
    ...

  def info_active(self) -> int:
    """
    Returns `self.tk.call(self._w, 'info', 'active')`.
    """
    ...

  def info_anchor(self) -> int:
    """
    Returns `self.tk.call(self._w, 'info', 'anchor')`.
    """
    ...

  def info_down(self, index: int) -> int:
    """
    Returns `self.tk.call(self._w, 'info', 'down', index)`.
    """
    ...

  def info_left(self, index: int) -> int:
    """
    Returns `self.tk.call(self._w, 'info', 'left', index)`.
    """
    ...

  def info_right(self, index: int) -> int:
    """
    Returns `self.tk.call(self._w, 'info', 'right', index)`.
    """
    ...

  def info_selection(self) -> tuple[int, ...]:
    """
    Use `TList.info_selection` to control info selection on this Tix widget. Tix is a legacy Tk extension removed from Python 3.13.
    """
    ...

  def info_size(self) -> int:
    """
    Returns `self.tk.call(self._w, 'info', 'size')`.
    """
    ...

  def info_up(self, index: int) -> int:
    """
    Returns `self.tk.call(self._w, 'info', 'up', index)`.
    """
    ...

  def nearest(self, x: int, y: int) -> int:
    """
    Returns `self.tk.call(self._w, 'nearest', x, y)`.
    """
    ...

  def see(self, index: int) -> None:
    """
    Delegates to `self.tk.call(self._w, 'see', index)`.
    """
    ...

  def selection_clear(self, cnf: dict[str, Any]={}, **kw) -> None:
    """
    Delegates to `self.tk.call(self._w, 'selection', 'clear', *self._options(cnf, kw))`.
    """
    ...

  def selection_includes(self, index: int) -> bool:
    """
    Returns `self.tk.call(self._w, 'selection', 'includes', index)`.
    """
    ...

  def selection_set(self, first: int, last: int | None=None) -> None:
    """
    Delegates to `self.tk.call(self._w, 'selection', 'set', first, last)`.
    """
    ...

class PanedWindow(TixWidget):
  """
  PanedWindow - Multi-pane container widget allows the user to interactively manipulate the sizes of several panes. The panes can be arranged either vertically or horizontally.The user changes the sizes of the panes by dragging the resize handle between two panes.
  """

  def add(self, name: str, cnf: dict[str, Any]={}, **kw) -> None:
    """
    Use `PanedWindow.add` to control add on this Tix widget. Tix is a legacy Tk extension removed from Python 3.13.
    """
    ...

  def delete(self, name: str) -> None:
    """
    Delete each of the items given by the *tagOrIds* arguments.
    """
    ...

  def forget(self, name: str) -> None:
    """
    Delegates to `self.tk.call(self._w, 'forget', name)`.
    """
    ...

  def panecget(self, entry: str, opt) -> Any:
    """
    Returns `self.tk.call(self._w, 'panecget', entry, opt)`.
    """
    ...

  def paneconfigure(self, entry: str, cnf: dict[str, Any]={}, **kw) -> Incomplete | None:
    """
    Query or modify the management options of the pane containing the widget *tagOrId*. With no options, it returns a dictionary describing all of the available options for the pane; given a single option name as a string, it returns a description of that one option; otherwise it sets the given options.
    """
    ...

  def panes(self) -> list[tkinter.Widget]:
    """
    Return a tuple of the widgets managed by the panedwindow, one per pane, in order.
    """
    ...

class ListNoteBook(TixWidget):
  """
  A ListNoteBook widget is very similar to the TixNoteBook widget: it can be used to display many windows in a limited space using a notebook metaphor. The notebook is divided into a stack of pages (windows). At one time only one of these pages can be shown. The user can navigate through these pages by choosing the name of the desired page in the hlist subwidget.
  """

  def add(self, name: str, cnf: dict[str, Any]={}, **kw) -> None:
    """
    Use `ListNoteBook.add` to control add on this Tix widget. Tix is a legacy Tk extension removed from Python 3.13.
    """
    ...

  def page(self, name: str) -> tkinter.Widget:
    """
    Returns `self.subwidget(name)`.
    """
    ...

  def pages(self) -> list[tkinter.Widget]:
    """
    Use `ListNoteBook.pages` to control pages on this Tix widget. Tix is a legacy Tk extension removed from Python 3.13.
    """
    ...

  def raise_page(self, name: str) -> None:
    """
    Delegates to `self.tk.call(self._w, 'raise', name)`.
    """
    ...

class NoteBook(TixWidget):
  """
  NoteBook - Multi-page container widget (tabbed notebook metaphor).
  """

  def add(self, name: str, cnf: dict[str, Any]={}, **kw) -> None:
    """
    Use `NoteBook.add` to control add on this Tix widget. Tix is a legacy Tk extension removed from Python 3.13.
    """
    ...

  def delete(self, name: str) -> None:
    """
    Delete each of the items given by the *tagOrIds* arguments.
    """
    ...

  def page(self, name: str) -> tkinter.Widget:
    """
    Returns `self.subwidget(name)`.
    """
    ...

  def pages(self) -> list[tkinter.Widget]:
    """
    Use `NoteBook.pages` to control pages on this Tix widget. Tix is a legacy Tk extension removed from Python 3.13.
    """
    ...

  def raise_page(self, name: str) -> None:
    """
    Delegates to `self.tk.call(self._w, 'raise', name)`.
    """
    ...

  def raised(self) -> bool:
    """
    Returns `self.tk.call(self._w, 'raised')`.
    """
    ...

class InputOnly(TixWidget):
  """
  InputOnly - Invisible widget. Unix only.
  """

class Form:
  """
  The Tix Form geometry manager
  """

  def config(self, cnf: dict[str, Any]={}, **kw) -> None:
    """
    Delegates to `self.tk.call('tixForm', self._w, *self._options(cnf, kw))`.
    """
    ...

  def form(self, cnf: dict[str, Any]={}, **kw) -> None:
    """
    Use `Form.form` to control form on this Tix widget. Tix is a legacy Tk extension removed from Python 3.13.
    """
    ...

  def check(self) -> bool:
    """
    Returns `self.tk.call('tixForm', 'check', self._w)`.
    """
    ...

  def forget(self) -> None:
    """
    Delegates to `self.tk.call('tixForm', 'forget', self._w)`.
    """
    ...

  def grid(self, xsize: int=0, ysize: int=0) -> tuple[int, int] | None:
    """
    Manage the window as a gridded window and define the relationship between grid units and pixels. *baseWidth* and *baseHeight* are the numbers of grid units for the window's internally requested size, and *widthInc* and *heightInc* are the pixel sizes of a horizontal and vertical grid unit. Empty strings turn off gridded management.
    """
    ...

  def info(self, option: str | None=None) -> Any:
    """
    Return a dictionary of the widget's current packing options. `info` is an alias of `!pack_info`.
    """
    ...

  def slaves(self) -> list[tkinter.Widget]:
    """
    Return a list of the child widgets managed by this container with the pack geometry manager, in packing order.
    """
    ...
