import io.tty

/**
 * class TTY is an interface to TTY terminals this class contains definitions
 * to control TTY terminals
 */
class TTY {

  /**
   * TTY attribute for input flags.
   *
   * @type int
   * @static
   */
  static var TTY_IFLAG

  /**
   * TTY attribute for output flags.
   *
   * @type int
   * @static
   */
  static var TTY_OFLAG

  /**
   * TTY attribute for control flags.
   *
   * @type int
   * @static
   */
  static var TTY_CFLAG

  /**
   * TTY attribute for local flags.
   *
   * @type int
   * @static
   */
  static var TTY_LFLAG

  /**
   * TTY attribute for input speed.
   *
   * @type int
   * @static
   */
  static var TTY_ISPEED

  /**
   * TTY attribute for output speed.
   *
   * @type int
   * @static
   */
  static var TTY_OSPEED

  /**
   * Ignore BREAK condition.
   *
   * @type int
   * @static
   */
  static var IGNBRK

  /**
   * Map BREAK to SIGINTR.
   *
   * @type int
   * @static
   */
  static var BRKINT

  /**
   * Ignore (discard) parity errors.
   *
   * @type int
   * @static
   */
  static var IGNPAR

  /**
   * Mark parity and framing errors.
   *
   * @type int
   * @static
   */
  static var PARMRK

  /**
   * Enable checking of parity errors.
   *
   * @type int
   * @static
   */
  static var INPCK

  /**
   * Strip 8th bit off chars.
   *
   * @type int
   * @static
   */
  static var ISTRIP

  /**
   * Map NL into CR.
   *
   * @type int
   * @static
   */
  static var INLCR

  /**
   * Ignore CR.
   *
   * @type int
   * @static
   */
  static var IGNCR

  /**
   * Map CR to NL (ala CRMOD).
   *
   * @type int
   * @static
   */
  static var ICRNL

  /**
   * Enable output flow control.
   *
   * @type int
   * @static
   */
  static var IXON

  /**
   * Enable input flow control.
   *
   * @type int
   * @static
   */
  static var IXOFF

  /**
   * Any char will restart after stop.
   *
   * @type int
   * @static
   */
  static var IXANY

  /**
   * Maintain state for UTF-8 VERASE.
   *
   * @type int
   * @static
   */
  static var IUTF8

  /**
   * Enable following output processing.
   *
   * @type int
   * @static
   */
  static var OPOST

  /**
   * Map NL to CR-NL (ala CRMOD).
   *
   * @type int
   * @static
   */
  static var ONLCR

  /**
   * Character size mask .
   *
   * @type int
   * @static
   */
  static var CSIZE

  /**
   * 5 bits (pseudo).
   *
   * @type int
   * @static
   */
  static var CS5

  /**
   * 6 bits.
   *
   * @type int
   * @static
   */
  static var CS6

  /**
   * 7 bits.
   *
   * @type int
   * @static
   */
  static var CS7

  /**
   * 8 bits.
   *
   * @type int
   * @static
   */
  static var CS8

  /**
   * Send 2 stop bits.
   *
   * @type int
   * @static
   */
  static var CSTOPB

  /**
   * Enable receiver.
   *
   * @type int
   * @static
   */
  static var CREAD

  /**
   * Parity enable.
   *
   * @type int
   * @static
   */
  static var PARENB

  /**
   * Odd parity, else even.
   *
   * @type int
   * @static
   */
  static var PARODD

  /**
   * Hang up on last close.
   *
   * @type int
   * @static
   */
  static var HUPCL

  /**
   * Ignore modem status lines.
   *
   * @type int
   * @static
   */
  static var CLOCAL

  /**
   * Visually erase chars.
   *
   * @type int
   * @static
   */
  static var ECHOE

  /**
   * Echo NL after line kill
   * @static
   */
  static var ECHOK

  /**
   * Enable echoing.
   *
   * @type int
   * @static
   */
  static var ECHO

  /**
   * Echo NL even if ECHO is off.
   *
   * @type int
   * @static
   */
  static var ECHONL

  /**
   * Enable signals INTR, QUIT, [D]SUSP.
   *
   * @type int
   * @static
   */
  static var ISIG

  /**
   * Canonicalize input lines.
   *
   * @type int
   * @static
   */
  static var ICANON

  /**
   * Enable DISCARD and LNEXT.
   *
   * @type int
   * @static
   */
  static var IEXTEN

  /**
   * Stop background jobs from output.
   *
   * @type int
   * @static
   */
  static var TOSTOP

  /**
   * Don't flush after interrupt.
   *
   * @type int
   * @static
   */
  static var NOFLSH

  /**
   * Make change immediate.
   *
   * @type int
   * @static
   */
  static var TCSANOW

  /**
   * Drain output, then change.
   *
   * @type int
   * @static
   */
  static var TCSADRAIN

  /**
   * Drain output, flush input.
   *
   * @type int
   * @static
   */
  static var TCSAFLUSH

  /**
   * ICANON.
   *
   * @type int
   * @static
   */
  static var VEOF

  /**
   * ICANON.
   *
   * @type int
   * @static
   */
  static var VEOL

  /**
   * ICANON.
   *
   * @type int
   * @static
   */
  static var VERASE

  /**
   * ICANON.
   *
   * @type int
   * @static
   */
  static var VKILL

  /**
   * ISIG.
   *
   * @type int
   * @static
   */
  static var VINTR

  /**
   * ISIG.
   *
   * @type int
   * @static
   */
  static var VQUIT

  /**
   * ISIG.
   *
   * @type int
   * @static
   */
  static var VSUSP

  /**
   * IXON, IXOFF.
   *
   * @type int
   * @static
   */
  static var VSTART

  /**
   * IXON, IXOFF.
   *
   * @type int
   * @static
   */
  static var VSTOP

  /**
   * !ICANON.
   *
   * @type int
   * @static
   */
  static var VMIN

  /**
   * !ICANON.
   *
   * @type int
   * @static
   */
  static var VTIME

  /**
   * TTY(std: file)
   *
   * @note _file_ must be one of stdout and stderr
   * @param file std
   * @constructor
   */
  TTY(std) {}

  /**
   * Returns the attribute of the current tty session
   * The returned attributes is a dict containing the TTY_ flags
   *
   * @returns dict
   */
  get_attr() {}

  /**
   * sets the attributes of the current tty session
   *
   * >  __NOTE__:
   * > - _option_ must be one ot the TCSA options above (see their description above)
   * > - _attrs_ must be a dictionary of the TTY_ flags listed above
   * > - one can safely omit any of the TTY_ flags listed above and Blade will
   * >   fill in the default values as it exists.
   * > - This flags will be merged and not overwritten
   * @param number option
   * @param dict attr
   * @returns bool
   */
  set_attr(option, attrs) {}

  /**
   * Sets the current tty to raw mode.
   *
   * @returns bool
   */
  set_raw() {}

  /**
   * Disables the raw mode flags on the current tty.
   *
   * @returns bool
   */
  exit_raw() {}

  /**
   * Returns the size of the current TTY device as a dictionary of cols and rows.
   *
   * - `cols`: The number of text columns that can fit into the TTY device.
   * - `rows`: The number of text rows that can fit into the TTY device.
   *
   * @returns dict
   */
  get_size() {}

  /**
   * Flushes the standard output and standard error interface
   */
  flush() {}

}
