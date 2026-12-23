"""
Definitions of HTML general entities.
"""

name2codepoint: dict[str, int]
"""
A dictionary that maps HTML4 entity names to the Unicode code points.
"""

html5: dict[str, str]
"""
A dictionary that maps HTML5 named character references [#]_ to the equivalent Unicode character(s), e.g. `html5['gt;'] == '>'`. Note that the trailing semicolon is included in the name (e.g. `'gt;'`), however some of the names are accepted by the standard even without the semicolon: in this case the name is present with and without the `';'`. See also `html.unescape`.
"""

codepoint2name: dict[int, str]
"""
A dictionary that maps Unicode code points to HTML4 entity names.
"""

entitydefs: dict[str, str]
"""
A dictionary mapping XHTML 1.0 entity definitions to their replacement text in ISO Latin-1.
"""
