import haxe.CallStack.StackItem;

/** Elements return by CallStack methods. */
enum StackItem {

  /** Match the `CFunction` case of `StackItem` in a switch expression. */
  CFunction;

  /** Construct a `StackItem` value with `Module(m:String)`. */
  Module(m:String);

  /** Construct a `StackItem` value with `FilePos(s:Null<StackItem>, file:String, line:Int, column:Int)`. */
  FilePos(s:Null<StackItem>, file:String, line:Int, column:Int);

  /** Construct a `StackItem` value with `Method(classname:Null<String>, method:String)`. */
  Method(classname:Null<String>, method:String);

  /** Construct a `StackItem` value with `LocalFunction(v:Int)`. */
  LocalFunction(v:Int);

}
