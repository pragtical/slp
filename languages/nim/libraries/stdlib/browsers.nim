import std/browsers

## This module implements a simple proc for opening URLs with the user's default browser.
module browsers

  ## Opens `url` with the user's default browser. This does not block. The URL must not be empty string, to open on a blank page see `openDefaultBrowser()`.
  proc openDefaultBrowser*(url: string)
  ## Opens `url` with the user's default browser. This does not block. The URL must not be empty string, to open on a blank page see `openDefaultBrowser()`.
  proc openDefaultBrowser*()
