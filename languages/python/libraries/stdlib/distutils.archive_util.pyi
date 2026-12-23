"""
Removed in Python 3.12. Import `distutils.archive_util` for archive util support. Its public interface includes `make_archive`, `make_tarball` and `make_zipfile`.
"""

def make_archive(base_name: str, format: str, root_dir: StrOrBytesPath | None=None, base_dir: str | None=None, verbose: bool | Literal[0, 1]=0, dry_run: bool | Literal[0, 1]=0, owner: str | None=None, group: str | None=None) -> str:
  """
  Create an archive file (eg. zip or tar).
  """
  ...

def make_archive(base_name: StrPath, format: str, root_dir: StrOrBytesPath, base_dir: str | None=None, verbose: bool | Literal[0, 1]=0, dry_run: bool | Literal[0, 1]=0, owner: str | None=None, group: str | None=None) -> str:
  """
  Create an archive file (eg. zip or tar).
  """
  ...

def make_tarball(base_name: str, base_dir: StrPath, compress: str | None='gzip', verbose: bool | Literal[0, 1]=0, dry_run: bool | Literal[0, 1]=0, owner: str | None=None, group: str | None=None) -> str:
  """
  Create a (possibly compressed) tar file from all the files under 'base_dir'.
  """
  ...

def make_zipfile(base_name: str, base_dir: str, verbose: bool | Literal[0, 1]=0, dry_run: bool | Literal[0, 1]=0) -> str:
  """
  Create a zip file from all the files under 'base_dir'.
  """
  ...
