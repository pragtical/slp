import std/chains

## Template based implementation of singly and doubly linked lists. The involved types should have 'prev' or 'next' fields and the list header should have 'head' or 'tail' fields.
module chains
  ## Insert a chain element before the current head, preserving the order of existing entries.
  template prepend*(header, node)
  ## Link a new element after the current tail of the chain.
  template append*(header, node)
  ## Detach a node from its chain and reconnect its adjacent nodes.
  template unlink*(header, node)
