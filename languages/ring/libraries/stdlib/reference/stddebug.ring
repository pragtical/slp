load "stddebug.ring"

# Create an instance with `new Debug` after loading `stddebug.ring`.
class Debug

  # Call `Debug.eval(cCode)` on a `Debug` instance.
  func eval cCode

  # Call `Debug.raise(cError)` on a `Debug` instance.
  func raise cError

  # Call `Debug.assert(cCondition)` on a `Debug` instance.
  func assert cCondition
