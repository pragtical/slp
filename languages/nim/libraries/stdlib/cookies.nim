import std/cookies

## This module implements helper procs for parsing Cookies.
module cookies

  ## Parses cookies into a string table.
  proc parseCookies*(s: string): StringTableRef
