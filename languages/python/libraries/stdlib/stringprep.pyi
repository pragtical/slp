"""
Library that exposes various tables found in the StringPrep RFC 3454.
"""

b1_set: set[int]
"""
Access `stringprep.b1_set` as a `set[int]` value after importing `stringprep`.
"""

b3_exceptions: dict[int, str]
"""
Access `stringprep.b3_exceptions` as a `dict[int, str]` value after importing `stringprep`.
"""

c22_specials: set[int]
"""
Access `stringprep.c22_specials` as a `set[int]` value after importing `stringprep`.
"""

c6_set: set[int]
"""
Access `stringprep.c6_set` as a `set[int]` value after importing `stringprep`.
"""

c7_set: set[int]
"""
Access `stringprep.c7_set` as a `set[int]` value after importing `stringprep`.
"""

c8_set: set[int]
"""
Access `stringprep.c8_set` as a `set[int]` value after importing `stringprep`.
"""

c9_set: set[int]
"""
Access `stringprep.c9_set` as a `set[int]` value after importing `stringprep`.
"""

def in_table_a1(code: str) -> bool:
  """
  Determine whether *code* is in tableA.1 (Unassigned code points in Unicode 3.2).
  """
  ...

def in_table_b1(code: str) -> bool:
  """
  Determine whether *code* is in tableB.1 (Commonly mapped to nothing).
  """
  ...

def map_table_b3(code: str) -> str:
  """
  Return the mapped value for *code* according to tableB.3 (Mapping for case-folding used with no normalization).
  """
  ...

def map_table_b2(a: str) -> str:
  """
  Return the mapped value for *code* according to tableB.2 (Mapping for case-folding used with NFKC).
  """
  ...

def in_table_c11(code: str) -> bool:
  """
  Determine whether *code* is in tableC.1.1  (ASCII space characters).
  """
  ...

def in_table_c12(code: str) -> bool:
  """
  Determine whether *code* is in tableC.1.2  (Non-ASCII space characters).
  """
  ...

def in_table_c11_c12(code: str) -> bool:
  """
  Determine whether *code* is in tableC.1  (Space characters, union of C.1.1 and C.1.2).
  """
  ...

def in_table_c21(code: str) -> bool:
  """
  Determine whether *code* is in tableC.2.1  (ASCII control characters).
  """
  ...

def in_table_c22(code: str) -> bool:
  """
  Determine whether *code* is in tableC.2.2  (Non-ASCII control characters).
  """
  ...

def in_table_c21_c22(code: str) -> bool:
  """
  Determine whether *code* is in tableC.2  (Control characters, union of C.2.1 and C.2.2).
  """
  ...

def in_table_c3(code: str) -> bool:
  """
  Determine whether *code* is in tableC.3  (Private use).
  """
  ...

def in_table_c4(code: str) -> bool:
  """
  Determine whether *code* is in tableC.4  (Non-character code points).
  """
  ...

def in_table_c5(code: str) -> bool:
  """
  Determine whether *code* is in tableC.5  (Surrogate codes).
  """
  ...

def in_table_c6(code: str) -> bool:
  """
  Determine whether *code* is in tableC.6  (Inappropriate for plain text).
  """
  ...

def in_table_c7(code: str) -> bool:
  """
  Determine whether *code* is in tableC.7  (Inappropriate for canonical representation).
  """
  ...

def in_table_c8(code: str) -> bool:
  """
  Determine whether *code* is in tableC.8  (Change display properties or are deprecated).
  """
  ...

def in_table_c9(code: str) -> bool:
  """
  Determine whether *code* is in tableC.9  (Tagging characters).
  """
  ...

def in_table_d1(code: str) -> bool:
  """
  Determine whether *code* is in tableD.1  (Characters with bidirectional property "R" or "AL").
  """
  ...

def in_table_d2(code: str) -> bool:
  """
  Determine whether *code* is in tableD.2  (Characters with bidirectional property "L").
  """
  ...
