## Write the supplied values to the output stream. Use a formatter to control numeric
## precision or alignment.
func print(...) -> void: pass
## Convert the arguments to text and concatenate them in order.
func str(...) -> String: pass
## Generate a sequence of integers from the requested bounds.
func range(start: int, end: int, step: int = 1) -> Array: pass
## Load a resource by path at runtime. Use `preload` for a constant resource needed at
## parse time.
func load(path: String) -> Resource: pass
## Resolve a constant resource path when the script is parsed. Use `load` for a computed
## path.
func preload(path: String) -> Resource: pass
## Check that the object still exists. A reference can remain after its target is freed.
func is_instance_valid(instance: Object) -> bool: pass
