## Holds a reference to an `Object`'s instance ID.
class EncodedObjectAsID extends RefCounted:

  ## The `Object` identifier stored in this `EncodedObjectAsID` instance. The object instance can be retrieved with [method @GlobalScope.instance_from_id].
  var object_id: int
