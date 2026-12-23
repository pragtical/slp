import std/logging

## This module implements a simple logger.
module logging

  ## Logs a message at the specified level to all registered handlers.
  template log*(level: Level, args: varargs[string, `$`])

  ## Logs a debug message to all registered handlers.
  template debug*(args: varargs[string, `$`])

  ## Logs an info message to all registered handlers.
  template info*(args: varargs[string, `$`])

  ## Logs an notice to all registered handlers.
  template notice*(args: varargs[string, `$`])

  ## Logs a warning message to all registered handlers.
  template warn*(args: varargs[string, `$`])

  ## Logs an error message to all registered handlers.
  template error*(args: varargs[string, `$`])

  ## Logs a fatal error message to all registered handlers.
  template fatal*(args: varargs[string, `$`])

  ## Adds a logger to the list of registered handlers.
  proc addHandler*(handler: Logger)

  ## Removes a logger from the list of registered handlers.
  proc removeHandler*(handler: Logger)

  ## Returns a list of all the registered handlers.
  proc getHandlers*(): seq[Logger]

  ## Sets the global log filter.
  proc setLogFilter*(lvl: Level)

  ## Gets the global log filter.
  proc getLogFilter*(): Level
