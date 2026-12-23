"""
Interfaces for launching and remotely controlling web browsers.
"""

class Error(Exception):
  """
  Exception raised when a browser control error occurs.
  """

def register(name: str, klass: Callable[[], BaseBrowser] | None, instance: BaseBrowser | None=None, *, preferred: bool=False) -> None:
  """
  Register a browser connector.
  """
  ...

def get(using: str | None=None) -> BaseBrowser:
  """
  Return a browser launcher instance appropriate for the environment.
  """
  ...

def open(url: str, new: int=0, autoraise: bool=True) -> bool:
  """
  Display url using the default browser.
  """
  ...

def open_new(url: str) -> bool:
  """
  Open url in a new window of the default browser.
  """
  ...

def open_new_tab(url: str) -> bool:
  """
  Open url in a new page ("tab") of the default browser.
  """
  ...

class BaseBrowser:
  """
  Parent class for all browsers. Do not use directly.
  """

  args: list[str]
  """
  Read `value.args` on a `BaseBrowser` instance. The annotated type is `list[str]`.
  """

  name: str
  """
  Read `value.name` on a `BaseBrowser` instance. The annotated type is `str`.
  """

  basename: str
  """
  Read `value.basename` on a `BaseBrowser` instance. The annotated type is `str`.
  """

  def open(self, url: str, new: int=0, autoraise: bool=True) -> bool:
    """
    Display *url* using the default browser. If *new* is 0, the *url* is opened in the same browser window if possible. If *new* is 1, a new browser window is opened if possible. If *new* is 2, a new browser page ("tab") is opened if possible. If *autoraise* is `True`, the window is raised if possible (note that under many window managers this will occur regardless of the setting of this variable).
    """
    ...

  def open_new(self, url: str) -> bool:
    """
    Returns `self.open(url, 1)`.
    """
    ...

  def open_new_tab(self, url: str) -> bool:
    """
    Returns `self.open(url, 2)`.
    """
    ...

class GenericBrowser(BaseBrowser):
  """
  Class for all browsers started with a command and without remote functionality.
  """

  def open(self, url: str, new: int=0, autoraise: bool=True) -> bool:
    """
    Display *url* using the default browser. If *new* is 0, the *url* is opened in the same browser window if possible. If *new* is 1, a new browser window is opened if possible. If *new* is 2, a new browser page ("tab") is opened if possible. If *autoraise* is `True`, the window is raised if possible (note that under many window managers this will occur regardless of the setting of this variable).
    """
    ...

class BackgroundBrowser(GenericBrowser):
  """
  Class for all browsers which are to be started in the background.
  """

class UnixBrowser(BaseBrowser):
  """
  Parent class for all Unix browsers with remote functionality.
  """

  def open(self, url: str, new: Literal[0, 1, 2]=0, autoraise: bool=True) -> bool:
    """
    Display *url* using the default browser. If *new* is 0, the *url* is opened in the same browser window if possible. If *new* is 1, a new browser window is opened if possible. If *new* is 2, a new browser page ("tab") is opened if possible. If *autoraise* is `True`, the window is raised if possible (note that under many window managers this will occur regardless of the setting of this variable).
    """
    ...

  raise_opts: list[str] | None
  """
  Read `value.raise_opts` on a `UnixBrowser` instance. Handle `None` before using the value.
  """

  background: bool
  """
  Read `value.background` on a `UnixBrowser` instance. The annotated type is `bool`.
  """

  redirect_stdout: bool
  """
  Read `value.redirect_stdout` on a `UnixBrowser` instance. The annotated type is `bool`.
  """

  remote_args: list[str]
  """
  Read `value.remote_args` on a `UnixBrowser` instance. The annotated type is `list[str]`.
  """

  remote_action: str
  """
  Read `value.remote_action` on a `UnixBrowser` instance. The annotated type is `str`.
  """

  remote_action_newwin: str
  """
  Read `value.remote_action_newwin` on a `UnixBrowser` instance. The annotated type is `str`.
  """

  remote_action_newtab: str
  """
  Read `value.remote_action_newtab` on a `UnixBrowser` instance. The annotated type is `str`.
  """

class Mozilla(UnixBrowser):
  """
  Launcher class for Mozilla browsers.
  """

class Galeon(UnixBrowser):
  """
  Launcher class for Galeon/Epiphany browsers.
  """

  raise_opts: list[str]
  """
  Read `value.raise_opts` on a `Galeon` instance. The annotated type is `list[str]`.
  """

class Grail(BaseBrowser):
  """
  Extends `BaseBrowser` for grail. Use `open` to work with an instance.
  """

  def open(self, url: str, new: int=0, autoraise: bool=True) -> bool:
    """
    Display *url* using the default browser. If *new* is 0, the *url* is opened in the same browser window if possible. If *new* is 1, a new browser window is opened if possible. If *new* is 2, a new browser page ("tab") is opened if possible. If *autoraise* is `True`, the window is raised if possible (note that under many window managers this will occur regardless of the setting of this variable).
    """
    ...

class Chrome(UnixBrowser):
  """
  Launcher class for Google Chrome browser.
  """

class Opera(UnixBrowser):
  """
  Launcher class for Opera browser.
  """

class Elinks(UnixBrowser):
  """
  Launcher class for Elinks browsers.
  """

class Konqueror(BaseBrowser):
  """
  Controller for the KDE File Manager (kfm, or Konqueror).
  """

  def open(self, url: str, new: int=0, autoraise: bool=True) -> bool:
    """
    Display *url* using the default browser. If *new* is 0, the *url* is opened in the same browser window if possible. If *new* is 1, a new browser window is opened if possible. If *new* is 2, a new browser page ("tab") is opened if possible. If *autoraise* is `True`, the window is raised if possible (note that under many window managers this will occur regardless of the setting of this variable).
    """
    ...

class WindowsDefault(BaseBrowser):
  """
  Extends `BaseBrowser` for windows default. Use `open` to work with an instance.
  """

  def open(self, url: str, new: int=0, autoraise: bool=True) -> bool:
    """
    Display *url* using the default browser. If *new* is 0, the *url* is opened in the same browser window if possible. If *new* is 1, a new browser window is opened if possible. If *new* is 2, a new browser page ("tab") is opened if possible. If *autoraise* is `True`, the window is raised if possible (note that under many window managers this will occur regardless of the setting of this variable).
    """
    ...

class MacOSX(BaseBrowser):
  """
  Extends `BaseBrowser` for MAC osx. Use `open` to work with an instance.
  """

  def open(self, url: str, new: int=0, autoraise: bool=True) -> bool:
    """
    Display *url* using the default browser. If *new* is 0, the *url* is opened in the same browser window if possible. If *new* is 1, a new browser window is opened if possible. If *new* is 2, a new browser page ("tab") is opened if possible. If *autoraise* is `True`, the window is raised if possible (note that under many window managers this will occur regardless of the setting of this variable).
    """
    ...

class MacOSXOSAScript(BaseBrowser):
  """
  Extends `BaseBrowser` for MAC osxosa script. Use `open` to work with an instance.
  """

  def open(self, url: str, new: int=0, autoraise: bool=True) -> bool:
    """
    Display *url* using the default browser. If *new* is 0, the *url* is opened in the same browser window if possible. If *new* is 1, a new browser window is opened if possible. If *new* is 2, a new browser page ("tab") is opened if possible. If *autoraise* is `True`, the window is raised if possible (note that under many window managers this will occur regardless of the setting of this variable).
    """
    ...
