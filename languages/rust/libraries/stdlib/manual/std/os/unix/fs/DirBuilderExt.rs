use std::os::unix::fs::DirBuilderExt;

/// Unix-specific extensions to fs::DirBuilder.
impl DirBuilderExt {

  /// Sets the mode to create new directories with. This option defaults to 0o777.
  pub fn mode(&mut self, mode: u32) -> &mut Self { unimplemented!() }

}
