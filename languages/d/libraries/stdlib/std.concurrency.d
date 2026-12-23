import std.concurrency;

/// Starts `fn(args)` in a new logical thread.
Tid spawn(F, T...)(F fn, T args);

/// Starts `fn(args)` in a logical thread and will receive a `LinkTerminated` message when the operation terminates.
Tid spawnLinked(F, T...)(F fn, T args);

/// Places the values as a message at the back of tid's message queue.
void send(T...)(Tid tid, T vals);

/// Places the values as a message on the front of tid's message queue.
void prioritySend(T...)(Tid tid, T vals);

/// Receives a message from another thread.
void receive(T...)( T ops );

/// Receives a message from another thread and gives up if no match arrives within a specified duration.
bool receiveTimeout(T...)(Duration duration, T ops);

/// Sets a maximum mailbox size.
void setMaxMailboxSize(Tid tid, size_t messages, OnCrowding doThis);

/// Sets a maximum mailbox size.
void setMaxMailboxSize(Tid tid, size_t messages, bool function(Tid) onCrowdingDoThis);

/// Associates name with tid.
bool register(string name, Tid tid);

/// Removes the registered name associated with a tid.
bool unregister(string name);

/// Gets the `Tid` associated with name.
Tid locate(string name);

/// Waits for the thread associated with `tid` to complete.
void join(Tid tid);

/// If the caller is a `Fiber` and is not a `Generator`, this function will call `scheduler.yield()` or `Fiber.yield()`, as appropriate.
void yield();
