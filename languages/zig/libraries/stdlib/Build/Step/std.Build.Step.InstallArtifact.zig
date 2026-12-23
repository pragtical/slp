const std = @import("std");

/// Access `std.Build.Step.InstallArtifact` after `const std = @import("std");`.
pub const InstallArtifact = struct {

  /// Use `std.Build.Step.InstallArtifact.base_tag` from `std.Build.Step.InstallArtifact`. Defined as `.install_artifact`.
  pub const base_tag: Step.Tag = .install_artifact;

  /// The `std.Build.Step.InstallArtifact.Options` struct in `std.Build.Step.InstallArtifact`.
  pub const Options = struct {

    /// Which installation directory to put the main output file into.
    dest_dir: Dir,

    /// Field of `std.Build.Step.InstallArtifact.Options` with type `Dir`. Defaults to `.default`.
    pdb_dir: Dir,

    /// Field of `std.Build.Step.InstallArtifact.Options` with type `Dir`. Defaults to `.default`.
    compiler_rt_dyn_lib_dir: Dir,

    /// Field of `std.Build.Step.InstallArtifact.Options` with type `Dir`. Defaults to `.default`.
    h_dir: Dir,

    /// Field of `std.Build.Step.InstallArtifact.Options` with type `Dir`. Defaults to `.default`.
    implib_dir: Dir,

    /// Whether to install symlinks along with dynamic libraries.
    dylib_symlinks: ?bool,

    /// If non-null, adds additional path components relative to bin dir, and
    /// overrides the basename of the Compile step for installation purposes.
    dest_sub_path: ?[]const u8,

    /// The `std.Build.Step.InstallArtifact.Options.Dir` union in `std.Build.Step.InstallArtifact.Options`.
    pub const Dir = union {

      /// Use `.disabled` when a `std.Build.Step.InstallArtifact.Options.Dir` value is expected.
      disabled,

      /// Use `.default` when a `std.Build.Step.InstallArtifact.Options.Dir` value is expected.
      default,

      /// Use `.override` when a `std.Build.Step.InstallArtifact.Options.Dir` value is expected.
      override,
    };
  };

  /// Call `std.Build.Step.InstallArtifact.create(owner: *std.Build, artifact: *Step.Compile, options: Options)`. The result type is `*InstallArtifact`.
  pub fn create(owner: *std.Build, artifact: *Step.Compile, options: Options) *InstallArtifact { unreachable; }
};
