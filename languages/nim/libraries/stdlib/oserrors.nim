import std/oserrors

## The `std/oserrors` module implements OS error reporting.
module oserrors

  ## Converts an OS error code into a human readable string.
  proc osErrorMsg*(errorCode: OSErrorCode): string

  ## Raises an `OSError exception <system.html#OSError>`_.
  proc raiseOSError*(errorCode: OSErrorCode, additionalInfo = "")

  ## Retrieves the last operating system error code.
  proc osLastError*(): OSErrorCode
