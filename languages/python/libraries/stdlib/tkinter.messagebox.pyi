"""
Interface to the standard Tk message boxes.
"""

ERROR: str
"""
Declared as `ERROR = 'error'`. Use the symbolic name because values can differ between platforms or releases.
"""

INFO: str
"""
Declared as `INFO = 'info'`. Use the symbolic name because values can differ between platforms or releases.
"""

QUESTION: str
"""
Declared as `QUESTION = 'question'`. Use the symbolic name because values can differ between platforms or releases.
"""

WARNING: str
"""
Declared as `WARNING = 'warning'`. Use the symbolic name because values can differ between platforms or releases.
"""

ABORTRETRYIGNORE: str
"""
Declared as `ABORTRETRYIGNORE = 'abortretryignore'`. Use the symbolic name because values can differ between platforms or releases.
"""

OK: str
"""
Declared as `OK = 'ok'`. Use the symbolic name because values can differ between platforms or releases.
"""

OKCANCEL: str
"""
Declared as `OKCANCEL = 'okcancel'`. Use the symbolic name because values can differ between platforms or releases.
"""

RETRYCANCEL: str
"""
Declared as `RETRYCANCEL = 'retrycancel'`. Use the symbolic name because values can differ between platforms or releases.
"""

YESNO: str
"""
Declared as `YESNO = 'yesno'`. Use the symbolic name because values can differ between platforms or releases.
"""

YESNOCANCEL: str
"""
Declared as `YESNOCANCEL = 'yesnocancel'`. Use the symbolic name because values can differ between platforms or releases.
"""

ABORT: str
"""
Declared as `ABORT = 'abort'`. Use the symbolic name because values can differ between platforms or releases.
"""

RETRY: str
"""
Declared as `RETRY = 'retry'`. Use the symbolic name because values can differ between platforms or releases.
"""

IGNORE: str
"""
Declared as `IGNORE = 'ignore'`. Use the symbolic name because values can differ between platforms or releases.
"""

CANCEL: str
"""
Declared as `CANCEL = 'cancel'`. Use the symbolic name because values can differ between platforms or releases.
"""

YES: str
"""
Declared as `YES = 'yes'`. Use the symbolic name because values can differ between platforms or releases.
"""

NO: str
"""
Declared as `NO = 'no'`. Use the symbolic name because values can differ between platforms or releases.
"""

class Message(Dialog):
  """
  A message box
  """

  command: ClassVar[str]
  """
  Class attribute. Access it on the class with `tkinter.messagebox.Message.command`.
  """

def showinfo(title: str | None=None, message: str | None=None, *, detail: str=..., icon: Literal['error', 'info', 'question', 'warning']=..., default: Literal['ok']='ok', parent: Misc=...) -> str:
  """
  Show an info message
  """
  ...

def showwarning(title: str | None=None, message: str | None=None, *, detail: str=..., icon: Literal['error', 'info', 'question', 'warning']=..., default: Literal['ok']='ok', parent: Misc=...) -> str:
  """
  Show a warning message
  """
  ...

def showerror(title: str | None=None, message: str | None=None, *, detail: str=..., icon: Literal['error', 'info', 'question', 'warning']=..., default: Literal['ok']='ok', parent: Misc=...) -> str:
  """
  Show an error message
  """
  ...

def askquestion(title: str | None=None, message: str | None=None, *, detail: str=..., icon: Literal['error', 'info', 'question', 'warning']=..., default: Literal['yes', 'no']=..., parent: Misc=...) -> str:
  """
  Ask a question; return the symbolic name of the selected button
  """
  ...

def askokcancel(title: str | None=None, message: str | None=None, *, detail: str=..., icon: Literal['error', 'info', 'question', 'warning']=..., default: Literal['ok', 'cancel']=..., parent: Misc=...) -> bool:
  """
  Ask if operation should proceed; return True if the answer is ok
  """
  ...

def askyesno(title: str | None=None, message: str | None=None, *, detail: str=..., icon: Literal['error', 'info', 'question', 'warning']=..., default: Literal['yes', 'no']=..., parent: Misc=...) -> bool:
  """
  Ask a question; return True if the answer is yes
  """
  ...

def askyesnocancel(title: str | None=None, message: str | None=None, *, detail: str=..., icon: Literal['error', 'info', 'question', 'warning']=..., default: Literal['cancel', 'yes', 'no']=..., parent: Misc=...) -> bool | None:
  """
  Ask a question; return True if the answer is yes, None if cancelled
  """
  ...

def askretrycancel(title: str | None=None, message: str | None=None, *, detail: str=..., icon: Literal['error', 'info', 'question', 'warning']=..., default: Literal['retry', 'cancel']=..., parent: Misc=...) -> bool:
  """
  Ask if operation should be retried; return True if the answer is retry
  """
  ...
