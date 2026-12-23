// Callable value that can capture its enclosing variables. Pass arguments through the call method.
class Fn {
  // Creates a new function from... `function`. Of course, `function` is already a function, so this really just returns the argument. It exists mainly to let you create a "bare" function when you don't want to immediately pass it as a block argument to some other method.
  static new(function) {}

  // The number of arguments the function requires.
  arity {}

  // Invokes the function with the given arguments.
  call(args...) {}
}
