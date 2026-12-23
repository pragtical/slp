// Common superclass of Wren objects. Use type to inspect the class of a value and toString to obtain a display string.
class Object {
  // Returns `true` if *obj1* and *obj2* are the same. For value types, this returns `true` if the objects have equivalent state. In other words, numbers, strings, booleans, and ranges compare by value.
  same(obj1, obj2) {}

  // A default string representation of the object.
  toString {}

  // The [Class][] of the object.
  type {}
}
