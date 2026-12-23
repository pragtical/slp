"""
Windows registry access.
"""

def CloseKey(hkey: _KeyType, /) -> None:
  """
  Closes a previously opened registry key.  The *hkey* argument specifies a previously opened key.
  """
  ...

def ConnectRegistry(computer_name: str | None, key: _KeyType, /) -> HKEYType:
  """
  Establishes a connection to a predefined registry handle on another computer, and returns a handle object.
  """
  ...

def CreateKey(key: _KeyType, sub_key: str | None, /) -> HKEYType:
  """
  Creates or opens the specified key, returning a
  """
  ...

def CreateKeyEx(key: _KeyType, sub_key: str | None, reserved: int=0, access: int=131078) -> HKEYType:
  """
  Creates or opens the specified key, returning a
  """
  ...

def DeleteKey(key: _KeyType, sub_key: str, /) -> None:
  """
  Deletes the specified key.
  """
  ...

def DeleteKeyEx(key: _KeyType, sub_key: str, access: int=256, reserved: int=0) -> None:
  """
  Deletes the specified key.
  """
  ...

def DeleteTree(key: _KeyType, sub_key: str | None=None, /) -> None:
  """
  Delete tree from `winreg`.
  """
  ...

def DeleteValue(key: _KeyType, value: str, /) -> None:
  """
  Removes a named value from a registry key.
  """
  ...

def EnumKey(key: _KeyType, index: int, /) -> str:
  """
  Enumerates subkeys of an open registry key, returning a string.
  """
  ...

def EnumValue(key: _KeyType, index: int, /) -> tuple[str, Any, int]:
  """
  Enumerates values of an open registry key, returning a tuple.
  """
  ...

def ExpandEnvironmentStrings(string: str, /) -> str:
  """
  Expands environment variable placeholders `%NAME%` in strings like
  """
  ...

def FlushKey(key: _KeyType, /) -> None:
  """
  Writes all the attributes of a key to the registry.
  """
  ...

def LoadKey(key: _KeyType, sub_key: str, file_name: str, /) -> None:
  """
  Creates a subkey under the specified key and stores registration information from a specified file into that subkey.
  """
  ...

def OpenKey(key: _KeyType, sub_key: str | None, reserved: int=0, access: int=131097) -> HKEYType:
  """
  Opens the specified key, returning a handle object.
  """
  ...

def OpenKeyEx(key: _KeyType, sub_key: str | None, reserved: int=0, access: int=131097) -> HKEYType:
  """
  Opens the specified key, returning a `handle object`.
  """
  ...

def QueryInfoKey(key: _KeyType, /) -> tuple[int, int, int]:
  """
  Returns information about a key, as a tuple.
  """
  ...

def QueryValue(key: _KeyType, sub_key: str | None, /) -> str:
  """
  Retrieves the unnamed value for a key, as a string.
  """
  ...

def QueryValueEx(key: _KeyType, name: str, /) -> tuple[Any, int]:
  """
  Retrieves the type and data for a specified value name associated with an open registry key.
  """
  ...

def SaveKey(key: _KeyType, file_name: str, /) -> None:
  """
  Saves the specified key, and all its subkeys to the specified file.
  """
  ...

def SetValue(key: _KeyType, sub_key: str | None, type: int, value: str, /) -> None:
  """
  Associates a value with a specified key.
  """
  ...

def SetValueEx(key: _KeyType, value_name: str | None, reserved: Unused, type: Literal[4, 5], value: int | None, /) -> None:
  """
  Stores data in the value field of an open registry key.
  """
  ...

def SetValueEx(key: _KeyType, value_name: str | None, reserved: Unused, type: Literal[1, 2], value: str | None, /) -> None:
  """
  Stores data in the value field of an open registry key.
  """
  ...

def SetValueEx(key: _KeyType, value_name: str | None, reserved: Unused, type: Literal[7], value: list[str] | None, /) -> None:
  """
  Stores data in the value field of an open registry key.
  """
  ...

def SetValueEx(key: _KeyType, value_name: str | None, reserved: Unused, type: Literal[0, 3, 8, 9, 10, 11], value: ReadableBuffer | None, /) -> None:
  """
  Stores data in the value field of an open registry key.
  """
  ...

def SetValueEx(key: _KeyType, value_name: str | None, reserved: Unused, type: int, value: int | str | list[str] | ReadableBuffer | None, /) -> None:
  """
  Stores data in the value field of an open registry key.
  """
  ...

def DisableReflectionKey(key: _KeyType, /) -> None:
  """
  Disables registry reflection for 32-bit processes running on a 64-bit operating system.
  """
  ...

def EnableReflectionKey(key: _KeyType, /) -> None:
  """
  Restores registry reflection for the specified disabled key.
  """
  ...

def QueryReflectionKey(key: _KeyType, /) -> bool:
  """
  Determines the reflection state for the specified key.
  """
  ...

HKEY_CLASSES_ROOT: int
"""
Registry entries subordinate to this key define types (or classes) of documents and the properties associated with those types. Shell and COM applications use the information stored under this key.
"""

HKEY_CURRENT_USER: int
"""
Registry entries subordinate to this key define the preferences of the current user. These preferences include the settings of environment variables, data about program groups, colors, printers, network connections, and application preferences.
"""

HKEY_LOCAL_MACHINE: int
"""
Registry entries subordinate to this key define the physical state of the computer, including data about the bus type, system memory, and installed hardware and software.
"""

HKEY_USERS: int
"""
Registry entries subordinate to this key define the default user configuration for new users on the local computer and the user configuration for the current user.
"""

HKEY_PERFORMANCE_DATA: int
"""
Registry entries subordinate to this key allow you to access performance data. The data is not actually stored in the registry; the registry functions cause the system to collect the data from its source.
"""

HKEY_CURRENT_CONFIG: int
"""
Contains information about the current hardware profile of the local computer system.
"""

HKEY_DYN_DATA: int
"""
This key is not used in versions of Windows after 98.
"""

KEY_ALL_ACCESS: int
"""
Declared as `KEY_ALL_ACCESS = 983103`. Use the symbolic name because values can differ between platforms or releases.
"""

KEY_WRITE: int
"""
Declared as `KEY_WRITE = 131078`. Use the symbolic name because values can differ between platforms or releases.
"""

KEY_READ: int
"""
Declared as `KEY_READ = 131097`. Use the symbolic name because values can differ between platforms or releases.
"""

KEY_EXECUTE: int
"""
Declared as `KEY_EXECUTE = 131097`. Use the symbolic name because values can differ between platforms or releases.
"""

KEY_QUERY_VALUE: int
"""
Declared as `KEY_QUERY_VALUE = 1`. Use the symbolic name because values can differ between platforms or releases.
"""

KEY_SET_VALUE: int
"""
Declared as `KEY_SET_VALUE = 2`. Use the symbolic name because values can differ between platforms or releases.
"""

KEY_CREATE_SUB_KEY: int
"""
Declared as `KEY_CREATE_SUB_KEY = 4`. Use the symbolic name because values can differ between platforms or releases.
"""

KEY_ENUMERATE_SUB_KEYS: int
"""
Declared as `KEY_ENUMERATE_SUB_KEYS = 8`. Use the symbolic name because values can differ between platforms or releases.
"""

KEY_NOTIFY: int
"""
Declared as `KEY_NOTIFY = 16`. Use the symbolic name because values can differ between platforms or releases.
"""

KEY_CREATE_LINK: int
"""
Declared as `KEY_CREATE_LINK = 32`. Use the symbolic name because values can differ between platforms or releases.
"""

KEY_WOW64_64KEY: int
"""
Declared as `KEY_WOW64_64KEY = 256`. Use the symbolic name because values can differ between platforms or releases.
"""

KEY_WOW64_32KEY: int
"""
Declared as `KEY_WOW64_32KEY = 512`. Use the symbolic name because values can differ between platforms or releases.
"""

REG_BINARY: int
"""
Declared as `REG_BINARY = 3`. Use the symbolic name because values can differ between platforms or releases.
"""

REG_DWORD: int
"""
Declared as `REG_DWORD = 4`. Use the symbolic name because values can differ between platforms or releases.
"""

REG_DWORD_LITTLE_ENDIAN: int
"""
Declared as `REG_DWORD_LITTLE_ENDIAN = 4`. Use the symbolic name because values can differ between platforms or releases.
"""

REG_DWORD_BIG_ENDIAN: int
"""
Declared as `REG_DWORD_BIG_ENDIAN = 5`. Use the symbolic name because values can differ between platforms or releases.
"""

REG_EXPAND_SZ: int
"""
Declared as `REG_EXPAND_SZ = 2`. Use the symbolic name because values can differ between platforms or releases.
"""

REG_LINK: int
"""
Declared as `REG_LINK = 6`. Use the symbolic name because values can differ between platforms or releases.
"""

REG_MULTI_SZ: int
"""
Declared as `REG_MULTI_SZ = 7`. Use the symbolic name because values can differ between platforms or releases.
"""

REG_NONE: int
"""
Declared as `REG_NONE = 0`. Use the symbolic name because values can differ between platforms or releases.
"""

REG_QWORD: int
"""
Declared as `REG_QWORD = 11`. Use the symbolic name because values can differ between platforms or releases.
"""

REG_QWORD_LITTLE_ENDIAN: int
"""
Declared as `REG_QWORD_LITTLE_ENDIAN = 11`. Use the symbolic name because values can differ between platforms or releases.
"""

REG_RESOURCE_LIST: int
"""
Declared as `REG_RESOURCE_LIST = 8`. Use the symbolic name because values can differ between platforms or releases.
"""

REG_FULL_RESOURCE_DESCRIPTOR: int
"""
Declared as `REG_FULL_RESOURCE_DESCRIPTOR = 9`. Use the symbolic name because values can differ between platforms or releases.
"""

REG_RESOURCE_REQUIREMENTS_LIST: int
"""
Declared as `REG_RESOURCE_REQUIREMENTS_LIST = 10`. Use the symbolic name because values can differ between platforms or releases.
"""

REG_SZ: int
"""
Declared as `REG_SZ = 1`. Use the symbolic name because values can differ between platforms or releases.
"""

REG_CREATED_NEW_KEY: int
"""
Declared as `REG_CREATED_NEW_KEY = 1`. Use the symbolic name because values can differ between platforms or releases.
"""

REG_LEGAL_CHANGE_FILTER: int
"""
Declared as `REG_LEGAL_CHANGE_FILTER = 268435471`. Use the symbolic name because values can differ between platforms or releases.
"""

REG_LEGAL_OPTION: int
"""
Declared as `REG_LEGAL_OPTION = 31`. Use the symbolic name because values can differ between platforms or releases.
"""

REG_NOTIFY_CHANGE_ATTRIBUTES: int
"""
Declared as `REG_NOTIFY_CHANGE_ATTRIBUTES = 2`. Use the symbolic name because values can differ between platforms or releases.
"""

REG_NOTIFY_CHANGE_LAST_SET: int
"""
Declared as `REG_NOTIFY_CHANGE_LAST_SET = 4`. Use the symbolic name because values can differ between platforms or releases.
"""

REG_NOTIFY_CHANGE_NAME: int
"""
Declared as `REG_NOTIFY_CHANGE_NAME = 1`. Use the symbolic name because values can differ between platforms or releases.
"""

REG_NOTIFY_CHANGE_SECURITY: int
"""
Declared as `REG_NOTIFY_CHANGE_SECURITY = 8`. Use the symbolic name because values can differ between platforms or releases.
"""

REG_NO_LAZY_FLUSH: int
"""
Declared as `REG_NO_LAZY_FLUSH = 4`. Use the symbolic name because values can differ between platforms or releases.
"""

REG_OPENED_EXISTING_KEY: int
"""
Declared as `REG_OPENED_EXISTING_KEY = 2`. Use the symbolic name because values can differ between platforms or releases.
"""

REG_OPTION_BACKUP_RESTORE: int
"""
Declared as `REG_OPTION_BACKUP_RESTORE = 4`. Use the symbolic name because values can differ between platforms or releases.
"""

REG_OPTION_CREATE_LINK: int
"""
Declared as `REG_OPTION_CREATE_LINK = 2`. Use the symbolic name because values can differ between platforms or releases.
"""

REG_OPTION_NON_VOLATILE: int
"""
Declared as `REG_OPTION_NON_VOLATILE = 0`. Use the symbolic name because values can differ between platforms or releases.
"""

REG_OPTION_OPEN_LINK: int
"""
Declared as `REG_OPTION_OPEN_LINK = 8`. Use the symbolic name because values can differ between platforms or releases.
"""

REG_OPTION_RESERVED: int
"""
Declared as `REG_OPTION_RESERVED = 0`. Use the symbolic name because values can differ between platforms or releases.
"""

REG_OPTION_VOLATILE: int
"""
Declared as `REG_OPTION_VOLATILE = 1`. Use the symbolic name because values can differ between platforms or releases.
"""

REG_REFRESH_HIVE: int
"""
Declared as `REG_REFRESH_HIVE = 2`. Use the symbolic name because values can differ between platforms or releases.
"""

REG_WHOLE_HIVE_VOLATILE: int
"""
Declared as `REG_WHOLE_HIVE_VOLATILE = 1`. Use the symbolic name because values can differ between platforms or releases.
"""

error: OSError
"""
Declared as `error = OSError`.
"""

class HKEYType:
  """
  Represents hkey type in `winreg`. Returned by `winreg.ConnectRegistry()` and `winreg.CreateKey()`.
  """

  def Close(self) -> None:
    """
    Closes the underlying Windows handle.
    """
    ...

  def Detach(self) -> int:
    """
    Detaches the Windows handle from the handle object.
    """
    ...

  handle: int
  """
  Handle exposed by `HKEYType`. Read it from the instance as `obj.handle`.
  """
