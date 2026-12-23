import std/appdirs

## This module implements helpers for determining special directories used by apps.
module appdirs

  ## Returns the home directory of the current user.
  proc getHomeDir*(): Path

  ## Returns the data directory of the current user for applications.
  proc getDataDir*(): Path

  ## Returns the config directory of the current user for applications.
  proc getConfigDir*(): Path

  ## Returns the cache directory of the current user for applications.
  proc getCacheDir*(): Path

  ## Returns the cache directory for an application `app`.
  proc getCacheDir*(app: Path): Path

  ## Returns the temporary directory of the current user for applications to save temporary files in.
  proc getTempDir*(): Path
