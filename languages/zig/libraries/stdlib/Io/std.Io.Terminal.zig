const std = @import("std");

/// Access `std.Io.Terminal` after `const std = @import("std");`.
pub const Terminal = struct {

  /// The `std.Io.Terminal.Color` enum in `std.Io.Terminal`.
  pub const Color = enum {

    /// Use `.black` when a `std.Io.Terminal.Color` value is expected.
    black,

    /// Use `.red` when a `std.Io.Terminal.Color` value is expected.
    red,

    /// Use `.green` when a `std.Io.Terminal.Color` value is expected.
    green,

    /// Use `.yellow` when a `std.Io.Terminal.Color` value is expected.
    yellow,

    /// Use `.blue` when a `std.Io.Terminal.Color` value is expected.
    blue,

    /// Use `.magenta` when a `std.Io.Terminal.Color` value is expected.
    magenta,

    /// Use `.cyan` when a `std.Io.Terminal.Color` value is expected.
    cyan,

    /// Use `.white` when a `std.Io.Terminal.Color` value is expected.
    white,

    /// Use `.bright_black` when a `std.Io.Terminal.Color` value is expected.
    bright_black,

    /// Use `.bright_red` when a `std.Io.Terminal.Color` value is expected.
    bright_red,

    /// Use `.bright_green` when a `std.Io.Terminal.Color` value is expected.
    bright_green,

    /// Use `.bright_yellow` when a `std.Io.Terminal.Color` value is expected.
    bright_yellow,

    /// Use `.bright_blue` when a `std.Io.Terminal.Color` value is expected.
    bright_blue,

    /// Use `.bright_magenta` when a `std.Io.Terminal.Color` value is expected.
    bright_magenta,

    /// Use `.bright_cyan` when a `std.Io.Terminal.Color` value is expected.
    bright_cyan,

    /// Use `.bright_white` when a `std.Io.Terminal.Color` value is expected.
    bright_white,

    /// Use `.dim` when a `std.Io.Terminal.Color` value is expected.
    dim,

    /// Use `.bold` when a `std.Io.Terminal.Color` value is expected.
    bold,

    /// Use `.reset` when a `std.Io.Terminal.Color` value is expected.
    reset,
  };

  /// The `std.Io.Terminal.Mode` union in `std.Io.Terminal`.
  pub const Mode = union {

    /// Use `.no_color` when a `std.Io.Terminal.Mode` value is expected.
    no_color,

    /// Use `.escape_codes` when a `std.Io.Terminal.Mode` value is expected.
    escape_codes,

    /// Use `.windows_api` when a `std.Io.Terminal.Mode` value is expected.
    windows_api,

    /// The `std.Io.Terminal.Mode.WindowsApi` struct in `std.Io.Terminal.Mode`.
    pub const WindowsApi = struct {

      /// Field of `std.Io.Terminal.Mode.WindowsApi` with type `Io`.
      io: Io,

      /// Field of `std.Io.Terminal.Mode.WindowsApi` with type `File`.
      file: File,

      /// Field of `std.Io.Terminal.Mode.WindowsApi` with type `u16`.
      reset_attributes: u16,
    };

    /// Detect suitable TTY configuration options for the given file (commonly
    /// stdout/stderr).
    ///
    /// Will attempt to enable ANSI escape code support if necessary/possible.
    ///
    /// * `NO_COLOR` indicates whether "NO_COLOR" environment variable is
    ///   present and non-empty.
    /// * `CLICOLOR_FORCE` indicates whether "CLICOLOR_FORCE" environment
    ///   variable is present and non-empty.
    pub fn detect(io: Io, file: File, NO_COLOR: bool, CLICOLOR_FORCE: bool) Io.Cancelable!Mode { unreachable; }
  };

  /// Use `std.Io.Terminal.SetColorError` from `std.Io.Terminal`. Defined as `Io.Cancelable || Io.UnexpectedError || Io.Writer.Error`.
  pub const SetColorError = Io.Cancelable || Io.UnexpectedError || Io.Writer.Error;

  /// Call `std.Io.Terminal.setColor(t: Terminal, color: Color)`. The result type is `SetColorError!void`.
  pub fn setColor(t: Terminal, color: Color) SetColorError!void { unreachable; }
};
