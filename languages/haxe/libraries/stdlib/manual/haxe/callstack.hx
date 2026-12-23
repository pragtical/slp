import haxe.CallStack;

/** Get information about the call stack. */
class CallStack {

  /** The length of this stack. */
  static var length: Int

  /** Return the call stack elements, or an empty array if not available. */
  static function callStack(): Array<StackItem>

  /** Make a copy of the stack. */
  static function copy(this:Array<StackItem>): CallStack

  /** Return the exception stack : this is the stack elements between the place the last exception was thrown and the place it was caught, or an empty array if not available. Set fullStack parameter to true in order to return the full exception stack. */
  static function exceptionStack(fullStack:Bool = false): Array<StackItem>

  /** Use `CallStack.get(this:Array<StackItem>, index:Int):StackItem` in the `haxe.CallStack` API. */
  static function get(this:Array<StackItem>, index:Int): StackItem

  /** Returns a range of entries of current stack from the beginning to the the common part of this and stack. */
  static function subtract(this:Array<StackItem>, stack:CallStack): CallStack

  /** Returns a representation of the stack as a printable string. */
  static function toString(stack:CallStack): String

}
