"""
Unix syslog library routines.
"""

LOG_ALERT: int
"""
Declared as `LOG_ALERT = 1`. Use the symbolic name because values can differ between platforms or releases.
"""

LOG_AUTH: int
"""
Declared as `LOG_AUTH = 32`. Use the symbolic name because values can differ between platforms or releases.
"""

LOG_AUTHPRIV: int
"""
Declared as `LOG_AUTHPRIV = 80`. Use the symbolic name because values can differ between platforms or releases.
"""

LOG_CONS: int
"""
Declared as `LOG_CONS = 2`. Use the symbolic name because values can differ between platforms or releases.
"""

LOG_CRIT: int
"""
Declared as `LOG_CRIT = 2`. Use the symbolic name because values can differ between platforms or releases.
"""

LOG_CRON: int
"""
Declared as `LOG_CRON = 72`. Use the symbolic name because values can differ between platforms or releases.
"""

LOG_DAEMON: int
"""
Declared as `LOG_DAEMON = 24`. Use the symbolic name because values can differ between platforms or releases.
"""

LOG_DEBUG: int
"""
Declared as `LOG_DEBUG = 7`. Use the symbolic name because values can differ between platforms or releases.
"""

LOG_EMERG: int
"""
Declared as `LOG_EMERG = 0`. Use the symbolic name because values can differ between platforms or releases.
"""

LOG_ERR: int
"""
Declared as `LOG_ERR = 3`. Use the symbolic name because values can differ between platforms or releases.
"""

LOG_INFO: int
"""
Declared as `LOG_INFO = 6`. Use the symbolic name because values can differ between platforms or releases.
"""

LOG_KERN: int
"""
Declared as `LOG_KERN = 0`. Use the symbolic name because values can differ between platforms or releases.
"""

LOG_LOCAL0: int
"""
Declared as `LOG_LOCAL0 = 128`. Use the symbolic name because values can differ between platforms or releases.
"""

LOG_LOCAL1: int
"""
Declared as `LOG_LOCAL1 = 136`. Use the symbolic name because values can differ between platforms or releases.
"""

LOG_LOCAL2: int
"""
Declared as `LOG_LOCAL2 = 144`. Use the symbolic name because values can differ between platforms or releases.
"""

LOG_LOCAL3: int
"""
Declared as `LOG_LOCAL3 = 152`. Use the symbolic name because values can differ between platforms or releases.
"""

LOG_LOCAL4: int
"""
Declared as `LOG_LOCAL4 = 160`. Use the symbolic name because values can differ between platforms or releases.
"""

LOG_LOCAL5: int
"""
Declared as `LOG_LOCAL5 = 168`. Use the symbolic name because values can differ between platforms or releases.
"""

LOG_LOCAL6: int
"""
Declared as `LOG_LOCAL6 = 176`. Use the symbolic name because values can differ between platforms or releases.
"""

LOG_LOCAL7: int
"""
Declared as `LOG_LOCAL7 = 184`. Use the symbolic name because values can differ between platforms or releases.
"""

LOG_LPR: int
"""
Declared as `LOG_LPR = 48`. Use the symbolic name because values can differ between platforms or releases.
"""

LOG_MAIL: int
"""
Declared as `LOG_MAIL = 16`. Use the symbolic name because values can differ between platforms or releases.
"""

LOG_NDELAY: int
"""
Declared as `LOG_NDELAY = 8`. Use the symbolic name because values can differ between platforms or releases.
"""

LOG_NEWS: int
"""
Declared as `LOG_NEWS = 56`. Use the symbolic name because values can differ between platforms or releases.
"""

LOG_NOTICE: int
"""
Declared as `LOG_NOTICE = 5`. Use the symbolic name because values can differ between platforms or releases.
"""

LOG_NOWAIT: int
"""
Declared as `LOG_NOWAIT = 16`. Use the symbolic name because values can differ between platforms or releases.
"""

LOG_ODELAY: int
"""
Declared as `LOG_ODELAY = 4`. Use the symbolic name because values can differ between platforms or releases.
"""

LOG_PERROR: int
"""
Declared as `LOG_PERROR = 32`. Use the symbolic name because values can differ between platforms or releases.
"""

LOG_PID: int
"""
Declared as `LOG_PID = 1`. Use the symbolic name because values can differ between platforms or releases.
"""

LOG_SYSLOG: int
"""
Declared as `LOG_SYSLOG = 40`. Use the symbolic name because values can differ between platforms or releases.
"""

LOG_USER: int
"""
Declared as `LOG_USER = 8`. Use the symbolic name because values can differ between platforms or releases.
"""

LOG_UUCP: int
"""
Declared as `LOG_UUCP = 64`. Use the symbolic name because values can differ between platforms or releases.
"""

LOG_WARNING: int
"""
Declared as `LOG_WARNING = 4`. Use the symbolic name because values can differ between platforms or releases.
"""

LOG_FTP: int
"""
Declared as `LOG_FTP = 88`. Use the symbolic name because values can differ between platforms or releases.
"""

LOG_INSTALL: int
"""
Declared as `LOG_INSTALL = 112`. Use the symbolic name because values can differ between platforms or releases.
"""

LOG_LAUNCHD: int
"""
Declared as `LOG_LAUNCHD = 192`. Use the symbolic name because values can differ between platforms or releases.
"""

LOG_NETINFO: int
"""
Declared as `LOG_NETINFO = 96`. Use the symbolic name because values can differ between platforms or releases.
"""

LOG_RAS: int
"""
Declared as `LOG_RAS = 120`. Use the symbolic name because values can differ between platforms or releases.
"""

LOG_REMOTEAUTH: int
"""
Declared as `LOG_REMOTEAUTH = 104`. Use the symbolic name because values can differ between platforms or releases.
"""

def LOG_MASK(pri: int, /) -> int:
  """
  Log mask using `syslog`. The result is returned as `int`.
  """
  ...

def LOG_UPTO(pri: int, /) -> int:
  """
  Log upto using `syslog`. The result is returned as `int`.
  """
  ...

def closelog() -> None:
  """
  Reset the syslog module values and call the system library `closelog()`.
  """
  ...

def openlog(ident: str=..., logoption: int=0, facility: int=...) -> None:
  """
  Logging options of subsequent `syslog` calls can be set by calling
  """
  ...

def setlogmask(maskpri: int, /) -> int:
  """
  Set the priority mask to *maskpri* and return the previous mask value.  Calls to `syslog` with a priority level not set in *maskpri* are ignored. The default is to log all priorities.  The function `LOG_MASK(pri)` calculates the mask for the individual priority *pri*.  The function `LOG_UPTO(pri)` calculates the mask for all priorities up to and including *pri*.
  """
  ...

def syslog(priority: int, message: str) -> None:
  """
  Send the string *message* to the system logger.  A trailing newline is added if necessary.  Each message is tagged with a priority composed of a *facility* and a *level*.  The optional *priority* argument, which defaults to `LOG_INFO`, determines the message priority.  If the facility is not encoded in *priority* using logical-or (`LOG_INFO | LOG_USER`), the value given in the `openlog` call is used.
  """
  ...

def syslog(message: str) -> None:
  """
  Send the string *message* to the system logger.  A trailing newline is added if necessary.  Each message is tagged with a priority composed of a *facility* and a *level*.  The optional *priority* argument, which defaults to `LOG_INFO`, determines the message priority.  If the facility is not encoded in *priority* using logical-or (`LOG_INFO | LOG_USER`), the value given in the `openlog` call is used.
  """
  ...
