use std::os::darwin::fs::FileTimesExt;

/// OS-specific extensions to fs::FileTimes.
impl FileTimesExt {

  /// Set the creation time of a file.
  pub fn set_created(self, t: SystemTime) -> Self { unimplemented!() }

}
