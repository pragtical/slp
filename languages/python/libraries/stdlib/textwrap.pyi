"""
Text wrapping and filling.
"""

class TextWrapper:
  """
  Object for wrapping/filling text. The public interface consists of the wrap() and fill() methods; the other methods are just there for subclasses to override in order to tweak the default behaviour. If you want to completely replace the main wrapping algorithm, you'll probably have to override _wrap_chunks().
  """

  width: int
  """
  (default: `70`) The maximum length of wrapped lines.  As long as there are no individual words in the input text longer than `width`,
  """

  initial_indent: str
  """
  (default: `''`) String that will be prepended to the first line of wrapped output.  Counts towards the length of the first line.  The empty string is not indented.
  """

  subsequent_indent: str
  """
  (default: `''`) String that will be prepended to all lines of wrapped output except the first.  Counts towards the length of each line except the first.
  """

  expand_tabs: bool
  """
  (default: `True`) If true, then all tab characters in *text* will be expanded to spaces using the `str.expandtabs` method of *text*.
  """

  replace_whitespace: bool
  """
  Read `value.replace_whitespace` on a `TextWrapper` instance. The annotated type is `bool`.
  """

  fix_sentence_endings: bool
  """
  (default: `False`) If true, `TextWrapper` attempts to detect sentence endings and ensure that sentences are always separated by exactly two spaces.  This is generally desired for text in a monospaced font. However, the sentence detection algorithm is imperfect: it assumes that a sentence ending consists of a lowercase letter followed by one of `'.'`, `'!'`, or `'?'`, possibly followed by one of `'"'` or `"'"`, followed by a space.
  """

  drop_whitespace: bool
  """
  (default: `True`) If true, whitespace at the beginning and ending of every line (after wrapping but before indenting) is dropped. Whitespace at the beginning of the paragraph, however, is not dropped if non-whitespace follows it.  If whitespace being dropped takes up an entire line, the whole line is dropped.
  """

  break_long_words: bool
  """
  (default: `True`) If true, then words longer than `width` will be broken in order to ensure that no lines are longer than `width`.  If it is false, long words will not be broken, and some lines may be longer than `width`.  (Long words will be put on a line by themselves, in order to minimize the amount by which `width` is exceeded.)
  """

  break_on_hyphens: bool
  """
  (default: `True`) If true, wrapping will occur preferably on whitespaces and right after hyphens in compound words, as it is customary in English. If false, only whitespaces will be considered as potentially good places for line breaks, but you need to set `break_long_words` to false if you want truly insecable words.  Default behaviour in previous versions was to always allow breaking hyphenated words.
  """

  tabsize: int
  """
  (default: `8`) If `expand_tabs` is true, then all tab characters in *text* will be expanded to zero or more spaces, depending on the current column and the given tab size.
  """

  max_lines: int | None
  """
  (default: `None`) If not `None`, then the output will contain at most *max_lines* lines, with *placeholder* appearing at the end of the output.
  """

  placeholder: str
  """
  (default: `' [...]'`) String that will appear at the end of the output text if it has been truncated.
  """

  sentence_end_re: Pattern[str]
  """
  Read `value.sentence_end_re` on a `TextWrapper` instance. The annotated type is `Pattern[str]`.
  """

  wordsep_re: Pattern[str]
  """
  Read `value.wordsep_re` on a `TextWrapper` instance. The annotated type is `Pattern[str]`.
  """

  wordsep_simple_re: Pattern[str]
  """
  Read `value.wordsep_simple_re` on a `TextWrapper` instance. The annotated type is `Pattern[str]`.
  """

  whitespace_trans: str
  """
  Read `value.whitespace_trans` on a `TextWrapper` instance. The annotated type is `str`.
  """

  unicode_whitespace_trans: dict[int, int]
  """
  Read `value.unicode_whitespace_trans` on a `TextWrapper` instance. The annotated type is `dict[int, int]`.
  """

  uspace: int
  """
  Read `value.uspace` on a `TextWrapper` instance. The annotated type is `int`.
  """

  x: str
  """
  Read `value.x` on a `TextWrapper` instance. The annotated type is `str`.
  """

  def wrap(self, text: str) -> list[str]:
    """
    Reformat the single paragraph in 'text' so it fits in lines of no more than 'self.width' columns, and return a list of wrapped lines. Tabs in 'text' are expanded with string.expandtabs(), and all other whitespace characters (including newline) are converted to space.
    """
    ...

  def fill(self, text: str) -> str:
    """
    Reformat the single paragraph in 'text' to fit in lines of no more than 'self.width' columns, and return a new string containing the entire wrapped paragraph.
    """
    ...

def wrap(text: str, width: int=70, *, initial_indent: str='', subsequent_indent: str='', expand_tabs: bool=True, tabsize: int=8, replace_whitespace: bool=True, fix_sentence_endings: bool=False, break_long_words: bool=True, break_on_hyphens: bool=True, drop_whitespace: bool=True, max_lines: int | None=None, placeholder: str=' [...]') -> list[str]:
  """
  Wrap a single paragraph of text, returning a list of wrapped lines.
  """
  ...

def fill(text: str, width: int=70, *, initial_indent: str='', subsequent_indent: str='', expand_tabs: bool=True, tabsize: int=8, replace_whitespace: bool=True, fix_sentence_endings: bool=False, break_long_words: bool=True, break_on_hyphens: bool=True, drop_whitespace: bool=True, max_lines: int | None=None, placeholder: str=' [...]') -> str:
  """
  Fill a single paragraph of text, returning a new string.
  """
  ...

def shorten(text: str, width: int, *, initial_indent: str='', subsequent_indent: str='', expand_tabs: bool=True, tabsize: int=8, replace_whitespace: bool=True, fix_sentence_endings: bool=False, break_long_words: bool=True, break_on_hyphens: bool=True, drop_whitespace: bool=True, placeholder: str=' [...]') -> str:
  """
  Collapse and truncate the given text to fit in the given width.
  """
  ...

def dedent(text: str) -> str:
  """
  Remove any common leading whitespace from every line in `text`.
  """
  ...

def indent(text: str, prefix: str, predicate: Callable[[str], bool] | None=None) -> str:
  """
  Adds 'prefix' to the beginning of selected lines in 'text'.
  """
  ...
