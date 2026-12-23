import std/envvars

## The `std/envvars` module implements environment variable handling.
module envvars

  ## Iterate over all `environments variables`:idx:.
  iterator envPairs*(): tuple[key, value: string]
