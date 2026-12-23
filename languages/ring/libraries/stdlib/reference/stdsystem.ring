load "stdsystem.ring"

# Create an instance with `new System` after loading `stdsystem.ring`.
class System

  # Call `System.system(cCommand)` on a `System` instance.
  func system cCommand

  # Call `System.sysget(cVariable)` on a `System` instance.
  func sysget cVariable

  # Call `System.ismsdos()` on a `System` instance.
  func ismsdos

  # Call `System.iswindows()` on a `System` instance.
  func iswindows

  # Call `System.iswindows64()` on a `System` instance.
  func iswindows64

  # Call `System.isunix()` on a `System` instance.
  func isunix

  # Call `System.ismacosx()` on a `System` instance.
  func ismacosx

  # Call `System.islinux()` on a `System` instance.
  func islinux

  # Call `System.isfreebsd()` on a `System` instance.
  func isfreebsd

  # Call `System.isandroid()` on a `System` instance.
  func isandroid

  # Call `System.windowsnl()` on a `System` instance.
  func windowsnl

  # Call `System.sysargv()` on a `System` instance.
  func sysargv

  # Call `System.filename()` on a `System` instance.
  func filename
