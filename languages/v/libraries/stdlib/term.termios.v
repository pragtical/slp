// Use `import term.termios` for termios support. The module provides `flag`, `invert`, `ioctl` and `set_state`.
module termios

  // disable_echo disables echoing characters as they are typed, when that Termios state is later set with termios.set_state(fd,t).
  pub fn (s Termios) disable_echo()

  // flag provides a termios flag of the correct size for the underlying C.termios structure.
  // It is only implemented for Unix like OSes.
  pub fn flag(value int) TcFlag

  // invert is a platform dependant way to bitwise NOT (~) TcFlag, as its length varies across platforms.
  // It is only implemented for Unix like OSes.
  pub fn invert(value TcFlag) TcFlag

  // ioctl is an unsafe wrapper around C.ioctl and keeps its semantic.
  // It is only implemented for Unix like OSes.
  pub fn ioctl(fd int, request u64, arg voidptr) int

  // set_state applies the flags in the `new_state` to the descriptor `fd`.
  pub fn set_state(fd int, new_state Termios) int

  // tcgetattr is an unsafe wrapper around C.termios and keeps its semantic.
  // It is only implemented for Unix like OSes
  pub fn tcgetattr(fd int, mut t Termios) int

  // tcgetattr is an unsafe wrapper around C.termios and keeps its semantic.
  // It is only implemented for Unix like OSes.
  pub fn tcgetattr(fd int, mut termios_p Termios) int

  // tcsetattr is an unsafe wrapper around C.termios and keeps its semantic.
  // It is only implemented for Unix like OSes.
  pub fn tcsetattr(fd int, optional_actions int, mut t Termios) int

  // tcsetattr is an unsafe wrapper around C.termios and keeps its semantic.
  // It is only implemented for Unix like OSes.
  pub fn tcsetattr(fd int, optional_actions int, mut termios_p Termios) int

  // Termios stores the terminal options on Linux.
  pub struct C {
  }

  // Termios represents platform dependent flags representing the terminal state.
  // Linux      https://github.com/lattera/glibc/blob/master/sysdeps/unix/sysv/linux/bits/termios.h
  // OpenBSD    https://github.com/openbsd/src/blob/master/sys/sys/termios.h
  // FreeBSD    https://web.mit.edu/freebsd/head/sys/sys/_termios.h
  // Solaris    https://github.com/omniti-labs/illumos-omnios/blob/master/usr/src/uts/common/sys/termios.h
  // DragonFly  https://gitweb.dragonflybsd.org/dragonfly.git/blob_plain/HEAD:/sys/sys/_termios.h
  // QNX        https://github.com/vocho/openqnx/blob/master/trunk/lib/c/public/termios.h
  pub struct Termios {
  pub:
    // C cc of `Termios`. Pass to `termios.set_state()` and `termios.tcgetattr()`.
    c_cc [32]Cc
    // C cc of `Termios`. Pass to `termios.set_state()` and `termios.tcgetattr()`.
    c_cc [cclen]Cc
    // C cflag of `Termios`. Pass to `termios.set_state()` and `termios.tcgetattr()`.
    c_cflag TcFlag
    // C iflag of `Termios`. Pass to `termios.set_state()` and `termios.tcgetattr()`.
    c_iflag TcFlag
    // C ispeed of `Termios`. Pass to `termios.set_state()` and `termios.tcgetattr()`.
    c_ispeed Speed
    // C lflag of `Termios`. Used by `disable_echo()`.
    c_lflag TcFlag
    // C line of `Termios`. Pass to `termios.set_state()` and `termios.tcgetattr()`.
    c_line Cc
    // C oflag of `Termios`. Pass to `termios.set_state()` and `termios.tcgetattr()`.
    c_oflag TcFlag
    // C ospeed of `Termios`. Pass to `termios.set_state()` and `termios.tcgetattr()`.
    c_ospeed Speed
    // Reserved of `Termios`. Pass to `termios.set_state()` and `termios.tcgetattr()`.
    reserved [3]u32
  }
