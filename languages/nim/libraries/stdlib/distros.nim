import std/distros

## This module implements the basics for operating system distribution ("distro") detection and the OS's native package manager. Its primary purpose is to produce output for Nimble packages, like:
module distros

  ## Distro/OS detection. For convenience, the required `Distribution.` qualifier is added to the enum value.
  template detectOs*(d: untyped): bool

  ## Registers a foreign command to the internal list of commands that can be queried later.
  proc foreignCmd*(cmd: string; requiresSudo = false)

  ## Returns the distro's native command to install `foreignPackageName` and whether it requires root/admin rights.
  proc foreignDepInstallCmd*(foreignPackageName: string): (string, bool)

  ## Registers `foreignPackageName` to the internal list of foreign deps. It is your job to ensure that the package name is correct.
  proc foreignDep*(foreignPackageName: string)

  ## Writes the list of registered foreign deps to stdout.
  proc echoForeignDeps*()
