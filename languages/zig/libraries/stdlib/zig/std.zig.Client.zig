const std = @import("std");

/// Access `std.zig.Client` after `const std = @import("std");`.
pub const Client = struct {

  /// The `std.zig.Client.Message` struct in `std.zig.Client`.
  pub const Message = struct {

    /// The `std.zig.Client.Message.Header` struct in `std.zig.Client.Message`.
    pub const Header = struct {

      /// Field of `std.zig.Client.Message.Header` with type `Tag`.
      tag: Tag,

      /// Size of the body only; does not include this Header.
      bytes_len: u32,
    };

    /// The `std.zig.Client.Message.Tag` enum in `std.zig.Client.Message`.
    pub const Tag = enum {

      /// Tells the compiler to shut down cleanly.
      /// No body.
      exit,

      /// Tells the compiler to detect changes in source files and update the
      /// affected output compilation artifacts.
      /// If one of the compilation artifacts is an executable that is
      /// running as a child process, the compiler will wait for it to exit
      /// before performing the update.
      /// No body.
      update,

      /// Tells the compiler to execute the executable as a child process.
      /// No body.
      run,

      /// Tells the compiler to detect changes in source files and update the
      /// affected output compilation artifacts.
      /// If one of the compilation artifacts is an executable that is
      /// running as a child process, the compiler will perform a hot code
      /// swap.
      /// No body.
      hot_update,

      /// Ask the test runner for metadata about all the unit tests that can
      /// be run. Server will respond with a `test_metadata` message.
      /// No body.
      query_test_metadata,

      /// Ask the test runner to run a particular test.
      /// The message body is a u32 test index.
      run_test,

      /// Ask the test runner to start fuzzing a set of test forever or each for a given amount of
      /// iterations. After this is sent, the only allowed message is `new_fuzz_input`.
      ///
      /// The message body is:
      /// - a u8 test limit kind (std.Build.api.fuzz.LimitKind)
      /// - a u64 value whose meaning depends on FuzzLimitKind (either a limit amount or an instance id)
      /// - a u32 number of tests followed by n elements of
      ///   - a u32 test name len.
      ///   - a test name with the above length
      start_fuzzing,

      /// The message body has the same format as in Server.
      new_fuzz_input,

      /// Body is a sequence of Arg
      args,

      /// Asks the server to run a list of steps.
      /// Body is a `BuildSteps`.
      /// This message only applies to the build system protocol.
      bsp_build_steps,
    };

    /// The `std.zig.Client.Message.Arg` enum in `std.zig.Client.Message`.
    pub const Arg = enum {

      /// Trailing:
      /// * string: [:0]u8,
      string,

      /// Trailing:
      /// * string: [:0]u8,
      prefix,

      /// Trailing:
      /// * string: [:0]u8,
      suffix,

      /// Trailing:
      /// * handle: Handle,
      input_file,

      /// Trailing:
      /// * handle: Handle,
      input_dir,

      /// Trailing:
      /// * handle: Handle,
      input_file_content,

      /// Trailing:
      /// * handle: Handle,
      output_file,

      /// Trailing:
      /// * handle: Handle,
      output_dir,
    };

    /// Trailing:
    /// * step_indices: [step_count]std.Build.Configuration.Step.Index,
    pub const BuildSteps = struct {

      /// Field of `std.zig.Client.Message.BuildSteps` with type `u32`.
      step_count: u32,

      /// Field of `std.zig.Client.Message.BuildSteps` with type `Flags`.
      flags: Flags,

      /// The `std.zig.Client.Message.BuildSteps.Flags` struct in `std.zig.Client.Message.BuildSteps`.
      pub const Flags = struct {

        /// Can only be enabled when the server declared support for file
        /// watching.
        watch: bool,

        /// Field of `std.zig.Client.Message.BuildSteps.Flags` with type `u31`. Defaults to `0`.
        reserved: u31,
      };
    };
  };

  /// Call `std.zig.Client.receiveMessage(c: *const Client)`. The result type is `Reader.Error!InMessage.Header`.
  pub fn receiveMessage(c: *const Client) Reader.Error!InMessage.Header { unreachable; }

  /// Assumes that `c.in` is a reader in `multi_reader`.
  /// Guarantees that the response body will be buffered in `c.in` on success.
  pub fn receiveMessageWithMultiReader(c: *Client, multi_reader: *Io.File.MultiReader, timeout: Io.Timeout) (Io.File.MultiReader.Error || Io.Timeout.Error)!InMessage.Header { unreachable; }

  /// Don't forget to flush!
  pub fn serveMessageHeader(c: *const Client, header: OutMessage.Header) Writer.Error!void { unreachable; }

  /// Call `std.zig.Client.serveBodylessMessage(c: *const Client, tag: OutMessage.Tag)`. The result type is `Writer.Error!void`.
  pub fn serveBodylessMessage(c: *const Client, tag: OutMessage.Tag) Writer.Error!void { unreachable; }

  /// Call `std.zig.Client.serveRunTest(c: *const Client, index: u32)`. The result type is `!void`.
  pub fn serveRunTest(c: *const Client, index: u32) !void { unreachable; }

  /// Call `std.zig.Client.serveRunFuzzTestMessage(c: *const Client, test_names: []const []const u8, kind: std.Build.abi.fuzz.LimitKind, amount_or_instance: u64)`. The result type is `!void`.
  pub fn serveRunFuzzTestMessage(c: *const Client, test_names: []const []const u8, kind: std.Build.abi.fuzz.LimitKind, amount_or_instance: u64) !void { unreachable; }

  /// Call `std.zig.Client.serveBuildSteps(c: *const Client, steps: []const Configuration.Step.Index, flags: OutMessage.BuildSteps.Flags)`. The result type is `!void`.
  pub fn serveBuildSteps(c: *const Client, steps: []const Configuration.Step.Index, flags: OutMessage.BuildSteps.Flags) !void { unreachable; }
};
