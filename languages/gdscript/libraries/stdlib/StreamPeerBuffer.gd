## A stream peer used to handle binary data streams.
class StreamPeerBuffer extends StreamPeer:

  ## Clears the `data_array` and resets the cursor.
  func clear() -> void: pass

  ## Returns a new `StreamPeerBuffer` with the same `data_array` content.
  func duplicate() -> StreamPeerBuffer: pass

  ## Returns the current cursor position.
  func get_position() -> int: pass

  ## Returns the size of `data_array`.
  func get_size() -> int: pass

  ## Resizes the `data_array`. This doesn't update the cursor.
  func resize(size: int) -> void: pass

  ## Moves the cursor to the specified position. `position` must be a valid index of `data_array`.
  func seek(position: int) -> void: pass

  ## The underlying data buffer. Setting this value resets the cursor.
  var data_array: PackedByteArray
