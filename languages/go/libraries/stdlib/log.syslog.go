// Package syslog provides a simple interface to the system log service.
package syslog // import "log/syslog"

// The Priority is a combination of the syslog facility and severity. For example, [LOG_ALERT] | [LOG_FTP] sends an alert severity message from the FTP facility. The default severity is [LOG_EMERG]; the default facility is [LOG_KERN].
type Priority struct{}

// From /usr/include/sys/syslog.h. These are the same on Linux, BSD, and OS X.
const LOG_EMERG Priority

// Value `1` of type `Priority`. Compare against `syslog.LOG_ALERT`.
const LOG_ALERT Priority

// Value `2` of type `Priority`. Compare against `syslog.LOG_CRIT`.
const LOG_CRIT Priority

// Value `3` of type `Priority`. Compare against `syslog.LOG_ERR`.
const LOG_ERR Priority

// Value `4` of type `Priority`. Compare against `syslog.LOG_WARNING`.
const LOG_WARNING Priority

// Value `5` of type `Priority`. Compare against `syslog.LOG_NOTICE`.
const LOG_NOTICE Priority

// Value `6` of type `Priority`. Compare against `syslog.LOG_INFO`.
const LOG_INFO Priority

// Value `7` of type `Priority`. Compare against `syslog.LOG_DEBUG`.
const LOG_DEBUG Priority

// From /usr/include/sys/syslog.h. These are the same up to LOG_FTP on Linux, BSD, and OS X.
const LOG_KERN Priority

// Value `1 << 3` of type `Priority`. Compare against `syslog.LOG_USER`.
const LOG_USER Priority

// Value `2 << 3` of type `Priority`. Compare against `syslog.LOG_MAIL`.
const LOG_MAIL Priority

// Value `3 << 3` of type `Priority`. Compare against `syslog.LOG_DAEMON`.
const LOG_DAEMON Priority

// Value `4 << 3` of type `Priority`. Compare against `syslog.LOG_AUTH`.
const LOG_AUTH Priority

// Value `5 << 3` of type `Priority`. Compare against `syslog.LOG_SYSLOG`.
const LOG_SYSLOG Priority

// Value `6 << 3` of type `Priority`. Compare against `syslog.LOG_LPR`.
const LOG_LPR Priority

// Value `7 << 3` of type `Priority`. Compare against `syslog.LOG_NEWS`.
const LOG_NEWS Priority

// Value `8 << 3` of type `Priority`. Compare against `syslog.LOG_UUCP`.
const LOG_UUCP Priority

// Value `9 << 3` of type `Priority`. Compare against `syslog.LOG_CRON`.
const LOG_CRON Priority

// Value `10 << 3` of type `Priority`. Compare against `syslog.LOG_AUTHPRIV`.
const LOG_AUTHPRIV Priority

// Value `11 << 3` of type `Priority`. Compare against `syslog.LOG_FTP`.
const LOG_FTP Priority

// Value `16 << 3` of type `Priority`. Compare against `syslog.LOG_LOCAL0`.
const LOG_LOCAL0 Priority

// Value `17 << 3` of type `Priority`. Compare against `syslog.LOG_LOCAL1`.
const LOG_LOCAL1 Priority

// Value `18 << 3` of type `Priority`. Compare against `syslog.LOG_LOCAL2`.
const LOG_LOCAL2 Priority

// Value `19 << 3` of type `Priority`. Compare against `syslog.LOG_LOCAL3`.
const LOG_LOCAL3 Priority

// Value `20 << 3` of type `Priority`. Compare against `syslog.LOG_LOCAL4`.
const LOG_LOCAL4 Priority

// Value `21 << 3` of type `Priority`. Compare against `syslog.LOG_LOCAL5`.
const LOG_LOCAL5 Priority

// Value `22 << 3` of type `Priority`. Compare against `syslog.LOG_LOCAL6`.
const LOG_LOCAL6 Priority

// Value `23 << 3` of type `Priority`. Compare against `syslog.LOG_LOCAL7`.
const LOG_LOCAL7 Priority

// A Writer is a connection to a syslog server.
type Writer struct{}

  // Write sends a log message to the syslog daemon.
  func (v Writer) Write(b []byte) (int, error)

  // Close closes a connection to the syslog daemon.
  func (v Writer) Close() error

  // Emerg logs a message with severity [LOG_EMERG], ignoring the severity passed to New.
  func (v Writer) Emerg(m string) error

  // Alert logs a message with severity [LOG_ALERT], ignoring the severity passed to New.
  func (v Writer) Alert(m string) error

  // Crit logs a message with severity [LOG_CRIT], ignoring the severity passed to New.
  func (v Writer) Crit(m string) error

  // Err logs a message with severity [LOG_ERR], ignoring the severity passed to New.
  func (v Writer) Err(m string) error

  // Warning logs a message with severity [LOG_WARNING], ignoring the severity passed to New.
  func (v Writer) Warning(m string) error

  // Notice logs a message with severity [LOG_NOTICE], ignoring the severity passed to New.
  func (v Writer) Notice(m string) error

  // Info logs a message with severity [LOG_INFO], ignoring the severity passed to New.
  func (v Writer) Info(m string) error

  // Debug logs a message with severity [LOG_DEBUG], ignoring the severity passed to New.
  func (v Writer) Debug(m string) error

// New establishes a new connection to the system log daemon. Each write to the returned writer sends a log message with the given priority (a combination of the syslog facility and severity) and prefix tag. If tag is empty, the [os.Args][0] is used.
func New(priority Priority, tag string) (*Writer, error)

// Dial establishes a connection to a log daemon by connecting to address raddr on the specified network. Each write to the returned writer sends a log message with the facility and severity (from priority) and tag. If tag is empty, the [os.Args][0] is used. If network is empty, Dial will connect to the local syslog server. Otherwise, see the documentation for net.Dial for valid values of network and raddr.
func Dial(network, raddr string, priority Priority, tag string) (*Writer, error)

// NewLogger creates a [log.Logger] whose output is written to the system log service with the specified priority, a combination of the syslog facility and severity. The logFlag argument is the flag set passed through to [log.New] to create the Logger.
func NewLogger(p Priority, logFlag int) (*log.Logger, error)
