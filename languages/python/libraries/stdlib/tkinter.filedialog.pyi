"""
File selection dialog classes.
"""

dialogstates: dict[Hashable, tuple[str, str]]
"""
Access `tkinter.filedialog.dialogstates` as a `dict[Hashable, tuple[str, str]]` value after importing `tkinter.filedialog`.
"""

class FileDialog:
  """
  Standard file selection dialog -- no checks on selected file.
  """

  title: str
  """
  Read `value.title` on a `FileDialog` instance. The annotated type is `str`.
  """

  master: Misc
  """
  Read `value.master` on a `FileDialog` instance. The annotated type is `Misc`.
  """

  directory: str | None
  """
  Read `value.directory` on a `FileDialog` instance. Handle `None` before using the value.
  """

  top: Toplevel
  """
  Read `value.top` on a `FileDialog` instance. The annotated type is `Toplevel`.
  """

  botframe: Frame
  """
  Read `value.botframe` on a `FileDialog` instance. The annotated type is `Frame`.
  """

  selection: Entry
  """
  Read `value.selection` on a `FileDialog` instance. The annotated type is `Entry`.
  """

  filter: Entry
  """
  Read `value.filter` on a `FileDialog` instance. The annotated type is `Entry`.
  """

  midframe: Entry
  """
  Read `value.midframe` on a `FileDialog` instance. The annotated type is `Entry`.
  """

  filesbar: Scrollbar
  """
  Read `value.filesbar` on a `FileDialog` instance. The annotated type is `Scrollbar`.
  """

  files: Listbox
  """
  Read `value.files` on a `FileDialog` instance. The annotated type is `Listbox`.
  """

  dirsbar: Scrollbar
  """
  Read `value.dirsbar` on a `FileDialog` instance. The annotated type is `Scrollbar`.
  """

  dirs: Listbox
  """
  Read `value.dirs` on a `FileDialog` instance. The annotated type is `Listbox`.
  """

  ok_button: Button
  """
  Read `value.ok_button` on a `FileDialog` instance. The annotated type is `Button`.
  """

  filter_button: Button
  """
  Read `value.filter_button` on a `FileDialog` instance. The annotated type is `Button`.
  """

  cancel_button: Button
  """
  Read `value.cancel_button` on a `FileDialog` instance. The annotated type is `Button`.
  """

  how: str | None
  """
  Read `value.how` on a `FileDialog` instance. Handle `None` before using the value.
  """

  def go(self, dir_or_file: StrPath='.', pattern: StrPath='*', default: StrPath='', key: Hashable | None=None) -> Any:
    """
    Render dialog and start event loop.
    """
    ...

  def quit(self, how: str | None=None) -> None:
    """
    Exit dialog returning filename, if any.
    """
    ...

  def dirs_double_event(self, event: Event) -> None:
    """
    Event handler for double-click event on directory.
    """
    ...

  def dirs_select_event(self, event: Event) -> None:
    """
    Event handler for click event on directory.
    """
    ...

  def files_double_event(self, event: Event) -> None:
    """
    Event handler for double-click event on file.
    """
    ...

  def files_select_event(self, event: Event) -> None:
    """
    Event handler for single-click event on file.
    """
    ...

  def ok_event(self, event: Event) -> None:
    """
    Exit dialog returning current selection.
    """
    ...

  def ok_command(self) -> None:
    """
    Called when the user confirms the current selection. The base implementation accepts the selection and closes the dialog;
    """
    ...

  def filter_command(self, event: Event | None=None) -> None:
    """
    Filter the files by directory.
    """
    ...

  def get_filter(self) -> tuple[str, str]:
    """
    Retrieve the file filter currently in use.
    """
    ...

  def get_selection(self) -> str:
    """
    Retrieve the currently selected item.
    """
    ...

  def cancel_command(self, event: Event | None=None) -> None:
    """
    Trigger the termination of the dialog window.
    """
    ...

  def set_filter(self, dir: StrPath, pat: StrPath) -> None:
    """
    Set the file filter.
    """
    ...

  def set_selection(self, file: StrPath) -> None:
    """
    Update the current file selection to *file*.
    """
    ...

class LoadFileDialog(FileDialog):
  """
  File selection dialog which checks that the file exists.
  """

  title: str
  """
  Read `value.title` on a `LoadFileDialog` instance. The annotated type is `str`.
  """

  def ok_command(self) -> None:
    """
    Test that a file is provided and that the selection indicates an already existing file.
    """
    ...

class SaveFileDialog(FileDialog):
  """
  File selection dialog which checks that the file may be created.
  """

  title: str
  """
  Read `value.title` on a `SaveFileDialog` instance. The annotated type is `str`.
  """

  def ok_command(self) -> None:
    """
    Test whether or not the selection points to a valid file that is not a directory. Confirmation is required if an already existing file is selected.
    """
    ...

class Open:
  """
  The above three classes provide native dialog windows for loading and saving files and for selecting a directory.
  """

  command: ClassVar[str]
  """
  Class attribute. Access it on the class with `tkinter.filedialog.Open.command`.
  """

class SaveAs:
  """
  Use `tkinter.filedialog.SaveAs` in annotations or in `isinstance(value, tkinter.filedialog.SaveAs)` for runtime classes.
  """

  command: ClassVar[str]
  """
  Class attribute. Access it on the class with `tkinter.filedialog.SaveAs.command`.
  """

class Directory:
  """
  Ask for a directory
  """

  command: ClassVar[str]
  """
  Class attribute. Access it on the class with `tkinter.filedialog.Directory.command`.
  """

def asksaveasfilename(*, confirmoverwrite: bool | None=True, defaultextension: str | None='', filetypes: Iterable[tuple[str, str | list[str] | tuple[str, ...]]] | None=..., initialdir: StrOrBytesPath | None=..., initialfile: StrOrBytesPath | None=..., parent: Misc | None=..., title: str | None=..., typevariable: StringVar | str | None=...) -> str:
  """
  Ask for a filename to save as
  """
  ...

def askopenfilename(*, defaultextension: str | None='', filetypes: Iterable[tuple[str, str | list[str] | tuple[str, ...]]] | None=..., initialdir: StrOrBytesPath | None=..., initialfile: StrOrBytesPath | None=..., parent: Misc | None=..., title: str | None=..., typevariable: StringVar | str | None=...) -> str:
  """
  Ask for a filename to open
  """
  ...

def askopenfilenames(*, defaultextension: str | None='', filetypes: Iterable[tuple[str, str | list[str] | tuple[str, ...]]] | None=..., initialdir: StrOrBytesPath | None=..., initialfile: StrOrBytesPath | None=..., parent: Misc | None=..., title: str | None=..., typevariable: StringVar | str | None=...) -> Literal[''] | tuple[str, ...]:
  """
  Ask for multiple filenames to open
  """
  ...

def askdirectory(*, initialdir: StrOrBytesPath | None=..., mustexist: bool | None=False, parent: Misc | None=..., title: str | None=...) -> str:
  """
  Ask for a directory, and return the file name
  """
  ...

def asksaveasfile(mode: str='w', *, confirmoverwrite: bool | None=True, defaultextension: str | None='', filetypes: Iterable[tuple[str, str | list[str] | tuple[str, ...]]] | None=..., initialdir: StrOrBytesPath | None=..., initialfile: StrOrBytesPath | None=..., parent: Misc | None=..., title: str | None=..., typevariable: StringVar | str | None=...) -> IO[Incomplete] | None:
  """
  Ask for a filename to save as, and returned the opened file
  """
  ...

def askopenfile(mode: str='r', *, defaultextension: str | None='', filetypes: Iterable[tuple[str, str | list[str] | tuple[str, ...]]] | None=..., initialdir: StrOrBytesPath | None=..., initialfile: StrOrBytesPath | None=..., parent: Misc | None=..., title: str | None=..., typevariable: StringVar | str | None=...) -> IO[Incomplete] | None:
  """
  Ask for a filename to open, and returned the opened file
  """
  ...

def askopenfiles(mode: str='r', *, defaultextension: str | None='', filetypes: Iterable[tuple[str, str | list[str] | tuple[str, ...]]] | None=..., initialdir: StrOrBytesPath | None=..., initialfile: StrOrBytesPath | None=..., parent: Misc | None=..., title: str | None=..., typevariable: StringVar | str | None=...) -> tuple[IO[Incomplete], ...]:
  """
  Ask for multiple filenames and return the open file objects
  """
  ...

def test() -> None:
  """
  Simple test program.
  """
  ...
