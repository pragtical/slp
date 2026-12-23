import std/streamwrapper

## This module implements stream wrapper.
module streamwrapper

  ## Wrap pipe for reading with PipeOutStream so that you can use peek* procs and generate runtime error when setPosition/getPosition is called or write operation is performed.
  proc newPipeOutStream*(s: sink (ref T)): owned PipeOutStream[T]
