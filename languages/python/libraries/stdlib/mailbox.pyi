"""
Read/write support for Maildir, mbox, MH, Babyl, and MMDF mailboxes.
"""

linesep: bytes
"""
Access `mailbox.linesep` as a `bytes` value after importing `mailbox`.
"""

class Mailbox:
  """
  A group of messages in a particular place.
  """

  def add(self, message: _MessageData) -> str:
    """
    Add message and return assigned key.
    """
    ...

  def remove(self, key: str) -> None:
    """
    Remove the keyed message; raise KeyError if it doesn't exist.
    """
    ...

  def discard(self, key: str) -> None:
    """
    If the keyed message exists, remove it.
    """
    ...

  def get(self, key: str, default: None=None) -> _MessageT_co | None:
    """
    Return the keyed message, or default if it doesn't exist.
    """
    ...

  def get(self, key: str, default: _T) -> _MessageT_co | _T:
    """
    Return the keyed message, or default if it doesn't exist.
    """
    ...

  def get_message(self, key: str) -> _MessageT_co:
    """
    Return a Message representation or raise a KeyError.
    """
    ...

  def get_string(self, key: str) -> str:
    """
    Return a string representation or raise a KeyError.
    """
    ...

  def get_bytes(self, key: str) -> bytes:
    """
    Return a byte string representation or raise a KeyError.
    """
    ...

  def get_file(self, key: str) -> _GetFileReturn:
    """
    Return a file-like representation or raise a KeyError.
    """
    ...

  def iterkeys(self) -> Iterator[str]:
    """
    Return an iterator over keys.
    """
    ...

  def keys(self) -> list[str]:
    """
    Return a list of keys.
    """
    ...

  def itervalues(self) -> Iterator[_MessageT_co]:
    """
    Return an iterator over all messages.
    """
    ...

  def values(self) -> list[_MessageT_co]:
    """
    Return a list of messages. Memory intensive.
    """
    ...

  def iteritems(self) -> Iterator[tuple[str, _MessageT_co]]:
    """
    Return an iterator over (key, message) tuples.
    """
    ...

  def items(self) -> list[tuple[str, _MessageT_co]]:
    """
    Return a list of (key, message) tuples. Memory intensive.
    """
    ...

  def clear(self) -> None:
    """
    Delete all messages.
    """
    ...

  def pop(self, key: str, default: None=None) -> _MessageT_co | None:
    """
    Delete the keyed message and return it, or default.
    """
    ...

  def pop(self, key: str, default: _T) -> _MessageT_co | _T:
    """
    Delete the keyed message and return it, or default.
    """
    ...

  def popitem(self) -> tuple[str, _MessageT_co]:
    """
    Delete an arbitrary (key, message) pair and return it.
    """
    ...

  def update(self, arg: _HasIteritems | SupportsItems[str, _MessageData] | Iterable[tuple[str, _MessageData]] | None=None) -> None:
    """
    Change the messages that correspond to certain keys.
    """
    ...

  def flush(self) -> None:
    """
    Write any pending changes to the disk.
    """
    ...

  def lock(self) -> None:
    """
    Lock the mailbox.
    """
    ...

  def unlock(self) -> None:
    """
    Unlock the mailbox if it is locked.
    """
    ...

  def close(self) -> None:
    """
    Flush and close the mailbox.
    """
    ...

class Maildir:
  """
  A qmail-style Maildir mailbox.
  """

  colon: str
  """
  Read `value.colon` on a `Maildir` instance. The annotated type is `str`.
  """

  def add(self, message: _MessageData | MaildirMessage) -> str:
    """
    Add message and return assigned key.
    """
    ...

  def remove(self, key: str) -> None:
    """
    Remove the keyed message; raise KeyError if it doesn't exist.
    """
    ...

  def get_message(self, key: str) -> MaildirMessage:
    """
    Return a Message representation or raise a KeyError.
    """
    ...

  def get_bytes(self, key: str) -> bytes:
    """
    Return a bytes representation or raise a KeyError.
    """
    ...

  def get_file(self, key: str) -> _ProxyFile:
    """
    Return a file-like representation or raise a KeyError.
    """
    ...

  def get_info(self, key: str) -> str:
    """
    Get the keyed message's "info" as a string.
    """
    ...

  def set_info(self, key: str, info: str) -> None:
    """
    Set the keyed message's "info" string.
    """
    ...

  def get_flags(self, key: str) -> str:
    """
    Return as a string the standard flags that are set on the keyed message.
    """
    ...

  def set_flags(self, key: str, flags: str) -> None:
    """
    Set the given flags and unset all others on the keyed message.
    """
    ...

  def add_flag(self, key: str, flag: str) -> None:
    """
    Set the given flag(s) without changing others on the keyed message.
    """
    ...

  def remove_flag(self, key: str, flag: str) -> None:
    """
    Unset the given string flag(s) without changing others on the keyed message.
    """
    ...

  def iterkeys(self) -> Iterator[str]:
    """
    Return an iterator over keys.
    """
    ...

  def flush(self) -> None:
    """
    Write any pending changes to disk.
    """
    ...

  def lock(self) -> None:
    """
    Lock the mailbox.
    """
    ...

  def unlock(self) -> None:
    """
    Unlock the mailbox if it is locked.
    """
    ...

  def close(self) -> None:
    """
    Flush and close the mailbox.
    """
    ...

  def list_folders(self) -> list[str]:
    """
    Return a list of folder names.
    """
    ...

  def get_folder(self, folder: str) -> Maildir:
    """
    Return a Maildir instance for the named folder.
    """
    ...

  def add_folder(self, folder: str) -> Maildir:
    """
    Create a folder and return a Maildir instance representing it.
    """
    ...

  def remove_folder(self, folder: str) -> None:
    """
    Delete the named folder, which must be empty.
    """
    ...

  def clean(self) -> None:
    """
    Delete old files in "tmp".
    """
    ...

  def next(self) -> str | None:
    """
    Return the next message in a one-time iteration.
    """
    ...

class mbox:
  """
  A classic mbox mailbox.
  """

class MMDF:
  """
  An MMDF mailbox.
  """

class MH:
  """
  An MH mailbox.
  """

  def add(self, message: _MessageData) -> str:
    """
    Add message and return assigned key.
    """
    ...

  def remove(self, key: str) -> None:
    """
    Remove the keyed message; raise KeyError if it doesn't exist.
    """
    ...

  def get_message(self, key: str) -> MHMessage:
    """
    Return a Message representation or raise a KeyError.
    """
    ...

  def get_bytes(self, key: str) -> bytes:
    """
    Return a bytes representation or raise a KeyError.
    """
    ...

  def get_file(self, key: str) -> _ProxyFile:
    """
    Return a file-like representation or raise a KeyError.
    """
    ...

  def iterkeys(self) -> Iterator[str]:
    """
    Return an iterator over keys.
    """
    ...

  def flush(self) -> None:
    """
    Write any pending changes to the disk.
    """
    ...

  def lock(self) -> None:
    """
    Lock the mailbox.
    """
    ...

  def unlock(self) -> None:
    """
    Unlock the mailbox if it is locked.
    """
    ...

  def close(self) -> None:
    """
    Flush and close the mailbox.
    """
    ...

  def list_folders(self) -> list[str]:
    """
    Return a list of folder names.
    """
    ...

  def get_folder(self, folder: StrPath) -> MH:
    """
    Return an MH instance for the named folder.
    """
    ...

  def add_folder(self, folder: StrPath) -> MH:
    """
    Create a folder and return an MH instance representing it.
    """
    ...

  def remove_folder(self, folder: StrPath) -> None:
    """
    Delete the named folder, which must be empty.
    """
    ...

  def get_sequences(self) -> dict[str, list[int]]:
    """
    Return a name-to-key-list dictionary to define each sequence.
    """
    ...

  def set_sequences(self, sequences: Mapping[str, Sequence[int]]) -> None:
    """
    Set sequences using the given name-to-key-list dictionary.
    """
    ...

  def pack(self) -> None:
    """
    Re-name messages to eliminate numbering gaps. Invalidates keys.
    """
    ...

class Babyl:
  """
  An Rmail-style Babyl mailbox.
  """

  def get_message(self, key: str) -> BabylMessage:
    """
    Return a Message representation or raise a KeyError.
    """
    ...

  def get_bytes(self, key: str) -> bytes:
    """
    Return a string representation or raise a KeyError.
    """
    ...

  def get_file(self, key: str) -> io.BytesIO:
    """
    Return a file-like representation or raise a KeyError.
    """
    ...

  def get_labels(self) -> list[str]:
    """
    Return a list of user-defined labels in the mailbox.
    """
    ...

class Message:
  """
  Message with mailbox-format-specific properties.
  """

class MaildirMessage(Message):
  """
  Message with Maildir-specific properties.
  """

  def get_subdir(self) -> str:
    """
    Return 'new' or 'cur'.
    """
    ...

  def set_subdir(self, subdir: Literal['new', 'cur']) -> None:
    """
    Set subdir to 'new' or 'cur'.
    """
    ...

  def get_flags(self) -> str:
    """
    Return as a string the flags that are set.
    """
    ...

  def set_flags(self, flags: Iterable[str]) -> None:
    """
    Set the given flags and unset all others.
    """
    ...

  def add_flag(self, flag: str) -> None:
    """
    Set the given flag(s) without changing others.
    """
    ...

  def remove_flag(self, flag: str) -> None:
    """
    Unset the given string flag(s) without changing others.
    """
    ...

  def get_date(self) -> int:
    """
    Return delivery date of message, in seconds since the epoch.
    """
    ...

  def set_date(self, date: float) -> None:
    """
    Set delivery date of message, in seconds since the epoch.
    """
    ...

  def get_info(self) -> str:
    """
    Get the message's "info" as a string.
    """
    ...

  def set_info(self, info: str) -> None:
    """
    Set the message's "info" string.
    """
    ...

class mboxMessage:
  """
  A message with mbox-specific behaviors. Parameter *message* has the same meaning as with the `Message` constructor.
  """

  def get_from(self) -> str:
    """
    Return a string representing the "From " line that marks the start of the message in an mbox mailbox. The leading "From " and the trailing newline are excluded.
    """
    ...

  def set_from(self, from_: str, time_: bool | tuple[int, int, int, int, int, int, int, int, int] | None=None) -> None:
    """
    Set the "From " line to *from_*, which should be specified without a leading "From " or trailing newline. For convenience, *time_* may be specified and will be formatted appropriately and appended to *from_*. If *time_* is specified, it should be a `time.struct_time` instance, a tuple suitable for passing to `time.strftime`, or `True` (to use
    """
    ...

  def get_flags(self) -> str:
    """
    Return a string specifying the flags that are currently set. If the message complies with the conventional format, the result is the concatenation in the following order of zero or one occurrence of each of `'R'`, `'O'`, `'D'`, `'F'`, and `'A'`.
    """
    ...

  def set_flags(self, flags: Iterable[str]) -> None:
    """
    Set the flags specified by *flags* and unset all others. Parameter *flags* should be the concatenation in any order of zero or more occurrences of each of `'R'`, `'O'`, `'D'`, `'F'`, and `'A'`.
    """
    ...

  def add_flag(self, flag: str) -> None:
    """
    Set the flag(s) specified by *flag* without changing other flags. To add more than one flag at a time, *flag* may be a string of more than one character.
    """
    ...

  def remove_flag(self, flag: str) -> None:
    """
    Unset the flag(s) specified by *flag* without changing other flags. To remove more than one flag at a time, *flag* may be a string of more than one character.
    """
    ...

class MHMessage(Message):
  """
  Message with MH-specific properties.
  """

  def get_sequences(self) -> list[str]:
    """
    Return a list of sequences that include the message.
    """
    ...

  def set_sequences(self, sequences: Iterable[str]) -> None:
    """
    Set the list of sequences that include the message.
    """
    ...

  def add_sequence(self, sequence: str) -> None:
    """
    Add sequence to list of sequences including the message.
    """
    ...

  def remove_sequence(self, sequence: str) -> None:
    """
    Remove sequence from the list of sequences including the message.
    """
    ...

class BabylMessage(Message):
  """
  Message with Babyl-specific properties.
  """

  def get_labels(self) -> list[str]:
    """
    Return a list of labels on the message.
    """
    ...

  def set_labels(self, labels: Iterable[str]) -> None:
    """
    Set the list of labels on the message.
    """
    ...

  def add_label(self, label: str) -> None:
    """
    Add label to list of labels on the message.
    """
    ...

  def remove_label(self, label: str) -> None:
    """
    Remove label from the list of labels on the message.
    """
    ...

  def get_visible(self) -> Message:
    """
    Return a Message representation of visible headers.
    """
    ...

  def set_visible(self, visible: _MessageData) -> None:
    """
    Set the Message representation of visible headers.
    """
    ...

  def update_visible(self) -> None:
    """
    Update and/or sensibly generate a set of visible headers.
    """
    ...

class MMDFMessage:
  """
  A message with MMDF-specific behaviors. Parameter *message* has the same meaning as with the `Message` constructor.
  """

  def get_from(self) -> str:
    """
    Return a string representing the "From " line that marks the start of the message in an mbox mailbox. The leading "From " and the trailing newline are excluded.
    """
    ...

  def set_from(self, from_: str, time_: bool | tuple[int, int, int, int, int, int, int, int, int] | None=None) -> None:
    """
    Set the "From " line to *from_*, which should be specified without a leading "From " or trailing newline. For convenience, *time_* may be specified and will be formatted appropriately and appended to *from_*. If *time_* is specified, it should be a `time.struct_time` instance, a tuple suitable for passing to `time.strftime`, or `True` (to use
    """
    ...

  def get_flags(self) -> str:
    """
    Return a string specifying the flags that are currently set. If the message complies with the conventional format, the result is the concatenation in the following order of zero or one occurrence of each of `'R'`, `'O'`, `'D'`, `'F'`, and `'A'`.
    """
    ...

  def set_flags(self, flags: Iterable[str]) -> None:
    """
    Set the flags specified by *flags* and unset all others. Parameter *flags* should be the concatenation in any order of zero or more occurrences of each of `'R'`, `'O'`, `'D'`, `'F'`, and `'A'`.
    """
    ...

  def add_flag(self, flag: str) -> None:
    """
    Set the flag(s) specified by *flag* without changing other flags. To add more than one flag at a time, *flag* may be a string of more than one character.
    """
    ...

  def remove_flag(self, flag: str) -> None:
    """
    Unset the flag(s) specified by *flag* without changing other flags. To remove more than one flag at a time, *flag* may be a string of more than one character.
    """
    ...

class Error(Exception):
  """
  Raised for module-specific errors.
  """

class NoSuchMailboxError(Error):
  """
  The specified mailbox does not exist and won't be created.
  """

class NotEmptyError(Error):
  """
  The specified mailbox is not empty and deletion was requested.
  """

class ExternalClashError(Error):
  """
  Another process caused an action to fail.
  """

class FormatError(Error):
  """
  A file appears to have an invalid format.
  """
