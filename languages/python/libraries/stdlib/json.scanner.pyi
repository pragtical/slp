"""
Import `json.scanner` to access `NUMBER_RE`, `make_scanner`.
"""

NUMBER_RE: Pattern[str]
"""
Reference `json.scanner.NUMBER_RE` by name instead of assuming a particular numeric value. Check availability with `hasattr(json.scanner, 'NUMBER_RE')` on other platforms.
"""

class make_scanner:
  """
  Use `json.scanner.make_scanner` in annotations or in `isinstance(value, json.scanner.make_scanner)` for runtime classes.
  """

  array_hook: Any
  """
  Read `value.array_hook` on a `make_scanner` instance. The annotated type is `Any`.
  """

  object_hook: Any
  """
  Read `value.object_hook` on a `make_scanner` instance. The annotated type is `Any`.
  """

  object_pairs_hook: Any
  """
  Read `value.object_pairs_hook` on a `make_scanner` instance. The annotated type is `Any`.
  """

  parse_int: Any
  """
  Read `value.parse_int` on a `make_scanner` instance. The annotated type is `Any`.
  """

  parse_constant: Any
  """
  Read `value.parse_constant` on a `make_scanner` instance. The annotated type is `Any`.
  """

  parse_float: Any
  """
  Read `value.parse_float` on a `make_scanner` instance. The annotated type is `Any`.
  """

  strict: bool
  """
  Read `value.strict` on a `make_scanner` instance. The annotated type is `bool`.
  """
