import std/cmdline

## This module contains system facilities for reading command line parameters. **See also:** * `parseopt module <parseopt.html>`_ for command-line parser beyond `parseCmdLine proc`_
module cmdline
  ## Splits a `command line`:idx: into several components.
  proc parseCmdLine*(c: string): seq[string]
