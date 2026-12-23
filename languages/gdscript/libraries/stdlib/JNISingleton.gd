## Singleton that connects the engine with Android plugins to interface with native Android code.
class JNISingleton extends Object:

  ## Returns `true` if the given `method` name exists in the JNISingleton's Java methods.
  func has_java_method(method: StringName) -> bool: pass
