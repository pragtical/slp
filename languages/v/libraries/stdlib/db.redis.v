// This module provides a Redis client implementation in V that supports the Redis Serialization Protocol (RESP) versions 2 (RESP2) and 3 (RESP3) with a type-safe interface for common Redis commands.
module redis

  // BitFieldKind selects the operation performed on a bitfield.
  pub enum BitFieldKind

  // BitOperation selects a bitwise operation for bitop.
  pub enum BitOperation

  // BitOverflow selects bitfield overflow behavior; default emits no OVERFLOW directive.
  pub enum BitOverflow

  // BitUnit selects the unit used by a bitmap range.
  pub enum BitUnit

  // DelexCondition selects the comparison that delex requires before deleting a key.
  pub enum DelexCondition

  // GeoAddMode controls whether geoadd inserts new members or updates existing members.
  pub enum GeoAddMode

  // GeoOrder selects distance ordering for geospatial searches.
  pub enum GeoOrder

  // GeoUnit selects the unit for geospatial distances and search dimensions.
  pub enum GeoUnit

  // GetExMode selects the expiration operation performed by getex.
  pub enum GetExMode

  // ListInsertPosition selects where linsert places an element relative to its pivot.
  pub enum ListInsertPosition

  // ListSide selects the end of a list for pop and move operations.
  pub enum ListSide

  // ZAggregate selects how sorted set union and intersection combine scores.
  pub enum ZAggregate

  // cmd_async starts a command and returns a channel carrying exactly one result.
  pub fn (s AsyncClient) cmd_async(args ...string) chan AsyncResult

  // code returns the Redis client error category.
  pub fn (s AuthError) code() int

  // msg returns the error message.
  pub fn (s AuthError) msg() string

  // close closes every cached cluster connection.
  pub fn (s Cluster) close() !

  // cmd routes a command using key, which must identify the command's Redis hash slot.
  // All keys in a multi-key command must share that slot. Server-side redirects are bounded to 16 hops.
  pub fn (s Cluster) cmd(key string, args ...string) !RedisValue

  // get reads a value from its owning cluster node.
  pub fn (s Cluster) get(key string) !T

  // refresh_slots atomically replaces the slot map using CLUSTER SLOTS.
  pub fn (s Cluster) refresh_slots() !

  // set stores a value on its owning cluster node.
  pub fn (s Cluster) set(key string, value T) !string

  // code returns the Redis client error category.
  pub fn (s CommandError) code() int

  // msg returns the error message.
  pub fn (s CommandError) msg() string

  // code returns the Redis client error category.
  pub fn (s ConnectionError) code() int

  // msg returns the error message.
  pub fn (s ConnectionError) msg() string

  // acl_cat lists ACL categories or commands in a specified category.
  pub fn (s DB) acl_cat(category ...string) ![]string

  // acl_deluser deletes ACL users and returns the number removed.
  pub fn (s DB) acl_deluser(users ...string) !i64

  // acl_dryrun checks whether a user may execute a command without executing it.
  pub fn (s DB) acl_dryrun(user string, command ...string) !string

  // acl_genpass generates a secure password, optionally selecting its number of random bits.
  pub fn (s DB) acl_genpass(bits ...int) !string

  // acl_getuser retrieves ACL metadata, or RedisNull for a missing user.
  pub fn (s DB) acl_getuser(user string) !RedisValue

  // acl_list returns ACL rules for all users.
  pub fn (s DB) acl_list() ![]string

  // acl_load reloads ACL users from the server's ACL file.
  pub fn (s DB) acl_load() !string

  // acl_log reads ACL security events or resets the log when passed RESET.
  pub fn (s DB) acl_log(options ...string) !RedisValue

  // acl_save saves configured ACL users to the server's ACL file.
  pub fn (s DB) acl_save() !string

  // acl_setuser creates or modifies an ACL user using Redis ACL rule strings.
  pub fn (s DB) acl_setuser(user string, rules ...string) !string

  // acl_users returns the names of all configured ACL users.
  pub fn (s DB) acl_users() ![]string

  // acl_whoami returns the authenticated user's name.
  pub fn (s DB) acl_whoami() !string

  // append appends a value to a string key and returns the resulting byte length.
  pub fn (s DB) append(key string, value T) !i64

  // auth sends an AUTH command to the server with the given password.
  pub fn (s DB) auth(password string) !

  // auth_user authenticates a Redis ACL user, or the default user when username is empty.
  pub fn (s DB) auth_user(username string, password string) !

  // bgrewriteaof starts a background rewrite of the append-only file.
  pub fn (s DB) bgrewriteaof() !string

  // bgsave starts a background snapshot, optionally scheduling it after an AOF rewrite.
  pub fn (s DB) bgsave(schedule bool) !string

  // bitcount counts set bits in a string or an inclusive byte or bit range.
  pub fn (s DB) bitcount(key string, options BitRange) !i64

  // bitfield performs integer operations on bitfields; failed overflow operations return none.
  pub fn (s DB) bitfield(key string, operations ...BitFieldOperation) ![]?i64

  // bitfield_ro reads bitfields without modifying the key.
  pub fn (s DB) bitfield_ro(key string, operations ...BitFieldOperation) ![]?i64

  // bitop stores a bitwise operation over source strings and returns the destination length.
  pub fn (s DB) bitop(operation BitOperation, destination string, keys ...string) !i64

  // bitpos finds the first matching bit; -1 means no matching bit was found.
  pub fn (s DB) bitpos(key string, value bool, options BitRange) !i64

  // blmove blocks up to timeout seconds while moving an element between two lists.
  pub fn (s DB) blmove(source string, destination string, from ListSide, to ListSide, timeout f64) !string

  // blmpop blocks up to timeout seconds while removing elements from the first nonempty list.
  pub fn (s DB) blmpop(timeout f64, keys []string, side ListSide, count int) !ListPop

  // blpop waits up to timeout seconds for an element from the start of the first nonempty list.
  // A zero timeout waits indefinitely; an elapsed timeout returns NilError.
  pub fn (s DB) blpop(keys []string, timeout f64) !ListPop

  // brpop waits up to timeout seconds for an element from the end of the first nonempty list.
  pub fn (s DB) brpop(keys []string, timeout f64) !ListPop

  // bzpopmax blocks up to timeout seconds for the highest scoring member of the first nonempty set.
  pub fn (s DB) bzpopmax(timeout f64, keys ...string) !ZPop

  // bzpopmin blocks up to timeout seconds for the lowest scoring member of the first nonempty set.
  pub fn (s DB) bzpopmin(timeout f64, keys ...string) !ZPop

  // client_getname retrieves the connection name, or an empty string when unnamed.
  pub fn (s DB) client_getname() !string

  // client_id retrieves the current connection's unique client identifier.
  pub fn (s DB) client_id() !i64

  // client_kill disconnects clients selected by Redis's address or filter arguments.
  // The legacy address form returns a status string; filter arguments return an integer count.
  pub fn (s DB) client_kill(filters ...string) !RedisValue

  // client_list returns connected clients, with optional Redis TYPE or ID filters.
  pub fn (s DB) client_list(filters ...string) !string

  // client_no_touch controls whether reads update key access metadata for this connection.
  pub fn (s DB) client_no_touch(enabled bool) !string

  // client_pause pauses server command processing for the given milliseconds and ALL or WRITE mode.
  pub fn (s DB) client_pause(milliseconds i64, mode string) !string

  // client_reply configures replies on a dedicated connection using ON, OFF, or SKIP.
  // OFF and SKIP return without reading. Send suppressed commands directly through the transport.
  // Restore ON before using command methods again, or close the dedicated connection afterward.
  pub fn (s DB) client_reply(mode string) !string

  // client_setname assigns a name to the current connection.
  pub fn (s DB) client_setname(name string) !string

  // client_unpause resumes command processing paused by client_pause.
  pub fn (s DB) client_unpause() !string

  // close terminates the connection to Redis server
  pub fn (s DB) close() !

  // cluster_countkeysinslot counts keys assigned to a slot on this cluster node.
  pub fn (s DB) cluster_countkeysinslot(slot int) !i64

  // cluster_getkeysinslot retrieves up to count keys assigned to a slot on this node.
  pub fn (s DB) cluster_getkeysinslot(slot int, count int) ![]string

  // cluster_help returns descriptions of Redis Cluster subcommands.
  pub fn (s DB) cluster_help() ![]string

  // cluster_info returns cluster state and statistics.
  pub fn (s DB) cluster_info() !string

  // cluster_keyslot returns the hash slot assigned to a key by Redis Cluster.
  pub fn (s DB) cluster_keyslot(key string) !i64

  // cluster_myid returns the current node's cluster identifier.
  pub fn (s DB) cluster_myid() !string

  // cluster_nodes returns the cluster's node configuration.
  pub fn (s DB) cluster_nodes() !string

  // cluster_slots returns cluster slot ownership metadata.
  pub fn (s DB) cluster_slots() !RedisValue

  // cmd sends a custom command to Redis server.
  // For example: db.cmd('SET', 'key', 'value')!
  pub fn (s DB) cmd(cmd ...string) !RedisValue

  // command returns metadata for all Redis commands.
  pub fn (s DB) command() !RedisValue

  // command_count returns the number of commands supported by Redis.
  pub fn (s DB) command_count() !i64

  // command_getkeys extracts key arguments from a command without executing it.
  pub fn (s DB) command_getkeys(command ...string) ![]string

  // command_info returns metadata for the named Redis commands.
  pub fn (s DB) command_info(commands ...string) !RedisValue

  // config_get returns matching configuration names and values under either RESP version.
  pub fn (s DB) config_get(patterns ...string) !map[string]string

  // config_resetstat resets server statistics.
  pub fn (s DB) config_resetstat() !string

  // config_rewrite rewrites the server's configuration file with current parameters.
  pub fn (s DB) config_rewrite() !string

  // config_set updates server configuration parameters.
  pub fn (s DB) config_set(parameters map[string]string) !string

  // copy copies a key, optionally into another database, and reports whether it was copied.
  // Existing destinations are kept unless `replace` is set. Requires Redis 6.2 or later.
  pub fn (s DB) copy(source string, destination string, options CopyOptions) !bool

  // dbsize returns the number of keys in the selected database.
  pub fn (s DB) dbsize() !i64

  // decr decrements the integer value of a `key` by 1
  pub fn (s DB) decr(key string) !i64

  // decrby decrements an integer key by the given amount.
  pub fn (s DB) decrby(key string, decrement i64) !i64

  // del deletes a `key`
  pub fn (s DB) del(key string) !i64

  // delex deletes a key and reports whether it was deleted. A condition compares the current
  // string value, or its `digest`, and leaves the key unchanged on mismatch. Requires Redis 8.4.
  pub fn (s DB) delex(key string, options DelexOptions) !bool

  // digest returns the hexadecimal hash digest of a string value for conditional delex.
  // Missing keys return NilError. Requires Redis 8.4 or later.
  pub fn (s DB) digest(key string) !string

  // discard cancels a transaction, including a transaction buffered by transaction_start.
  pub fn (s DB) discard() !string

  // dump serializes a key's value in Redis's opaque format for restore.
  // Missing keys return NilError.
  pub fn (s DB) dump(key string) ![]u8

  // eval executes a Lua script with explicit keys and arguments and preserves its response shape.
  pub fn (s DB) eval(script string, keys []string, arguments ...string) !RedisValue

  // eval_ro executes a read-only Lua script with explicit keys and arguments.
  pub fn (s DB) eval_ro(script string, keys []string, arguments ...string) !RedisValue

  // evalsha executes a previously loaded Lua script by SHA1 digest.
  pub fn (s DB) evalsha(sha string, keys []string, arguments ...string) !RedisValue

  // evalsha_ro executes a previously loaded read-only script by SHA1 digest.
  pub fn (s DB) evalsha_ro(sha string, keys []string, arguments ...string) !RedisValue

  // exec executes queued transaction commands. Aborted WATCH transactions return NilError.
  // Individual command errors remain RedisBlobError values in the returned result array.
  pub fn (s DB) exec() ![]RedisValue

  // exists counts the specified keys that exist, counting repeated keys separately.
  pub fn (s DB) exists(keys ...string) !i64

  // expire sets a `key`'s time to live in `seconds`
  pub fn (s DB) expire(key string, seconds int) !bool

  // expireat sets a key's expiration to a Unix timestamp in seconds.
  pub fn (s DB) expireat(key string, timestamp i64) !bool

  // fcall invokes a registered Redis function with explicit keys and arguments.
  pub fn (s DB) fcall(function string, keys []string, arguments ...string) !RedisValue

  // fcall_ro invokes a registered read-only Redis function.
  pub fn (s DB) fcall_ro(function string, keys []string, arguments ...string) !RedisValue

  // flushall removes all keys from all databases, optionally in the background.
  pub fn (s DB) flushall(asynchronous bool) !string

  // flushdb removes all keys from the selected database, optionally in the background.
  pub fn (s DB) flushdb(asynchronous bool) !string

  // function_delete removes a Redis function library.
  pub fn (s DB) function_delete(library string) !string

  // function_dump serializes all registered function libraries for function_restore.
  pub fn (s DB) function_dump() ![]u8

  // function_flush removes all function libraries; asynchronous selects Redis's ASYNC mode.
  pub fn (s DB) function_flush(asynchronous bool) !string

  // function_kill interrupts a running function that has not modified the dataset.
  pub fn (s DB) function_kill() !string

  // function_list returns function library metadata, with Redis's optional filter and code arguments.
  pub fn (s DB) function_list(options ...string) !RedisValue

  // function_load loads a Redis function library; replace allows replacing an existing library.
  pub fn (s DB) function_load(code string, replace bool) !string

  // function_restore restores serialized function libraries using APPEND, FLUSH, or REPLACE.
  pub fn (s DB) function_restore(data []u8, policy string) !string

  // function_stats returns metadata about the function runtime and executing function.
  pub fn (s DB) function_stats() !RedisValue

  // geoadd adds or updates positions and returns the number of new or changed members.
  pub fn (s DB) geoadd(key string, members []GeoMember, options GeoAddOptions) !i64

  // geodist returns the distance between members; a missing member returns an error.
  pub fn (s DB) geodist(key string, first string, second string, unit GeoUnit) !f64

  // geohash returns geohashes in member order, preserving missing members as none.
  pub fn (s DB) geohash(key string, members ...string) ![]?string

  // geopos returns positions in member order, preserving missing members as none.
  pub fn (s DB) geopos(key string, members ...string) ![]?GeoPosition

  // georadius searches a circle centered on coordinates using the legacy Redis command.
  // Prefer geosearch for new code. Options must describe a circle centered on coordinates.
  pub fn (s DB) georadius(key string, options GeoSearchOptions) ![]GeoSearchResult

  // georadiusbymember searches a circle centered on a member using the legacy Redis command.
  // Prefer geosearch for new code. Options must describe a circle centered on a member.
  pub fn (s DB) georadiusbymember(key string, options GeoSearchOptions) ![]GeoSearchResult

  // geosearch searches a geospatial index in a circle or box.
  pub fn (s DB) geosearch(key string, options GeoSearchOptions) ![]GeoSearchResult

  // geosearchstore stores search results as a sorted set, optionally using distance as score.
  pub fn (s DB) geosearchstore(destination string, source string, options GeoSearchOptions, store_dist bool) !i64

  // get retrieves the value of a key. Supported return types: string, integer, []u8.
  pub fn (s DB) get(key string) !T

  // get_json decodes a JSON value stored with set_json. Missing keys return NilError,
  // and values that are not valid JSON for T return the json2 decoding error.
  pub fn (s DB) get_json(key string) !T

  // getbit retrieves a bit; bits beyond the value's length are false.
  pub fn (s DB) getbit(key string, offset i64) !bool

  // getdel retrieves and deletes a string key, returning an error if the key is missing.
  pub fn (s DB) getdel(key string) !T

  // getex retrieves a string key and optionally changes or removes its expiration.
  // Missing keys return an error. Timed modes require a positive value.
  pub fn (s DB) getex(key string, options GetExOptions) !T

  // getrange retrieves a string key's byte range using inclusive start and end offsets.
  pub fn (s DB) getrange(key string, start i64, end i64) !T

  // getset stores a value and returns the previous one. GETSET is deprecated since Redis 6.2.
  // The value is stored even when the key was missing, in which case NilError is returned.
  pub fn (s DB) getset(key string, value T) !T

  // hdel removes hash fields and returns the number removed.
  pub fn (s DB) hdel(key string, fields ...string) !i64

  // hello negotiates a RESP version with optional AUTH or SETNAME arguments.
  // Successful AUTH credentials are restored when reconnecting.
  pub fn (s DB) hello(version int, options ...string) !RedisValue

  // hexists reports whether a hash field exists.
  pub fn (s DB) hexists(key string, field string) !bool

  // hget retrieves a hash field. Supported return types: string, integer, []u8.
  pub fn (s DB) hget(key string, m_key string) !T

  // hgetall retrieves all fields and values of a hash. Supported value types: string, int, []u8
  pub fn (s DB) hgetall(key string) !map[string]T

  // hincrby increments an integer hash field by the given amount.
  pub fn (s DB) hincrby(key string, field string, increment i64) !i64

  // hincrbyfloat increments a numeric hash field by the given floating point amount.
  pub fn (s DB) hincrbyfloat(key string, field string, increment f64) !f64

  // hkeys returns all field names in a hash.
  pub fn (s DB) hkeys(key string) ![]string

  // hlen returns the number of fields in a hash.
  pub fn (s DB) hlen(key string) !i64

  // hmget retrieves hash field values in field order, preserving missing fields as none.
  // Supported return types are string, integer types, and []u8.
  pub fn (s DB) hmget(key string, fields ...string) ![]?T

  // hrandfield returns a random field name, or NilError if the hash is missing.
  pub fn (s DB) hrandfield(key string) !string

  // hrandfield_count returns random field names; negative counts permit repeated fields.
  pub fn (s DB) hrandfield_count(key string, count int) ![]string

  // hrandfield_withvalues returns random fields with their values; negative counts permit repeats.
  pub fn (s DB) hrandfield_withvalues(key string, count int) ![]HashField

  // hscan returns the next cursor and alternating field/value strings for a hash.
  // Continue until the cursor is '0'.
  pub fn (s DB) hscan(key string, cursor string, options ScanOptions) !(string, []string)

  // hset sets multiple fields in a hash. Supported value types: string, integer, []u8.
  pub fn (s DB) hset(key string, m map[string]T) !int

  // hsetnx stores a hash field only when it does not exist.
  pub fn (s DB) hsetnx(key string, field string, value T) !bool

  // hstrlen returns the byte length of a hash field's value, or zero for a missing field.
  pub fn (s DB) hstrlen(key string, field string) !i64

  // hvals returns all values in a hash as strings.
  pub fn (s DB) hvals(key string) ![]string

  // incr increments the integer value of a `key` by 1
  pub fn (s DB) incr(key string) !i64

  // incrby increments an integer key by the given amount.
  pub fn (s DB) incrby(key string, increment i64) !i64

  // incrbyfloat increments a numeric key by the given floating point amount.
  pub fn (s DB) incrbyfloat(key string, increment f64) !f64

  // increx atomically increments an integer key, creating it from zero, and returns the new value
  // and the applied increment. Out-of-bounds updates are skipped and apply zero unless `saturate`
  // caps them at the bound. Expiration options are applied atomically. Requires Redis 8.8 or later.
  pub fn (s DB) increx(key string, increment i64, options IncrExOptions) !(i64, i64)

  // increx_float is increx with a floating point increment and bounds. Integer values are promoted.
  pub fn (s DB) increx_float(key string, increment f64, options IncrExFloatOptions) !(f64, f64)

  // info returns server information for the requested sections, or the default sections.
  pub fn (s DB) info(sections ...string) !string

  // key_type returns the Redis type of a key, or 'none' if the key does not exist.
  pub fn (s DB) key_type(key string) !string

  // keys returns all keys matching a pattern. Use scan for incremental iteration over large databases.
  pub fn (s DB) keys(pattern string) ![]string

  // lastsave retrieves the Unix time of the last successful database snapshot.
  pub fn (s DB) lastsave() !i64

  // lcs returns the longest common subsequence of two string keys; missing keys are empty.
  // Requires Redis 7.0 or later.
  pub fn (s DB) lcs(key1 string, key2 string) !string

  // lcs_idx returns the matching blocks of the longest common subsequence and its total length.
  // Blocks shorter than `min_match_len` are omitted from matches but still count toward length.
  pub fn (s DB) lcs_idx(key1 string, key2 string, options LcsOptions) !LcsResult

  // lcs_len returns the length of the longest common subsequence of two string keys.
  pub fn (s DB) lcs_len(key1 string, key2 string) !i64

  // lindex returns the element at an offset, or NilError if the offset or list is missing.
  pub fn (s DB) lindex(key string, index i64) !string

  // linsert inserts a value relative to a pivot, returning -1 if the pivot is missing.
  pub fn (s DB) linsert(key string, position ListInsertPosition, pivot string, value string) !i64

  // llen returns the number of elements in a list.
  pub fn (s DB) llen(key string) !i64

  // lmove atomically moves an element between the selected ends of two lists.
  pub fn (s DB) lmove(source string, destination string, from ListSide, to ListSide) !string

  // lmpop removes up to count elements from the first nonempty list, or returns NilError.
  pub fn (s DB) lmpop(keys []string, side ListSide, count int) !ListPop

  // lpop removes the first list element, returning NilError for an empty or missing list.
  pub fn (s DB) lpop(key string) !string

  // lpop_count removes up to count elements from the start, returning an empty array if missing.
  pub fn (s DB) lpop_count(key string, count int) ![]string

  // lpos returns the first matching index, or NilError if the value is absent.
  pub fn (s DB) lpos(key string, value string) !i64

  // lpush prepends values and returns the resulting list length.
  pub fn (s DB) lpush(key string, values ...string) !i64

  // lpushx prepends values only when the list already exists.
  pub fn (s DB) lpushx(key string, values ...string) !i64

  // lrange returns elements at inclusive offsets, supporting negative offsets from the end.
  pub fn (s DB) lrange(key string, start i64, stop i64) ![]string

  // lrem removes matching values. Count zero removes all; negative counts start at the end.
  pub fn (s DB) lrem(key string, count i64, value string) !i64

  // lset replaces the element at an offset.
  pub fn (s DB) lset(key string, index i64, value string) !string

  // ltrim retains only the elements at inclusive offsets.
  pub fn (s DB) ltrim(key string, start i64, stop i64) !string

  // memory_malloc_stats returns allocator statistics when supported by the server's allocator.
  pub fn (s DB) memory_malloc_stats() !string

  // memory_purge asks the allocator to release unused memory to the operating system.
  pub fn (s DB) memory_purge() !string

  // memory_stats retrieves memory usage statistics, preserving RESP2 arrays or RESP3 maps.
  pub fn (s DB) memory_stats() !RedisValue

  // memory_usage returns a key's memory usage in bytes; a missing key returns an error.
  pub fn (s DB) memory_usage(key string, samples ...int) !i64

  // mget retrieves values in key order, preserving missing keys as none.
  // Supported return types are string, integer types, and []u8.
  pub fn (s DB) mget(keys ...string) ![]?T

  // monitor starts a command monitoring session on a dedicated connection.
  pub fn (s DB) monitor() !string

  // monitor_next reads the next event from a connection in monitoring mode.
  pub fn (s DB) monitor_next() !string

  // move moves a key to another database and reports whether it was moved.
  pub fn (s DB) move(key string, database int) !bool

  // mset atomically stores multiple keys. Supported value types are string, integer types, and []u8.
  pub fn (s DB) mset(values map[string]T) !string

  // msetnx atomically stores multiple keys only when none of them exists.
  pub fn (s DB) msetnx(values map[string]T) !bool

  // multi starts a transaction. Typed commands return placeholders until exec supplies their results.
  pub fn (s DB) multi() !string

  // persist removes a key's expiration and reports whether an expiration was removed.
  pub fn (s DB) persist(key string) !bool

  // pexpire sets a key's expiration in milliseconds and reports whether it was set.
  pub fn (s DB) pexpire(key string, milliseconds i64) !bool

  // pexpireat sets a key's expiration to a Unix timestamp in milliseconds.
  pub fn (s DB) pexpireat(key string, timestamp i64) !bool

  // pfadd adds elements to a HyperLogLog and reports whether its registers changed.
  pub fn (s DB) pfadd(key string, elements ...string) !bool

  // pfcount estimates the cardinality of the union of HyperLogLogs.
  pub fn (s DB) pfcount(keys ...string) !i64

  // pfmerge stores the union of source HyperLogLogs in destination.
  pub fn (s DB) pfmerge(destination string, keys ...string) !string

  // ping sends a PING command to verify server responsiveness
  pub fn (s DB) ping() !string

  // pipeline_execute sends queued commands and retrieves all replies, including command error values.
  pub fn (s DB) pipeline_execute() ![]RedisValue

  // pipeline_start starts a buffered command pipeline.
  pub fn (s DB) pipeline_start()

  // psetex stores a value with an expiration time in milliseconds.
  pub fn (s DB) psetex(key string, milliseconds i64, value T) !string

  // pttl returns the remaining lifetime in milliseconds, or -1 without expiration and -2 if missing.
  pub fn (s DB) pttl(key string) !i64

  // publish sends a message to subscribers and returns the number of receiving subscriptions.
  pub fn (s DB) publish(channel string, message T) !i64

  // quit closes the server connection after replying OK.
  pub fn (s DB) quit() !string

  // reconnect replaces the transport and restores authentication and the selected database.
  // Pending pipelines and transactions cannot be replayed and must be discarded explicitly.
  pub fn (s DB) reconnect() !

  // rename renames a key, replacing any existing destination key.
  pub fn (s DB) rename(key string, new_key string) !string

  // renamenx renames a key only when the destination does not exist.
  pub fn (s DB) renamenx(key string, new_key string) !bool

  // replicaof configures replication, using host NO and port ONE to stop replication.
  pub fn (s DB) replicaof(host string, port string) !string

  // reset discards transactions, removes WATCH state, and clears queued commands before pool reuse.
  pub fn (s DB) reset() !

  // restore creates a key from dump output. A zero ttl creates the key without expiration;
  // otherwise ttl is in milliseconds, or a Unix timestamp in milliseconds with `absttl`.
  pub fn (s DB) restore(key string, ttl i64, serialized []u8, options RestoreOptions) !string

  // role returns the server's replication role and related metadata.
  pub fn (s DB) role() !RedisValue

  // rpop removes the last list element, returning NilError for an empty or missing list.
  pub fn (s DB) rpop(key string) !string

  // rpop_count removes up to count elements from the end, returning an empty array if missing.
  pub fn (s DB) rpop_count(key string, count int) ![]string

  // rpoplpush moves the last source element to the start of destination. Prefer lmove.
  pub fn (s DB) rpoplpush(source string, destination string) !string

  // rpush appends values and returns the resulting list length.
  pub fn (s DB) rpush(key string, values ...string) !i64

  // rpushx appends values only when the list already exists.
  pub fn (s DB) rpushx(key string, values ...string) !i64

  // sadd adds members to a set and returns the number of newly added members.
  pub fn (s DB) sadd(key string, members ...string) !i64

  // save synchronously saves a snapshot of the database.
  pub fn (s DB) save() !string

  // scan returns the next cursor and matching keys. Continue until the cursor is '0'.
  pub fn (s DB) scan(cursor string, options ScanOptions) !(string, []string)

  // scard returns the number of members in a set.
  pub fn (s DB) scard(key string) !i64

  // script_debug selects Redis's YES, SYNC, or NO Lua debugger mode.
  pub fn (s DB) script_debug(mode string) !string

  // script_exists checks script cache membership in digest order.
  pub fn (s DB) script_exists(hashes ...string) ![]bool

  // script_flush removes all cached scripts; asynchronous selects Redis's ASYNC mode.
  pub fn (s DB) script_flush(asynchronous bool) !string

  // script_kill interrupts a running script that has not modified the dataset.
  pub fn (s DB) script_kill() !string

  // script_load loads a Lua script into Redis's script cache and returns its SHA1 digest.
  pub fn (s DB) script_load(script string) !string

  // sdiff returns members of the first set that occur in none of the remaining sets.
  pub fn (s DB) sdiff(keys ...string) ![]string

  // sdiffstore replaces destination with the set difference and returns its cardinality.
  pub fn (s DB) sdiffstore(destination string, keys ...string) !i64

  // select_db selects a logical database and remembers it for reconnects.
  pub fn (s DB) select_db(database int) !string

  // server_time retrieves Redis's current Unix time with microsecond precision.
  pub fn (s DB) server_time() !ServerTime

  // set stores a key-value pair in Redis. Supported value types: integer, string, []u8.
  pub fn (s DB) set(key string, value T) !string

  // set_json stores a value encoded as JSON. Read it back with get_json using the same type.
  pub fn (s DB) set_json(key string, value T) !string

  // setbit sets a bit and returns its previous value.
  pub fn (s DB) setbit(key string, offset i64, value bool) !bool

  // setex stores a value with an expiration time in seconds.
  pub fn (s DB) setex(key string, seconds i64, value T) !string

  // setnx stores a key only when it does not exist.
  pub fn (s DB) setnx(key string, value T) !bool

  // setrange overwrites a string key starting at the byte offset and returns its resulting length.
  pub fn (s DB) setrange(key string, offset i64, value T) !i64

  // shutdown stops Redis using optional SAVE, NOSAVE, NOW, FORCE, or ABORT arguments.
  // A clean close before any response prefix confirms shutdown; incomplete replies are errors.
  pub fn (s DB) shutdown(options ...string) !

  // sinter returns the intersection of sets.
  pub fn (s DB) sinter(keys ...string) ![]string

  // sintercard counts the intersection, optionally stopping at a positive limit.
  pub fn (s DB) sintercard(keys []string, limit int) !i64

  // sinterstore replaces destination with the intersection and returns its cardinality.
  pub fn (s DB) sinterstore(destination string, keys ...string) !i64

  // sismember reports whether a member belongs to a set.
  pub fn (s DB) sismember(key string, member string) !bool

  // slaveof configures replication using the legacy command; prefer replicaof.
  pub fn (s DB) slaveof(host string, port string) !string

  // slowlog_get retrieves slow command records, optionally limiting their count.
  pub fn (s DB) slowlog_get(count ...int) !RedisValue

  // slowlog_len returns the number of slow command records.
  pub fn (s DB) slowlog_len() !i64

  // slowlog_reset deletes all slow command records.
  pub fn (s DB) slowlog_reset() !string

  // smembers returns the unordered members of a set under either RESP version.
  pub fn (s DB) smembers(key string) ![]string

  // smismember reports membership for each member in input order.
  pub fn (s DB) smismember(key string, members ...string) ![]bool

  // smove moves a member between sets and reports whether it was present in the source.
  pub fn (s DB) smove(source string, destination string, member string) !bool

  // sort returns the sorted elements of a list, set, or sorted set. Entries are none when a
  // `get` pattern references a missing key or hash field. Use `alpha` for non-numeric elements.
  // Supported return types are string, integer types, and []u8.
  pub fn (s DB) sort(key string, options SortOptions) ![]?T

  // sort_ro is the read-only variant of sort, usable on replicas. Requires Redis 7.0 or later.
  pub fn (s DB) sort_ro(key string, options SortOptions) ![]?T

  // sort_store sorts a key into destination as a list and returns the number of stored elements.
  pub fn (s DB) sort_store(key string, destination string, options SortOptions) !i64

  // spop removes a random member, or returns NilError for an empty or missing set.
  pub fn (s DB) spop(key string) !string

  // spop_count removes up to count random members, returning an empty array if missing.
  pub fn (s DB) spop_count(key string, count int) ![]string

  // srandmember returns a random member without removing it, or NilError if missing.
  pub fn (s DB) srandmember(key string) !string

  // srandmember_count returns count random members; negative counts permit repeated members.
  pub fn (s DB) srandmember_count(key string, count int) ![]string

  // srem removes members from a set and returns the number removed.
  pub fn (s DB) srem(key string, members ...string) !i64

  // sscan returns the next cursor and a batch of set members; continue until cursor is '0'.
  pub fn (s DB) sscan(key string, cursor string, options ScanOptions) !(string, []string)

  // statistics returns the connection's command and reconnect counters.
  pub fn (s DB) statistics() Metrics

  // strlen returns the byte length of a string key, or zero if the key is missing.
  pub fn (s DB) strlen(key string) !i64

  // substr retrieves a byte range like getrange. SUBSTR is deprecated since Redis 2.0.
  pub fn (s DB) substr(key string, start i64, end i64) !T

  // sunion returns the union of sets.
  pub fn (s DB) sunion(keys ...string) ![]string

  // sunionstore replaces destination with the union and returns its cardinality.
  pub fn (s DB) sunionstore(destination string, keys ...string) !i64

  // swapdb exchanges the contents of two logical databases.
  pub fn (s DB) swapdb(first int, second int) !string

  // touch updates the last access time of keys and returns the number of existing keys.
  pub fn (s DB) touch(keys ...string) !i64

  // transaction_execute sends a buffered transaction and returns its EXEC results.
  // It consumes all intermediate replies, preserving synchronization after command errors.
  pub fn (s DB) transaction_execute() ![]RedisValue

  // transaction_start buffers MULTI and subsequent commands for execution in one write.
  // Call watch before this method when optimistic locking is needed.
  pub fn (s DB) transaction_start() !

  // ttl returns the remaining lifetime in seconds, or -1 without expiration and -2 for a missing key.
  pub fn (s DB) ttl(key string) !i64

  // unlink removes keys, reclaiming their memory asynchronously.
  pub fn (s DB) unlink(keys ...string) !i64

  // unwatch removes all watched keys from this connection.
  pub fn (s DB) unwatch() !string

  // validate checks whether the Redis connection is still responsive.
  pub fn (s DB) validate() !bool

  // watch makes exec abort if any watched key changes before the transaction executes.
  pub fn (s DB) watch(keys ...string) !string

  // xack removes delivered IDs from a group's pending list and returns the number acknowledged.
  pub fn (s DB) xack(key string, group string, ids ...string) !i64

  // xadd appends fields under the given ID ('*' selects a server-generated ID).
  // NOMKSTREAM returns NilError when the stream does not exist.
  pub fn (s DB) xadd(key string, id string, fields map[string]T, options XAddOptions) !string

  // xautoclaim scans and transfers pending entries, returning the next cursor and claimed records.
  pub fn (s DB) xautoclaim(key string, group string, consumer string, min_idle_time i64, start string, options XAutoClaimOptions) !StreamAutoClaim

  // xclaim transfers ownership of pending entries idle for at least min_idle_time milliseconds.
  pub fn (s DB) xclaim(key string, group string, consumer string, min_idle_time i64, ids []string, options XClaimOptions) ![]StreamEntry

  // xclaim_ids transfers ownership like xclaim, returning only IDs without increasing delivery counts.
  pub fn (s DB) xclaim_ids(key string, group string, consumer string, min_idle_time i64, ids []string, options XClaimOptions) ![]string

  // xdel deletes entries by ID and returns the number removed.
  pub fn (s DB) xdel(key string, ids ...string) !i64

  // xgroup_create creates a consumer group starting at the given ID ('0' includes existing entries).
  pub fn (s DB) xgroup_create(key string, group string, id string, options XGroupOptions) !string

  // xgroup_createconsumer creates a group consumer and reports whether it was newly created.
  pub fn (s DB) xgroup_createconsumer(key string, group string, consumer string) !bool

  // xgroup_delconsumer removes a consumer and returns its number of pending entries.
  pub fn (s DB) xgroup_delconsumer(key string, group string, consumer string) !i64

  // xgroup_destroy removes a group and reports whether it existed.
  pub fn (s DB) xgroup_destroy(key string, group string) !bool

  // xgroup_setid resets a group's last delivered ID.
  pub fn (s DB) xgroup_setid(key string, group string, id string, options XGroupOptions) !string

  // xinfo_consumers returns metadata for each consumer in a stream group.
  pub fn (s DB) xinfo_consumers(key string, group string) ![]map[string]RedisValue

  // xinfo_groups returns metadata for each stream consumer group.
  pub fn (s DB) xinfo_groups(key string) ![]map[string]RedisValue

  // xinfo_stream returns stream metadata as a map, including Redis-version-specific fields.
  pub fn (s DB) xinfo_stream(key string, options XInfoStreamOptions) !map[string]RedisValue

  // xlen returns the number of entries in a stream.
  pub fn (s DB) xlen(key string) !i64

  // xpending summarizes entries delivered to a consumer group but not yet acknowledged.
  pub fn (s DB) xpending(key string, group string) !StreamPending

  // xpending_range returns pending-entry details in ID order, with optional idle and consumer filters.
  pub fn (s DB) xpending_range(key string, group string, start string, end string, count int, options XPendingOptions) ![]StreamPendingEntry

  // xrange returns entries in ID order between inclusive start and end ('-' and '+' are unbounded).
  pub fn (s DB) xrange(key string, start string, end string, options XRangeOptions) ![]StreamEntry

  // xread retrieves entries after each supplied stream ID, optionally blocking for new entries.
  // A timeout or no matching entries returns an empty array.
  pub fn (s DB) xread(streams []StreamOffset, options XReadOptions) ![]StreamRead

  // xreadgroup retrieves entries for a group consumer. Use '>' for entries never delivered before.
  pub fn (s DB) xreadgroup(group string, consumer string, streams []StreamOffset, options XReadOptions) ![]StreamRead

  // xrevrange returns entries in reverse ID order between inclusive end and start.
  pub fn (s DB) xrevrange(key string, end string, start string, options XRangeOptions) ![]StreamEntry

  // xtrim trims a stream by maximum length or minimum ID and returns the number removed.
  pub fn (s DB) xtrim(key string, options StreamTrim) !i64

  // zadd adds or updates sorted set members and returns the number of newly added members.
  pub fn (s DB) zadd(key string, members ...ZMember) !i64

  // zadd_with_options adds or updates members using conditional and change-counting options.
  pub fn (s DB) zadd_with_options(key string, options ZAddOptions, members ...ZMember) !i64

  // zcard returns the number of sorted set members.
  pub fn (s DB) zcard(key string) !i64

  // zcount counts scores within bounds, supporting infinity and exclusive '(value' bounds.
  pub fn (s DB) zcount(key string, min string, max string) !i64

  // zdiff returns the sorted set difference of the given keys.
  pub fn (s DB) zdiff(keys ...string) ![]string

  // zdiff_withscores returns the sorted set difference with scores from the first set.
  pub fn (s DB) zdiff_withscores(keys ...string) ![]ZMember

  // zdiffstore replaces destination with the difference and returns its cardinality.
  pub fn (s DB) zdiffstore(destination string, keys ...string) !i64

  // zincrby increments a member's score, creating the member if necessary.
  pub fn (s DB) zincrby(key string, increment f64, member string) !f64

  // zinter returns the weighted intersection of sorted sets.
  pub fn (s DB) zinter(keys []WeightedKey, options ZCombineOptions) ![]string

  // zinter_withscores returns members and aggregate scores in a weighted intersection.
  pub fn (s DB) zinter_withscores(keys []WeightedKey, options ZCombineOptions) ![]ZMember

  // zintercard counts the intersection, optionally stopping at a positive limit.
  pub fn (s DB) zintercard(keys []string, limit int) !i64

  // zinterstore replaces destination with a weighted intersection and returns its cardinality.
  pub fn (s DB) zinterstore(destination string, keys []WeightedKey, options ZCombineOptions) !i64

  // zlexcount counts members within lexicographic bounds for a set whose scores are equal.
  pub fn (s DB) zlexcount(key string, min string, max string) !i64

  // zmscore returns scores in input order, preserving missing members as none.
  pub fn (s DB) zmscore(key string, members ...string) ![]?f64

  // zpopmax removes the highest scoring members; omitted count defaults to one.
  pub fn (s DB) zpopmax(key string, count ...int) ![]ZMember

  // zpopmin removes the lowest scoring members; omitted count defaults to one.
  pub fn (s DB) zpopmin(key string, count ...int) ![]ZMember

  // zrandmember returns a random member without removing it, or NilError if missing.
  pub fn (s DB) zrandmember(key string) !string

  // zrandmember_count returns random members; negative counts permit repeated members.
  pub fn (s DB) zrandmember_count(key string, count int) ![]string

  // zrandmember_withscores returns random members with scores, permitting repeats for negative count.
  pub fn (s DB) zrandmember_withscores(key string, count int) ![]ZMember

  // zrange returns members at inclusive rank offsets, optionally in reverse order.
  pub fn (s DB) zrange(key string, start i64, stop i64, options ZRangeOptions) ![]string

  // zrange_withscores returns members and scores at inclusive rank offsets.
  pub fn (s DB) zrange_withscores(key string, start i64, stop i64, options ZRangeOptions) ![]ZMember

  // zrangebylex returns members within lexicographic bounds for a set whose scores are equal.
  pub fn (s DB) zrangebylex(key string, min string, max string, options ZRangeLimit) ![]string

  // zrangebyscore returns members within score bounds, with optional offset and count.
  pub fn (s DB) zrangebyscore(key string, min string, max string, options ZRangeLimit) ![]string

  // zrangebyscore_withscores returns members and scores within score bounds.
  pub fn (s DB) zrangebyscore_withscores(key string, min string, max string, options ZRangeLimit) ![]ZMember

  // zrank returns a member's zero-based ascending rank, or NilError if missing.
  pub fn (s DB) zrank(key string, member string) !i64

  // zrem removes sorted set members and returns the number removed.
  pub fn (s DB) zrem(key string, members ...string) !i64

  // zremrangebylex removes members within lexicographic bounds.
  pub fn (s DB) zremrangebylex(key string, min string, max string) !i64

  // zremrangebyrank removes members at inclusive rank offsets.
  pub fn (s DB) zremrangebyrank(key string, start i64, stop i64) !i64

  // zremrangebyscore removes members within score bounds.
  pub fn (s DB) zremrangebyscore(key string, min string, max string) !i64

  // zrevrange returns members at inclusive rank offsets in descending order.
  pub fn (s DB) zrevrange(key string, start i64, stop i64) ![]string

  // zrevrange_withscores returns members and scores in descending rank order.
  pub fn (s DB) zrevrange_withscores(key string, start i64, stop i64) ![]ZMember

  // zrevrank returns a member's zero-based descending rank, or NilError if missing.
  pub fn (s DB) zrevrank(key string, member string) !i64

  // zscan returns the next cursor and a batch of members and scores; continue until cursor is '0'.
  pub fn (s DB) zscan(key string, cursor string, options ScanOptions) !(string, []ZMember)

  // zscore returns a member's score, or NilError if the member is missing.
  pub fn (s DB) zscore(key string, member string) !f64

  // zunion returns the weighted union of sorted sets.
  pub fn (s DB) zunion(keys []WeightedKey, options ZCombineOptions) ![]string

  // zunion_withscores returns members and aggregate scores in a weighted union.
  pub fn (s DB) zunion_withscores(keys []WeightedKey, options ZCombineOptions) ![]ZMember

  // zunionstore replaces destination with a weighted union and returns its cardinality.
  pub fn (s DB) zunionstore(destination string, keys []WeightedKey, options ZCombineOptions) !i64

  // code returns the Redis client error category.
  pub fn (s NilError) code() int

  // msg returns the error message.
  pub fn (s NilError) msg() string

  // code returns the Redis client error category.
  pub fn (s ProtocolError) code() int

  // msg returns the error message.
  pub fn (s ProtocolError) msg() string

  // close terminates the dedicated subscription connection.
  pub fn (s PubSub) close() !

  // listen invokes callback for each message until callback returns false.
  pub fn (s PubSub) listen(callback fn (PubSubMessage) bool) !

  // next_message waits for a published message, skipping subscription acknowledgments.
  // The configured read timeout also applies to this blocking call.
  pub fn (s PubSub) next_message() !PubSubMessage

  // psubscribe subscribes to glob patterns and consumes their acknowledgments before returning.
  pub fn (s PubSub) psubscribe(patterns ...string) !

  // psubscribe_with_callback subscribes to patterns and processes messages until callback returns false.
  pub fn (s PubSub) psubscribe_with_callback(patterns []string, callback fn (PubSubMessage) bool) !

  // punsubscribe removes pattern subscriptions. With no arguments, it removes all patterns.
  pub fn (s PubSub) punsubscribe(patterns ...string) !

  // subscribe subscribes to channels and consumes their acknowledgments before returning.
  pub fn (s PubSub) subscribe(channels ...string) !

  // subscribe_with_callback subscribes to channels and processes messages until callback returns false.
  pub fn (s PubSub) subscribe_with_callback(channels []string, callback fn (PubSubMessage) bool) !

  // unsubscribe removes channel subscriptions. With no arguments, it removes all channels.
  pub fn (s PubSub) unsubscribe(channels ...string) !

  // close closes the current master connection.
  pub fn (s Sentinel) close() !

  // cmd executes on the discovered master. READONLY replies trigger discovery and one safe retry.
  // Transport failures rediscover for the next call, but the failed command is not replayed.
  pub fn (s Sentinel) cmd(args ...string) !RedisValue

  // reconnect reconsults Sentinel and replaces the connection to the current master.
  pub fn (s Sentinel) reconnect() !

  // async_client creates a client for independent concurrent commands.
  pub fn async_client(config Config) AsyncClient

  // connect establishes a connection and negotiates RESP3, with RESP2 fallback.
  pub fn connect(config Config) !DB

  // connect_cluster discovers the slot map from the first available seed.
  // Config settings on that seed are reused for discovered nodes; clusters only support database zero.
  pub fn connect_cluster(seeds []Config) !Cluster

  // connect_pubsub opens a dedicated connection with the same configuration as connect.
  pub fn connect_pubsub(config Config) !PubSub

  // connect_sentinel discovers a master and verifies its ROLE before exposing it.
  pub fn connect_sentinel(config SentinelConfig) !Sentinel

  // hash_slot returns Redis's CRC16 slot, honoring the first nonempty {...} hash tag.
  pub fn hash_slot(key string) int

  // Redis is the common command interface implemented by DB and mocks.
  // Typed helpers remain on DB; cmd provides access to every Redis command.
  pub interface Redis

  // RedisError identifies errors returned by the Redis client.
  pub interface RedisError

  // AsyncClient runs independent commands on separate connections using V coroutines.
  // Each request owns its connection; transaction and pipeline state is never shared.
  pub struct AsyncClient {
  pub:
    // Config for the `AsyncClient` command or reply in the Redis client. Used by `cmd_async()`.
    config Config
  }

  // AsyncResult contains a command reply or the original error.
  pub struct AsyncResult {
  pub:
    // Failure information returned for this `AsyncResult` operation. Check it before relying on the associated data. Match the option or use `or { ... }` when the field is absent.
    err ?IError
    // Value for the `AsyncResult` command or reply in the Redis client. Defaults to `RedisNull{}`.
    value RedisValue
  }

  // AuthError represents an authentication failure.
  pub struct AuthError {
  pub:
    // Message for the `AuthError` command or reply in the Redis client. Used by `msg()`.
    message string
  }

  // BitFieldOperation addresses a signed or unsigned integer at a bit offset.
  // Encoding uses Redis syntax, such as i16 or u8. Offset also accepts indexed offsets like #2.
  pub struct BitFieldOperation {
  pub:
    // Encoding for the `BitFieldOperation` command or reply in the Redis client. Pass to `redis.DB.bitfield()` and `redis.DB.bitfield_ro()`.
    encoding string
    // Kind for the `BitFieldOperation` command or reply in the Redis client. Example initializer: `kind: .set`.
    kind BitFieldKind
    // Starting offset within the data described by `BitFieldOperation`. Pass to `redis.DB.bitfield()` and `redis.DB.bitfield_ro()`.
    offset string
    // Overflow for the `BitFieldOperation` command or reply in the Redis client. Example initializer: `overflow: .fail`.
    overflow BitOverflow
    // Value for the `BitFieldOperation` command or reply in the Redis client. Example initializer: `value: 15`.
    value i64
  }

  // BitRange configures an inclusive byte or bit range for bitcount and bitpos.
  pub struct BitRange {
  pub:
    // Ending position of the span described by `BitRange`. Used by `bitcount()`.
    end ?i64
    // Starting position of the span described by `BitRange`. Used by `bitcount()`.
    start ?i64
    // Unit for the `BitRange` command or reply in the Redis client. Pass to `redis.DB.bitcount()` and `redis.DB.bitpos()`.
    unit BitUnit
  }

  // Cluster routes commands by hash slot and follows MOVED and ASK redirects.
  // One Cluster belongs to one caller; use separate clients for concurrent requests.
  pub struct Cluster {
  }

  // CommandError represents a Redis command error reply.
  pub struct CommandError {
  pub:
    // Message for the `CommandError` command or reply in the Redis client. Used by `msg()`.
    message string
  }

  // CommandTrace describes a completed command without including keys, values, or credentials.
  pub struct CommandTrace {
  pub:
    // Command for the `CommandTrace` command or reply in the Redis client. CommandTrace describes a completed command without including keys, values, or credentials.
    command string
    // Duration for the `CommandTrace` command or reply in the Redis client. CommandTrace describes a completed command without including keys, values, or credentials.
    duration time.Duration
    // Flag indicating failed for `CommandTrace`.
    failed bool
  }

  // Config controls connection, authentication, timeouts, and TLS settings.
  pub struct Config {
  pub:
    // Controls auto reconnect for `Config`. Pass to `redis.async_client()` and `redis.connect()`.
    auto_reconnect bool
    // Time budget for establishing the connection. A read timeout governs later transfers separately. Defaults to `5 * time.second`. Used by `connect()`.
    connect_timeout time.Duration
    // Name of the database to select when opening the connection. Used by `connect()`.
    database int
    // Network host to contact. Supply the port separately when the configuration has a `port` field. Defaults to `'127.0.0.1'`. Used by `connect()`.
    host string
    // Controls keep alive for `Config`. Used by `connect()`.
    keep_alive bool
    // Number of retry attempts allowed after an operation fails. Account for the initial attempt when estimating total time. Used by `connect()`.
    max_retries int
    // Credential passed during authentication. Avoid including it in logs or error messages. Example initializer: `password: 'fallback-password'`.
    password string

    // Defaults to `6379` when omitted from the `Config` initializer.
    port u16
    // Maximum time to wait for a single I/O operation before treating the connection as stalled. Defaults to `30 * time.second`. Used by `connect()`.
    read_timeout time.Duration
    // Set retry delay when constructing `Config`. Defaults to `100 * time.millisecond`. Used by `connect()`.
    retry_delay time.Duration
    // Controls TLS for `Config`. Used by `connect()`.
    tls bool
    // Set TLS ca when constructing `Config`. Used by `connect()`.
    tls_ca string
    // Set TLS cert when constructing `Config`. Used by `connect()`.
    tls_cert string
    // Controls TLS in memory for `Config`. Used by `connect()`.
    tls_in_memory bool
    // Set TLS key when constructing `Config`. Used by `connect()`.
    tls_key string
    // Set TLS server name when constructing `Config`. Used by `connect()`.
    tls_server_name string
    // Controls TLS validate for `Config`. Used by `connect()`.
    tls_validate bool
    // Set trace hook when constructing `Config`. Match the option or use `or { ... }` when the field is absent.
    trace_hook ?fn (CommandTrace)
    // Account name used during authentication. Keep credentials separate from addresses displayed in diagnostics. Defaults to `'default'`.
    username string
    // Set version when constructing `Config`. Pass to `redis.async_client()` and `redis.connect()`.
    version int
    // Maximum time to wait for a single I/O operation before treating the connection as stalled. Defaults to `30 * time.second`. Used by `connect()`.
    write_timeout time.Duration
  }

  // ConnectionError represents a connection or transport failure.
  pub struct ConnectionError {
  pub:

    // true only when the peer closed the transport cleanly
    eof bool
    // Message for the `ConnectionError` command or reply in the Redis client. Example initializer: `message: 'connection is closed'`. Used by `msg()`.
    message string
  }

  // CopyOptions selects an optional destination database and whether copy replaces the destination.
  pub struct CopyOptions {
  pub:
    // Name of the database to select when opening the connection. Used by `copy()`.
    database ?int
    // Controls replace for `CopyOptions`. Used by `copy()`.
    replace bool
  }

  // DB represents a Redis database connection
  pub struct DB {
  pub:
    // Flag indicating buffered transaction for `DB`. Used by `reset()` and `multi()`.
    buffered_transaction bool
    // Flag indicating closed for `DB`. Used by `close()` and `cmd()`.
    closed bool

    // Pre-allocated buffers to reduce memory allocations
    // Buffer for building commands
    cmd_buf []u8
    // Config for the `DB` command or reply in the Redis client. Used by `reconnect()` and `select_db()`.
    config Config

    // TCP connection to Redis
    conn &net.TcpConn
    // Metrics for the `DB` command or reply in the Redis client. Used by `statistics()` and `reconnect()`.
    metrics Metrics
    // Pipeline buffer for the `DB` command or reply in the Redis client. Used by `reset()` and `cmd()`.
    pipeline_buffer []u8
    // Pipeline command count for the `DB` command or reply in the Redis client. Used by `reset()` and `cmd()`.
    pipeline_cmd_count int
    // Flag indicating pipeline mode for `DB`. Used by `get_json()` and `hrandfield_withvalues()`.
    pipeline_mode bool

    // Buffer for reading responses
    resp_buf []u8

    // SSL connection to Redis
    ssl_conn &ssl.SSLConn
    // Flag indicating TLS for `DB`. Used by `close()` and `cmd()`.
    tls bool
    // Flag indicating transaction mode for `DB`. Used by `get_json()` and `hrandfield_withvalues()`.
    transaction_mode bool

    // RESP protocol version
    version int
    // Flag indicating watched for `DB`. Used by `reconnect()` and `select_db()`.
    watched bool
  }

  // DelexOptions compares a key's value, or its digest from `digest`, before deletion.
  pub struct DelexOptions {
  pub:
    // Set condition when constructing `DelexOptions`. Used by `delex()`.
    condition DelexCondition
    // Set value when constructing `DelexOptions`. Used by `delex()`.
    value string
  }

  // GeoAddOptions configures conditional updates and counting of changed members.
  pub struct GeoAddOptions {
  pub:
    // Controls changed for `GeoAddOptions`. Used by `geoadd()`.
    changed bool
    // Set mode when constructing `GeoAddOptions`. Used by `geoadd()`.
    mode GeoAddMode
  }

  // GeoMember associates a member name with a geographic position.
  pub struct GeoMember {
  pub:
    // Latitude for the `GeoMember` command or reply in the Redis client. Example initializer: `latitude: 38.115556`.
    latitude f64
    // Longitude for the `GeoMember` command or reply in the Redis client. Example initializer: `longitude: 13.361389`.
    longitude f64
    // Name identifying the `GeoMember` entry in `db.redis`. Example initializer: `name: 'Palermo'`.
    name string
  }

  // GeoPosition is a longitude and latitude pair in degrees.
  pub struct GeoPosition {
  pub:
    // Latitude for the `GeoPosition` command or reply in the Redis client. Returned by `redis.DB.geopos()`.
    latitude f64
    // Longitude for the `GeoPosition` command or reply in the Redis client. Returned by `redis.DB.geopos()`.
    longitude f64
  }

  // GeoSearchOptions selects a circle or box centered on a member or longitude/latitude.
  // Use radius for a circle, or width and height for a box. Optional result fields are explicit.
  pub struct GeoSearchOptions {
  pub:
    // Controls any for `GeoSearchOptions`. Pass to `redis.DB.georadius()` and `redis.DB.georadiusbymember()`.
    any bool
    // Set count when constructing `GeoSearchOptions`. Pass to `redis.DB.georadius()` and `redis.DB.georadiusbymember()`.
    count int
    // Set from member when constructing `GeoSearchOptions`. Example initializer: `from_member: 'Palermo'`. Used by `georadius()` and `georadiusbymember()`.
    from_member ?string
    // Set height when constructing `GeoSearchOptions`. Used by `georadius()` and `georadiusbymember()`.
    height f64
    // Set latitude when constructing `GeoSearchOptions`. Used by `georadius()`.
    latitude f64
    // Set longitude when constructing `GeoSearchOptions`. Used by `georadius()`.
    longitude f64
    // Set order when constructing `GeoSearchOptions`. Pass to `redis.DB.georadius()` and `redis.DB.georadiusbymember()`.
    order GeoOrder
    // Set radius when constructing `GeoSearchOptions`. Example initializer: `radius: 200`. Used by `georadius()` and `georadiusbymember()`.
    radius f64
    // Set unit when constructing `GeoSearchOptions`. Defaults to `.m`. Used by `georadius()` and `georadiusbymember()`.
    unit GeoUnit
    // Set width when constructing `GeoSearchOptions`. Used by `georadius()` and `georadiusbymember()`.
    width f64
    // Controls with coord for `GeoSearchOptions`. Pass to `redis.DB.georadius()` and `redis.DB.georadiusbymember()`.
    with_coord bool
    // Controls with dist for `GeoSearchOptions`. Pass to `redis.DB.georadius()` and `redis.DB.georadiusbymember()`.
    with_dist bool
    // Controls with hash for `GeoSearchOptions`. Pass to `redis.DB.georadius()` and `redis.DB.georadiusbymember()`.
    with_hash bool
  }

  // GeoSearchResult contains a member and the optional metadata requested by a search.
  pub struct GeoSearchResult {
  pub:
    // Distance for the `GeoSearchResult` command or reply in the Redis client. Match the option or use `or { ... }` when the field is absent.
    distance ?f64
    // Hash for the `GeoSearchResult` command or reply in the Redis client. Match the option or use `or { ... }` when the field is absent.
    hash ?i64
    // Member for the `GeoSearchResult` command or reply in the Redis client. Returned by `redis.DB.georadius()` and `redis.DB.georadiusbymember()`.
    member string
    // Position for the `GeoSearchResult` command or reply in the Redis client. Match the option or use `or { ... }` when the field is absent.
    position ?GeoPosition
  }

  // GetExOptions configures getex expiration in seconds, milliseconds, or Unix timestamps.
  pub struct GetExOptions {
  pub:
    // Set mode when constructing `GetExOptions`. Example initializer: `mode: .ex`. Used by `getex()`.
    mode GetExMode
    // Set value when constructing `GetExOptions`. Example initializer: `value: 1`. Used by `getex()`.
    value i64
  }

  // HashField contains a hash field and its value.
  pub struct HashField {
  pub:
    // Field for the `HashField` command or reply in the Redis client. Example initializer: `field: 'a'`.
    field string
    // Value for the `HashField` command or reply in the Redis client. Returned by `redis.DB.hrandfield_withvalues()`.
    value string
  }

  // IncrExFloatOptions configures floating point increx bounds, saturation, and expiration.
  // `expiration` uses the getex modes; timed modes require a positive `expiration_value`.
  pub struct IncrExFloatOptions {
  pub:
    // Controls enx for `IncrExFloatOptions`. Used by `increx_float()`.
    enx bool
    // Set expiration when constructing `IncrExFloatOptions`. Used by `increx_float()`.
    expiration GetExMode
    // Set expiration value when constructing `IncrExFloatOptions`. Used by `increx_float()`.
    expiration_value i64
    // Set lbound when constructing `IncrExFloatOptions`. Used by `increx_float()`.
    lbound ?f64
    // Controls saturate for `IncrExFloatOptions`. Used by `increx_float()`.
    saturate bool
    // Set ubound when constructing `IncrExFloatOptions`. Used by `increx_float()`.
    ubound ?f64
  }

  // IncrExOptions configures integer increx bounds, saturation, and expiration.
  // `expiration` uses the getex modes; timed modes require a positive `expiration_value`.
  pub struct IncrExOptions {
  pub:
    // Controls enx for `IncrExOptions`. Used by `increx()`.
    enx bool
    // Set expiration when constructing `IncrExOptions`. Used by `increx()`.
    expiration GetExMode
    // Set expiration value when constructing `IncrExOptions`. Used by `increx()`.
    expiration_value i64
    // Set lbound when constructing `IncrExOptions`. Used by `increx()`.
    lbound ?i64
    // Controls saturate for `IncrExOptions`. Used by `increx()`.
    saturate bool
    // Set ubound when constructing `IncrExOptions`. Used by `increx()`.
    ubound ?i64
  }

  // LcsMatch contains the inclusive byte ranges of one matching block in both keys.
  pub struct LcsMatch {
  pub:
    // First end for the `LcsMatch` command or reply in the Redis client. Example initializer: `first_end: 7`.
    first_end i64
    // First start for the `LcsMatch` command or reply in the Redis client. Example initializer: `first_start: 4`.
    first_start i64
    // Number of units tracked by `LcsMatch`. Use this count when iterating over the corresponding data. Example initializer: `length: 4`.
    length i64
    // Second end for the `LcsMatch` command or reply in the Redis client. Example initializer: `second_end: 8`.
    second_end i64
    // Second start for the `LcsMatch` command or reply in the Redis client. Example initializer: `second_start: 5`.
    second_start i64
  }

  // LcsOptions configures the minimum length of matches reported by lcs_idx.
  pub struct LcsOptions {
  pub:
    // Set minimum match length when constructing `LcsOptions`. Used by `lcs_idx()`.
    min_match_len i64
  }

  // LcsResult contains matching blocks in the order Redis reports them, and the total LCS length.
  pub struct LcsResult {
  pub:
    // Number of units tracked by `LcsResult`. Use this count when iterating over the corresponding data. Returned by `redis.DB.lcs_idx()`.
    length i64
    // Matches for the `LcsResult` command or reply in the Redis client. Iterate over `obj.matches` or inspect `obj.matches.len` before indexing.
    matches []LcsMatch
  }

  // ListPop contains the source key and the elements returned by a blocking or multi-key pop.
  pub struct ListPop {
  pub:
    // Lookup key identifying the entry in `ListPop`. Returned by `redis.DB.blmpop()` and `redis.DB.blpop()`.
    key string
    // Values for the `ListPop` command or reply in the Redis client. Iterate over `obj.values` or inspect `obj.values.len` before indexing.
    values []string
  }

  // Metrics records completed commands, failures, reconnects, and total command time.
  pub struct Metrics {
  pub:
    // Commands for the `Metrics` command or reply in the Redis client. Returned by `redis.DB.statistics()`.
    commands u64
    // Duration for the `Metrics` command or reply in the Redis client. Returned by `redis.DB.statistics()`.
    duration time.Duration
    // Failures for the `Metrics` command or reply in the Redis client. Returned by `redis.DB.statistics()`.
    failures u64
    // Reconnects for the `Metrics` command or reply in the Redis client. Returned by `redis.DB.statistics()`.
    reconnects u64
  }

  // NilError represents a missing value or aborted transaction.
  pub struct NilError {
  pub:
    // Message for the `NilError` command or reply in the Redis client. Used by `msg()`.
    message string
  }

  // ProtocolError represents an invalid RESP frame or reply shape.
  pub struct ProtocolError {
  pub:
    // Message for the `ProtocolError` command or reply in the Redis client. Example initializer: `message: 'invalid cluster node'`. Used by `msg()`.
    message string
  }

  // PubSub owns a dedicated connection. Use a separate DB for commands and publishing.
  // Its methods must not be called concurrently on the same connection.
  pub struct PubSub {
  }

  // PubSubMessage is a binary-safe published message. Pattern is set for pattern subscriptions.
  pub struct PubSubMessage {
  pub:
    // Channel for the `PubSubMessage` command or reply in the Redis client. Pass to `redis.PubSub.listen()` and `redis.PubSub.psubscribe_with_callback()`.
    channel string
    // Pattern for the `PubSubMessage` command or reply in the Redis client. Pass to `redis.PubSub.listen()` and `redis.PubSub.psubscribe_with_callback()`.
    pattern string
    // Payload for the `PubSubMessage` command or reply in the Redis client. Iterate over `obj.payload` or inspect `obj.payload.len` before indexing.
    payload []u8
  }

  // RESP3 wrapper types
  pub struct RedisBlobError {
  pub:
    // Data for the `RedisBlobError` command or reply in the Redis client. Iterate over `obj.data` or inspect `obj.data.len` before indexing.
    data []u8
  }
  // Represents redis map in `db.redis`. Inspect `pairs` on an instance.
  pub struct RedisMap {
  pub:

    // interleaved key/value pairs: [k1, v1, k2, v2, ...]
    pairs []RedisValue
  }

  // RedisNull represents the Redis NULL type
  pub struct RedisNull {
  }
  // Represents redis push in `db.redis`. Inspect `elements` on an instance.
  pub struct RedisPush {
  pub:
    // Elements for the `RedisPush` command or reply in the Redis client. Iterate over `obj.elements` or inspect `obj.elements.len` before indexing.
    elements []RedisValue
  }
  // Represents redis set in `db.redis`. Inspect `elements` on an instance.
  pub struct RedisSet {
  pub:
    // Elements for the `RedisSet` command or reply in the Redis client. Iterate over `obj.elements` or inspect `obj.elements.len` before indexing.
    elements []RedisValue
  }
  // Represents redis verbatim in `db.redis`. Inspect `data` and `format` on an instance.
  pub struct RedisVerbatim {
  pub:
    // Data for the `RedisVerbatim` command or reply in the Redis client. Iterate over `obj.data` or inspect `obj.data.len` before indexing.
    data []u8
    // Format for the `RedisVerbatim` command or reply in the Redis client.
    format string
  }

  // RestoreOptions configures replacement, absolute expiration, and eviction metadata for restore.
  // `idletime` and `freq` are mutually exclusive.
  pub struct RestoreOptions {
  pub:
    // Controls absttl for `RestoreOptions`. Used by `restore()`.
    absttl bool
    // Set freq when constructing `RestoreOptions`. Example initializer: `freq: 1`. Used by `restore()`.
    freq ?int
    // Set idletime when constructing `RestoreOptions`. Example initializer: `idletime: 1`. Used by `restore()`.
    idletime ?i64
    // Controls replace for `RestoreOptions`. Used by `restore()`.
    replace bool
  }

  // ScanOptions configures optional pattern matching and the suggested scan batch size.
  pub struct ScanOptions {
  pub:
    // Set count when constructing `ScanOptions`. Pass to `redis.DB.hscan()` and `redis.DB.scan()`.
    count int
    // Set match when constructing `ScanOptions`. Match the option or use `or { ... }` when the field is absent.
    match ?string
  }

  // Sentinel owns a discovered master connection and can rediscover it after failover.
  pub struct Sentinel {
  }

  // SentinelConfig separates Sentinel credentials from the discovered master's connection settings.
  pub struct SentinelConfig {
  pub:
    // Set master config when constructing `SentinelConfig`. Pass to `redis.connect_sentinel()`.
    master_config Config
    // Set master name when constructing `SentinelConfig`. Pass to `redis.connect_sentinel()`.
    master_name string
    // Set sentinels when constructing `SentinelConfig`. Iterate over `obj.sentinels` or inspect `obj.sentinels.len` before indexing.
    sentinels []Config
  }

  // ServerTime is Redis's Unix timestamp with microsecond precision.
  pub struct ServerTime {
  pub:
    // Microseconds for the `ServerTime` command or reply in the Redis client. Returned by `redis.DB.server_time()`.
    microseconds i64
    // Seconds for the `ServerTime` command or reply in the Redis client. Returned by `redis.DB.server_time()`.
    seconds i64
  }

  // SortOptions configures external weights, pagination, projected values, and ordering for sort.
  pub struct SortOptions {
  pub:
    // Controls alpha for `SortOptions`. Pass to `redis.DB.sort()` and `redis.DB.sort_ro()`.
    alpha bool
    // Set by when constructing `SortOptions`. Match the option or use `or { ... }` when the field is absent.
    by ?string
    // Set count when constructing `SortOptions`. Match the option or use `or { ... }` when the field is absent.
    count ?i64
    // Controls desc for `SortOptions`. Pass to `redis.DB.sort()` and `redis.DB.sort_ro()`.
    desc bool
    // Set get when constructing `SortOptions`. Iterate over `obj.get` or inspect `obj.get.len` before indexing.
    get []string
    // Set offset when constructing `SortOptions`. Pass to `redis.DB.sort()` and `redis.DB.sort_ro()`.
    offset i64
  }

  // StreamAutoClaim contains the next cursor, claimed entries or IDs, and deleted pending IDs.
  // Redis versions before 7.0 omit deleted_ids. With justid, only ids is populated.
  pub struct StreamAutoClaim {
  pub:
    // Cursor for the `StreamAutoClaim` command or reply in the Redis client. Returned by `redis.DB.xautoclaim()`.
    cursor string
    // Deleted ids for the `StreamAutoClaim` command or reply in the Redis client. Iterate over `obj.deleted_ids` or inspect `obj.deleted_ids.len` before indexing.
    deleted_ids []string
    // Entries for the `StreamAutoClaim` command or reply in the Redis client. Iterate over `obj.entries` or inspect `obj.entries.len` before indexing.
    entries []StreamEntry
    // Ids for the `StreamAutoClaim` command or reply in the Redis client. Iterate over `obj.ids` or inspect `obj.ids.len` before indexing.
    ids []string
  }

  // StreamEntry is one stream record. Fields preserve arbitrary binary data in V strings.
  // Deleted records read from a group's pending list have deleted set to true.
  pub struct StreamEntry {
  pub:
    // Flag indicating deleted for `StreamEntry`. Example initializer: `deleted: true`.
    deleted bool
    // Column or field metadata for this result. Use the declared order to associate positions with names. Look up individual entries by key or iterate over key-value pairs.
    fields map[string]string
    // Identifier used to distinguish this `StreamEntry` from other entries. Returned by `redis.DB.xclaim()` and `redis.DB.xrange()`.
    id string
  }

  // StreamOffset identifies a stream and the last seen ID, or a special ID such as '$' or '>'.
  pub struct StreamOffset {
  pub:
    // Identifier used to distinguish this `StreamOffset` from other entries. Pass to `redis.DB.xread()` and `redis.DB.xreadgroup()`.
    id string
    // Lookup key identifying the entry in `StreamOffset`. Pass to `redis.DB.xread()` and `redis.DB.xreadgroup()`.
    key string
  }

  // StreamPending summarizes a consumer group's pending entry list.
  pub struct StreamPending {
  pub:
    // Consumers for the `StreamPending` command or reply in the Redis client. Iterate over `obj.consumers` or inspect `obj.consumers.len` before indexing.
    consumers []StreamPendingConsumer
    // Number of units tracked by `StreamPending`. Use this count when iterating over the corresponding data. Returned by `redis.DB.xpending()`.
    count i64
    // Largest for the `StreamPending` command or reply in the Redis client. Match the option or use `or { ... }` when the field is absent.
    largest ?string
    // Smallest for the `StreamPending` command or reply in the Redis client. Match the option or use `or { ... }` when the field is absent.
    smallest ?string
  }

  // StreamPendingConsumer reports how many pending entries belong to a consumer.
  pub struct StreamPendingConsumer {
  pub:
    // Consumer for the `StreamPendingConsumer` command or reply in the Redis client. StreamPendingConsumer reports how many pending entries belong to a consumer.
    consumer string
    // Number of units tracked by `StreamPendingConsumer`. Use this count when iterating over the corresponding data. StreamPendingConsumer reports how many pending entries belong to a consumer.
    count i64
  }

  // StreamPendingEntry describes the owner, idle duration and delivery count of one pending entry.
  pub struct StreamPendingEntry {
  pub:
    // Consumer for the `StreamPendingEntry` command or reply in the Redis client. Returned by `redis.DB.xpending_range()`.
    consumer string
    // Deliveries for the `StreamPendingEntry` command or reply in the Redis client. Returned by `redis.DB.xpending_range()`.
    deliveries i64
    // Identifier used to distinguish this `StreamPendingEntry` from other entries. Returned by `redis.DB.xpending_range()`.
    id string
    // Idle for `StreamPendingEntry` in milliseconds. Returned by `redis.DB.xpending_range()`.
    idle_ms i64
  }

  // StreamRead contains the entries returned for one stream by xread or xreadgroup.
  pub struct StreamRead {
  pub:
    // Entries for the `StreamRead` command or reply in the Redis client. Iterate over `obj.entries` or inspect `obj.entries.len` before indexing.
    entries []StreamEntry
    // Lookup key identifying the entry in `StreamRead`. Returned by `redis.DB.xread()` and `redis.DB.xreadgroup()`.
    key string
  }

  // StreamTrim configures trimming by maximum length or minimum ID.
  // Set exactly one of maxlen and minid; limit is valid only with approximate trimming.
  pub struct StreamTrim {
  pub:
    // Flag indicating approximate for `StreamTrim`. Pass to `redis.DB.xtrim()`.
    approximate bool
    // Limit for the `StreamTrim` command or reply in the Redis client. Pass to `redis.DB.xtrim()`.
    limit i64
    // Maxlen for the `StreamTrim` command or reply in the Redis client. Example initializer: `maxlen: 1`.
    maxlen ?i64
    // Minid for the `StreamTrim` command or reply in the Redis client. Match the option or use `or { ... }` when the field is absent.
    minid ?string
  }

  // WeightedKey selects a sorted set and the multiplier applied to its scores.
  pub struct WeightedKey {
  pub:
    // Lookup key identifying the entry in `WeightedKey`. Pass to `redis.DB.zinter()` and `redis.DB.zinter_withscores()`.
    key string

    // Defaults to `1.0` when omitted from the `WeightedKey` initializer.
    weight f64
  }

  // XAddOptions configures optional stream creation and trimming during xadd.
  pub struct XAddOptions {
  pub:
    // Controls nomkstream for `XAddOptions`. Used by `xadd()`.
    nomkstream bool
    // Set trim when constructing `XAddOptions`. Used by `xadd()`.
    trim StreamTrim
  }

  // XAutoClaimOptions configures automatic pending-entry ownership transfer.
  pub struct XAutoClaimOptions {
  pub:
    // Set count when constructing `XAutoClaimOptions`. Used by `xautoclaim()`.
    count int
    // Controls justid for `XAutoClaimOptions`. Used by `xautoclaim()`.
    justid bool
  }

  // XClaimOptions configures ownership transfer for pending stream entries.
  pub struct XClaimOptions {
  pub:
    // Controls force for `XClaimOptions`. Pass to `redis.DB.xclaim()` and `redis.DB.xclaim_ids()`.
    force bool
    // Set idle when constructing `XClaimOptions`. Match the option or use `or { ... }` when the field is absent.
    idle ?i64
    // Set lastid when constructing `XClaimOptions`. Match the option or use `or { ... }` when the field is absent.
    lastid ?string
    // Set retrycount when constructing `XClaimOptions`. Match the option or use `or { ... }` when the field is absent.
    retrycount ?i64
    // Set time when constructing `XClaimOptions`. Match the option or use `or { ... }` when the field is absent.
    time ?i64
  }

  // XGroupOptions configures creation or resetting of a group's last delivered ID.
  pub struct XGroupOptions {
  pub:

    // Redis 7.0 or newer
    entries_read ?i64

    // only valid for xgroup_create
    mkstream bool
  }

  // XInfoStreamOptions requests full stream/group metadata and limits its record count.
  pub struct XInfoStreamOptions {
  pub:
    // Set count when constructing `XInfoStreamOptions`. Used by `xinfo_stream()`.
    count int
    // Controls full for `XInfoStreamOptions`. Used by `xinfo_stream()`.
    full bool
  }

  // XPendingOptions filters extended pending-entry queries by idle time and consumer.
  pub struct XPendingOptions {
  pub:
    // Set consumer when constructing `XPendingOptions`. Used by `xpending_range()`.
    consumer ?string
    // Set idle when constructing `XPendingOptions`. Used by `xpending_range()`.
    idle ?i64
  }

  // XRangeOptions limits the number of records returned by a stream range command.
  pub struct XRangeOptions {
  pub:
    // Set count when constructing `XRangeOptions`. Pass to `redis.DB.xrange()` and `redis.DB.xrevrange()`.
    count int
  }

  // XReadOptions configures a read count and blocking timeout in milliseconds.
  // An omitted block does not block; block: 0 waits indefinitely.
  pub struct XReadOptions {
  pub:
    // Set block when constructing `XReadOptions`. Match the option or use `or { ... }` when the field is absent.
    block ?i64
    // Set count when constructing `XReadOptions`. Pass to `redis.DB.xread()` and `redis.DB.xreadgroup()`.
    count int

    // only valid for xreadgroup
    noack bool
  }

  // ZAddOptions configures conditional updates and whether zadd counts changed members.
  pub struct ZAddOptions {
  pub:
    // Controls changed for `ZAddOptions`. Pass to `redis.DB.zadd_with_options()`.
    changed bool
    // Controls gt for `ZAddOptions`. Pass to `redis.DB.zadd_with_options()`.
    gt bool
    // Controls lt for `ZAddOptions`. Pass to `redis.DB.zadd_with_options()`.
    lt bool
    // Controls nx for `ZAddOptions`. Example initializer: `nx: true`.
    nx bool
    // Controls xx for `ZAddOptions`. Pass to `redis.DB.zadd_with_options()`.
    xx bool
  }

  // ZCombineOptions configures score aggregation in sorted set union and intersection.
  pub struct ZCombineOptions {
  pub:
    // Set aggregate when constructing `ZCombineOptions`. Pass to `redis.DB.zinter()` and `redis.DB.zinter_withscores()`.
    aggregate ZAggregate
  }

  // ZMember contains a sorted set member and its score.
  pub struct ZMember {
  pub:
    // Member for the `ZMember` command or reply in the Redis client. Example initializer: `member: 'a'`.
    member string
    // Score for the `ZMember` command or reply in the Redis client. Example initializer: `score: 1.25`.
    score f64
  }

  // ZPop contains the source key and sorted set member returned by a blocking pop.
  pub struct ZPop {
  pub:
    // Lookup key identifying the entry in `ZPop`. Returned by `redis.DB.bzpopmax()` and `redis.DB.bzpopmin()`.
    key string
    // Value for the `ZPop` command or reply in the Redis client. Returned by `redis.DB.bzpopmax()` and `redis.DB.bzpopmin()`.
    value ZMember
  }

  // ZRangeLimit configures an optional LIMIT for score or lexicographic ranges.
  pub struct ZRangeLimit {
  pub:
    // Number of units tracked by `ZRangeLimit`. Use this count when iterating over the corresponding data. Match the option or use `or { ... }` when the field is absent.
    count ?i64
    // Starting offset within the data described by `ZRangeLimit`. Pass to `redis.DB.zrangebylex()` and `redis.DB.zrangebyscore()`.
    offset i64
  }

  // ZRangeOptions configures the direction of a rank-based sorted set range.
  pub struct ZRangeOptions {
  pub:
    // Controls rev for `ZRangeOptions`. Pass to `redis.DB.zrange()` and `redis.DB.zrange_withscores()`.
    rev bool
  }

  // RedisValue represents all possible RESP (Redis Serialization Protocol) data types
  pub type RedisValue
