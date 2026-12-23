"""
Removed in Python 3.12. Import `distutils.extension` for extension support. Its public interface includes `Extension`.
"""

class Extension:
  """
  Just a collection of attributes that describes an extension module and everything needed to build it (hopefully in a portable way, but there are hooks that let you be as unportable as you need).
  """

  name: str
  """
  Read `value.name` on a `Extension` instance. The annotated type is `str`.
  """

  sources: list[str]
  """
  Read `value.sources` on a `Extension` instance. The annotated type is `list[str]`.
  """

  include_dirs: list[str]
  """
  Read `value.include_dirs` on a `Extension` instance. The annotated type is `list[str]`.
  """

  define_macros: list[tuple[str, str | None]]
  """
  Read `value.define_macros` on a `Extension` instance. Handle `None` before using the value.
  """

  undef_macros: list[str]
  """
  Read `value.undef_macros` on a `Extension` instance. The annotated type is `list[str]`.
  """

  library_dirs: list[str]
  """
  Read `value.library_dirs` on a `Extension` instance. The annotated type is `list[str]`.
  """

  libraries: list[str]
  """
  Read `value.libraries` on a `Extension` instance. The annotated type is `list[str]`.
  """

  runtime_library_dirs: list[str]
  """
  Read `value.runtime_library_dirs` on a `Extension` instance. The annotated type is `list[str]`.
  """

  extra_objects: list[str]
  """
  Read `value.extra_objects` on a `Extension` instance. The annotated type is `list[str]`.
  """

  extra_compile_args: list[str]
  """
  Read `value.extra_compile_args` on a `Extension` instance. The annotated type is `list[str]`.
  """

  extra_link_args: list[str]
  """
  Read `value.extra_link_args` on a `Extension` instance. The annotated type is `list[str]`.
  """

  export_symbols: list[str]
  """
  Read `value.export_symbols` on a `Extension` instance. The annotated type is `list[str]`.
  """

  swig_opts: list[str]
  """
  Read `value.swig_opts` on a `Extension` instance. The annotated type is `list[str]`.
  """

  depends: list[str]
  """
  Read `value.depends` on a `Extension` instance. The annotated type is `list[str]`.
  """

  language: str | None
  """
  Read `value.language` on a `Extension` instance. Handle `None` before using the value.
  """

  optional: bool | None
  """
  Read `value.optional` on a `Extension` instance. Handle `None` before using the value.
  """
