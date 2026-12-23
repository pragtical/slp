import "core:sys/darwin/ObjectiveC"

// Use `import "core:sys/darwin/ObjectiveC"` for objective c support. The module provides `IMP`, `Subclasser_Proc`, `alloc_user_object` and `class_get_vtable_info`.
package darwin_ObjectiveC
  // Imp for `sys.darwin.ObjectiveC`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/darwin/ObjectiveC/objc.odin#L14)
  IMP :: proc(object: id, sel: SEL, #c_vararg args: ..any) -> id
  // Helpers for registering Objective-C subclasses at runtime whose methods are implemented with Odin procedures, without the `@(objc_implement)` attribute.
  Subclasser_Proc :: proc(cls: Class, vtable: rawptr)

  // Creates an instance of a class registered with `register_subclass`, optionally overriding its context.
  alloc_user_object :: proc(cls: Class, _context: Maybe(runtime.Context) = nil) -> id
  // Class get vtable info for `sys.darwin.ObjectiveC`. Usage: `darwin_ObjectiveC.class_get_vtable_info(cls)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/darwin/ObjectiveC/subclass.odin#L138)
  class_get_vtable_info :: proc(cls: Class) -> ^Class_VTable_Info
  // Returns `(^Class_VTable_Info)(object_getIndexedIvars(obj))`.
  object_get_vtable_info :: proc(obj: id) -> ^Class_VTable_Info
