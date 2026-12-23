# Returns `Data`. Call as `Set()`.
def Set() -> Data:

# Returns `Set()`. Call as `Set.new()`.
def Set.new() -> Set():

# Returns `Set()`. Call as `Set.add(s, key)`.
def Set.add(s: Set(), key: String) -> Set():

# Returns `Set() & Bool`. Call as `Set.has(s, key)`.
def Set.has(s: Set(), key: String) -> Set() & Bool:

# Returns `Set()`. Call as `Set.del(s, key)`.
def Set.del(s: Set(), key: String) -> Set():

# Returns `Nat`. Call as `Set.size(s)`.
def Set.size(s: Set()) -> Nat:

# Returns `List<&2, String>`. Call as `Set.to_list(s)`.
def Set.to_list(s: Set()) -> List<&2, String>:

# Returns `Set()`. Call as `Set.from_list.go(keys, s)`.
def Set.from_list.go(keys: List<&2, String>, s: Set()) -> Set():

# Returns `Set()`. Call as `Set.from_list(keys)`.
def Set.from_list(keys: List<&2, String>) -> Set():
