import "core:sync/chan"


// High-level and low-level channel types for thread-safe communication.
package sync_chan

  // Returns whether a message can be read without blocking the current thread. Specifically, it checks if the channel is buffered and not full, or if there is already a writer attempting to send a message.
  can_recv :: proc(c: ^Raw_Chan) -> bool

  // Returns whether a message can be sent without blocking the current thread. Specifically, it checks if the channel is buffered and not full, or if there is already a reader waiting for a message.
  can_send :: proc(c: ^Raw_Chan) -> bool

  // Returns the number of elements the channel could hold.
  cap :: proc(c: ^Raw_Chan) -> int

  // Closes the channel, preventing new messages from being added.
  close :: proc(c: ^Raw_Chan) -> bool

  // Creates a buffered version of the specified `Chan` type.
  create_buffered :: proc($C: typeid/Chan($T), #any_int cap: int, allocator: runtime.Allocator) -> (c: C, err: runtime.Allocator_Error)

  // Creates a buffered `Raw_Chan` for messages of the specified size and alignment.
  create_raw_buffered :: proc(#any_int msg_size, msg_alignment: int, #any_int cap: int, allocator: runtime.Allocator, loc := #caller_location) -> (c: ^Raw_Chan, err: runtime.Allocator_Error)

  // Creates an unbuffered `Raw_Chan` for messages of the specified size and alignment.
  create_raw_unbuffered :: proc(#any_int msg_size, msg_alignment: int, allocator: runtime.Allocator, loc := #caller_location) -> (c: ^Raw_Chan, err: runtime.Allocator_Error)

  // Creates an unbuffered version of the specified `Chan` type.
  create_unbuffered :: proc($C: typeid/Chan($T), allocator: runtime.Allocator) -> (c: C, err: runtime.Allocator_Error)

  // Destroys the Channel.
  destroy :: proc(c: ^Raw_Chan, loc := #caller_location) -> (err: runtime.Allocator_Error)

  // Checks if the given channel is buffered.
  is_buffered :: proc(c: ^Raw_Chan) -> bool

  // Returns if the channel is closed or not
  is_closed :: proc(c: ^Raw_Chan) -> bool

  // Checks if the given channel is unbuffered.
  is_unbuffered :: proc(c: ^Raw_Chan) -> bool

  // Returns the number of elements currently in the channel.
  len :: proc(c: ^Raw_Chan) -> int

  // Reads a message from the channel, blocking the current thread if: - the channel is unbuffered - the channel's buffer is empty until the channel is being written to or the channel is closed. `recv` will return `false` when attempting to receive a message on an already closed channel.
  recv :: proc(c: $C/Chan($T, $D)) -> (data: T, ok: bool) where C.D >= .Both

  // Reads a message from the channel, blocking the current thread if: - the channel is unbuffered - the channel's buffer is empty until the channel is being written to or the channel is closed. `recv_raw` will return `false` when attempting to receive a message on an already closed channel.
  recv_raw :: proc(c: ^Raw_Chan, msg_out: rawptr) -> (ok: bool)

  // Reads a message from the channel, blocking the current thread until one is available, the channel is closed and empty, or `duration` has passed.
  recv_raw_with_timeout :: proc(c: ^Raw_Chan, msg_out: rawptr, duration: time.Duration) -> Timeout_Status

  // Reads a message from the channel, blocking the current thread until one is available, the channel is closed and empty, or `duration` has passed.
  recv_with_timeout :: proc(c: $C/Chan($T, $D), duration: time.Duration) -> (data: T, status: Timeout_Status) where C.D >= .Both

  // Sends the specified message, blocking the current thread if: - the channel is unbuffered - the channel's buffer is full until the channel is being read from or the channel is closed. `send` will return `false` when attempting to send on an already closed channel.
  send :: proc(c: $C/Chan($T, $D), data: T) -> (ok: bool) where C.D <= .Both

  // Sends the specified message, blocking the current thread if: - the channel is unbuffered - the channel's buffer is full until the channel is being read from or the channel is closed. `send_raw` will return `false` when attempting to send on an already closed channel.
  send_raw :: proc(c: ^Raw_Chan, msg_in: rawptr) -> (ok: bool)

  // Sends the specified message, blocking the current thread until it is sent, the channel is closed, or `duration` has passed.
  send_raw_with_timeout :: proc(c: ^Raw_Chan, msg_in: rawptr, duration: time.Duration) -> Timeout_Status

  // Sends the specified message, blocking the current thread until it is sent, the channel is closed, or `duration` has passed.
  send_with_timeout :: proc(c: $C/Chan($T, $D), data: T, duration: time.Duration) -> Timeout_Status where C.D <= .Both

  // Tries reading a message from the channel in a non-blocking fashion.
  try_recv :: proc(c: $C/Chan($T, $D)) -> (data: T, ok: bool) where C.D >= .Both

  // Reads a message from the channel if one is available.
  try_recv_raw :: proc(c: ^Raw_Chan, msg_out: rawptr) -> bool

  // Attempts to either send or receive messages on the specified channels without blocking.
  try_select_raw :: proc(recvs: []^Raw_Chan, sends: []^Raw_Chan, send_msgs: []rawptr, recv_out: rawptr) -> (select_idx: int, status: Select_Status)

  // Tries sending the specified message without blocking. On an unbuffered channel, this only succeeds when a receiver is already waiting.
  try_send :: proc(c: $C/Chan($T, $D), data: T) -> (ok: bool) where C.D <= .Both

  // Tries sending the specified message without blocking. On an unbuffered channel, this only succeeds when a receiver is already waiting.
  try_send_raw :: proc(c: ^Raw_Chan, msg_in: rawptr) -> (ok: bool)
