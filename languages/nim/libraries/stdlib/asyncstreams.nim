import std/asyncstreams

## Unstable API.
module asyncstreams

  ## Create a new `FutureStream`. This future's callback is activated when two events occur:
  proc newFutureStream*(fromProc = "unspecified"): FutureStream[T]

  ## Completes a `FutureStream` signalling the end of data.
  proc complete*(future: FutureStream[T])

  ## Completes `future` with `error`.
  proc fail*(future: FutureStream[T], error: ref Exception)

  ## Check if a `FutureStream` is finished. `true` value means that no more data will be placed inside the stream *and* that there is no data waiting to be retrieved.
  proc finished*(future: FutureStream[T]): bool

  ## Determines whether `future` completed with an error.
  proc failed*(future: FutureStream[T]): bool

  ## Writes the specified value inside the specified future stream.
  proc write*(future: FutureStream[T], value: T): Future[void]

  ## Returns a future that will complete when the `FutureStream` has data placed into it. The future will be completed with the oldest value stored inside the stream. The return value will also determine whether data was retrieved, `false` means that the future stream was completed and no data was retrieved.
  proc read*(future: FutureStream[T]): owned(Future[(bool, T)])

  ## Returns the amount of data pieces inside the stream.
  proc len*(future: FutureStream[T]): int
