import std/enumerate

## This module implements `enumerate` syntactic sugar based on Nim's macro system.
module enumerate

  ## Enumerating iterator for collections.
  macro enumerate*(x: ForLoopStmt): untyped
