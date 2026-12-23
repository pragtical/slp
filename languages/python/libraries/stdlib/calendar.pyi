"""
Calendar printing functions
"""

class IllegalMonthError(ValueError, IndexError):
  """
  Inappropriate argument value (of correct type).
  """

  month: int
  """
  The invalid month number.
  """

class IllegalWeekdayError(ValueError):
  """
  Inappropriate argument value (of correct type).
  """

  weekday: int
  """
  The invalid weekday number.
  """

def isleap(year: int) -> bool:
  """
  Return True for leap years, False for non-leap years.
  """
  ...

def leapdays(y1: int, y2: int) -> int:
  """
  Return number of leap years in range [y1, y2). Assume y1 <= y2.
  """
  ...

def weekday(year: int, month: int, day: int) -> int:
  """
  Return weekday (0-6 ~ Mon-Sun) for year, month (1-12), day (1-31).
  """
  ...

def monthrange(year: int, month: int) -> tuple[int, int]:
  """
  Return weekday of first day of month (0-6 ~ Mon-Sun) and number of days (28-31) for year, month.
  """
  ...

class Calendar:
  """
  Base calendar class. This class doesn't do any formatting. It simply provides data to subclasses.
  """

  firstweekday: int
  """
  The first weekday as an integer (0--6).
  """

  def getfirstweekday(self) -> int:
    """
    Return an `int` for the current first weekday (0--6).
    """
    ...

  def setfirstweekday(self, firstweekday: int) -> None:
    """
    Set the first weekday to *firstweekday*, passed as an `int` (0--6).
    """
    ...

  def iterweekdays(self) -> Iterator[int]:
    """
    Return an iterator for one week of weekday numbers starting with the configured first one.
    """
    ...

  def itermonthdates(self, year: int, month: int) -> Iterator[datetime.date]:
    """
    Return an iterator for one month. The iterator will yield datetime.date values and will always iterate through complete weeks, so it will yield dates outside the specified month.
    """
    ...

  def itermonthdays2(self, year: int, month: int) -> Iterator[tuple[int, int]]:
    """
    Like itermonthdates(), but will yield (day number, weekday number) tuples. For days outside the specified month the day number is 0.
    """
    ...

  def itermonthdays(self, year: int, month: int) -> Iterator[int]:
    """
    Like itermonthdates(), but will yield day numbers. For days outside the specified month the day number is 0.
    """
    ...

  def monthdatescalendar(self, year: int, month: int) -> list[list[datetime.date]]:
    """
    Return a matrix (list of lists) representing a month's calendar. Each row represents a week; week entries are datetime.date values.
    """
    ...

  def monthdays2calendar(self, year: int, month: int) -> list[list[tuple[int, int]]]:
    """
    Return a matrix representing a month's calendar. Each row represents a week; week entries are (day number, weekday number) tuples. Day numbers outside this month are zero.
    """
    ...

  def monthdayscalendar(self, year: int, month: int) -> list[list[int]]:
    """
    Return a matrix representing a month's calendar. Each row represents a week; days outside this month are zero.
    """
    ...

  def yeardatescalendar(self, year: int, width: int=3) -> list[list[list[list[datetime.date]]]]:
    """
    Return the data for the specified year ready for formatting. The return value is a list of month rows. Each month row contains up to width months. Each month contains between 4 and 6 weeks and each week contains 1-7 days. Days are datetime.date objects.
    """
    ...

  def yeardays2calendar(self, year: int, width: int=3) -> list[list[list[list[tuple[int, int]]]]]:
    """
    Return the data for the specified year ready for formatting (similar to yeardatescalendar()). Entries in the week lists are (day number, weekday number) tuples. Day numbers outside this month are zero.
    """
    ...

  def yeardayscalendar(self, year: int, width: int=3) -> list[list[list[list[int]]]]:
    """
    Return the data for the specified year ready for formatting (similar to yeardatescalendar()). Entries in the week lists are day numbers. Day numbers outside this month are zero.
    """
    ...

  def itermonthdays3(self, year: int, month: int) -> Iterator[tuple[int, int, int]]:
    """
    Like itermonthdates(), but will yield (year, month, day) tuples. Can be used for dates outside of datetime.date range.
    """
    ...

  def itermonthdays4(self, year: int, month: int) -> Iterator[tuple[int, int, int, int]]:
    """
    Like itermonthdates(), but will yield (year, month, day, day_of_week) tuples. Can be used for dates outside of datetime.date range.
    """
    ...

class TextCalendar(Calendar):
  """
  Subclass of Calendar that outputs a calendar as a simple plain text similar to the UNIX program cal.
  """

  def prweek(self, theweek: Iterable[tuple[int, int]], width: int) -> None:
    """
    Print a single week (no newline).
    """
    ...

  def formatday(self, day: int, weekday: int, width: int) -> str:
    """
    Returns a formatted day.
    """
    ...

  def formatweek(self, theweek: Iterable[tuple[int, int]], width: int) -> str:
    """
    Returns a single week in a string (no newline).
    """
    ...

  def formatweekday(self, day: int, width: int) -> str:
    """
    Returns a formatted week day name.
    """
    ...

  def formatweekheader(self, width: int) -> str:
    """
    Return a header for a week.
    """
    ...

  def formatmonthname(self, theyear: int, themonth: int, width: int, withyear: bool=True) -> str:
    """
    Return a formatted month name.
    """
    ...

  def prmonth(self, theyear: int, themonth: int, w: int=0, l: int=0) -> None:
    """
    Print a month's calendar.
    """
    ...

  def formatmonth(self, theyear: int, themonth: int, w: int=0, l: int=0) -> str:
    """
    Return a month's calendar string (multi-line).
    """
    ...

  def formatyear(self, theyear: int, w: int=2, l: int=1, c: int=6, m: int=3) -> str:
    """
    Returns a year's calendar as a multi-line string.
    """
    ...

  def pryear(self, theyear: int, w: int=0, l: int=0, c: int=6, m: int=3) -> None:
    """
    Print a year's calendar.
    """
    ...

def firstweekday() -> int:
  """
  Returns the current setting for the weekday to start each week.
  """
  ...

def monthcalendar(year: int, month: int) -> list[list[int]]:
  """
  Return a matrix representing a month's calendar. Each row represents a week; days outside this month are zero.
  """
  ...

def prweek(theweek: int, width: int) -> None:
  """
  Print a single week (no newline).
  """
  ...

def week(theweek: int, width: int) -> str:
  """
  Returns a single week in a string (no newline).
  """
  ...

def weekheader(width: int) -> str:
  """
  Return a header for a week.
  """
  ...

def prmonth(theyear: int, themonth: int, w: int=0, l: int=0) -> None:
  """
  Print a month's calendar.
  """
  ...

def month(theyear: int, themonth: int, w: int=0, l: int=0) -> str:
  """
  Return a month's calendar string (multi-line).
  """
  ...

def calendar(theyear: int, w: int=2, l: int=1, c: int=6, m: int=3) -> str:
  """
  Returns a year's calendar as a multi-line string.
  """
  ...

def prcal(theyear: int, w: int=0, l: int=0, c: int=6, m: int=3) -> None:
  """
  Print a year's calendar.
  """
  ...

class HTMLCalendar(Calendar):
  """
  This calendar returns complete HTML pages.
  """

  cssclasses: ClassVar[list[str]]
  """
  Class attribute. Access it on the class with `calendar.HTMLCalendar.cssclasses`.
  """

  cssclass_noday: ClassVar[str]
  """
  The CSS class for a weekday occurring in the previous or coming month.
  """

  cssclasses_weekday_head: ClassVar[list[str]]
  """
  A list of CSS classes used for weekday names in the header row. The default is the same as `cssclasses`.
  """

  cssclass_month_head: ClassVar[str]
  """
  The month's head CSS class (used by `formatmonthname`). The default value is `"month"`.
  """

  cssclass_month: ClassVar[str]
  """
  The CSS class for the whole month's table (used by `formatmonth`). The default value is `"month"`.
  """

  cssclass_year: ClassVar[str]
  """
  The CSS class for the whole year's table of tables (used by
  """

  cssclass_year_head: ClassVar[str]
  """
  The CSS class for the table head for the whole year (used by
  """

  def formatday(self, day: int, weekday: int) -> str:
    """
    Return a day as a table cell.
    """
    ...

  def formatweek(self, theweek: int) -> str:
    """
    Return a complete week as a table row.
    """
    ...

  def formatweekday(self, day: int) -> str:
    """
    Return a weekday name as a table header.
    """
    ...

  def formatweekheader(self) -> str:
    """
    Return a header for a week as a table row.
    """
    ...

  def formatmonthname(self, theyear: int, themonth: int, withyear: bool=True) -> str:
    """
    Return a month name as a table row.
    """
    ...

  def formatmonth(self, theyear: int, themonth: int, withyear: bool=True) -> str:
    """
    Return a formatted month as a table.
    """
    ...

  def formatmonthpage(self, theyear: int, themonth: int, width: int=3, css: str | None='calendar.css', encoding: str | None=None) -> bytes:
    """
    Formatmonthpage for `HTMLCalendar`. For a `HTMLCalendar` instance, call `obj.formatmonthpage(theyear, themonth, width, css, encoding)`.
    """
    ...

  def formatyear(self, theyear: int, width: int=3) -> str:
    """
    Return a formatted year as a table of tables.
    """
    ...

  def formatyearpage(self, theyear: int, width: int=3, css: str | None='calendar.css', encoding: str | None=None) -> bytes:
    """
    Return a formatted year as a complete HTML page.
    """
    ...

class different_locale:
  """
  Represents different locale in `calendar`. Refer to it as `calendar.different_locale` in annotations and type checks.
  """

class LocaleTextCalendar(TextCalendar):
  """
  This class can be passed a locale name in the constructor and will return month and weekday names in the specified locale.
  """

class LocaleHTMLCalendar(HTMLCalendar):
  """
  This class can be passed a locale name in the constructor and will return month and weekday names in the specified locale.
  """

  def formatweekday(self, day: int) -> str:
    """
    Return a weekday name as a table header.
    """
    ...

  def formatmonthname(self, theyear: int, themonth: int, withyear: bool=True) -> str:
    """
    Return a month name as a table row.
    """
    ...

c: TextCalendar
"""
Access `calendar.c` as a `TextCalendar` value after importing `calendar`.
"""

def setfirstweekday(firstweekday: int) -> None:
  """
  Sets the weekday (`0` is Monday, `6` is Sunday) to start each week. The values `MONDAY`, `TUESDAY`, `WEDNESDAY`, `THURSDAY`,
  """
  ...

def format(cols: int, colwidth: int=20, spacing: int=6) -> str:
  """
  Prints multi-column formatting for year calendars
  """
  ...

def formatstring(cols: Iterable[str], colwidth: int=20, spacing: int=6) -> str:
  """
  Returns a string formatted from n strings, centered within n columns.
  """
  ...

def timegm(tuple: tuple[int, ...] | struct_time) -> int:
  """
  Unrelated but handy function to calculate Unix timestamp from GMT.
  """
  ...

day_name: _localized_day
"""
A sequence that represents the days of the week in the current locale, where Monday is day number 0.
"""

day_abbr: _localized_day
"""
A sequence that represents the abbreviated days of the week in the current locale, where Mon is day number 0.
"""

month_name: _localized_month
"""
A sequence that represents the months of the year in the current locale.  This follows normal convention of January being month number 1, so it has a length of 13 and `month_name[0]` is the empty string.
"""

month_abbr: _localized_month
"""
A sequence that represents the abbreviated months of the year in the current locale.  This follows normal convention of January being month number 1, so it has a length of 13 and  `month_abbr[0]` is the empty string.
"""

class Month:
  """
  Enum where members are also (and must be) ints
  """

  JANUARY: int
  """
  Declared as `JANUARY = 1`. Use the symbolic name because values can differ between platforms or releases.
  """

  FEBRUARY: int
  """
  Declared as `FEBRUARY = 2`. Use the symbolic name because values can differ between platforms or releases.
  """

  MARCH: int
  """
  Declared as `MARCH = 3`. Use the symbolic name because values can differ between platforms or releases.
  """

  APRIL: int
  """
  Declared as `APRIL = 4`. Use the symbolic name because values can differ between platforms or releases.
  """

  MAY: int
  """
  Declared as `MAY = 5`. Use the symbolic name because values can differ between platforms or releases.
  """

  JUNE: int
  """
  Declared as `JUNE = 6`. Use the symbolic name because values can differ between platforms or releases.
  """

  JULY: int
  """
  Declared as `JULY = 7`. Use the symbolic name because values can differ between platforms or releases.
  """

  AUGUST: int
  """
  Declared as `AUGUST = 8`. Use the symbolic name because values can differ between platforms or releases.
  """

  SEPTEMBER: int
  """
  Declared as `SEPTEMBER = 9`. Use the symbolic name because values can differ between platforms or releases.
  """

  OCTOBER: int
  """
  Declared as `OCTOBER = 10`. Use the symbolic name because values can differ between platforms or releases.
  """

  NOVEMBER: int
  """
  Declared as `NOVEMBER = 11`. Use the symbolic name because values can differ between platforms or releases.
  """

  DECEMBER: int
  """
  Declared as `DECEMBER = 12`. Use the symbolic name because values can differ between platforms or releases.
  """

JANUARY: Month.JANUARY
"""
Declared as `JANUARY = Month.JANUARY`. Use the symbolic name because values can differ between platforms or releases.
"""

FEBRUARY: Month.FEBRUARY
"""
Declared as `FEBRUARY = Month.FEBRUARY`. Use the symbolic name because values can differ between platforms or releases.
"""

MARCH: Month.MARCH
"""
Declared as `MARCH = Month.MARCH`. Use the symbolic name because values can differ between platforms or releases.
"""

APRIL: Month.APRIL
"""
Declared as `APRIL = Month.APRIL`. Use the symbolic name because values can differ between platforms or releases.
"""

MAY: Month.MAY
"""
Declared as `MAY = Month.MAY`. Use the symbolic name because values can differ between platforms or releases.
"""

JUNE: Month.JUNE
"""
Declared as `JUNE = Month.JUNE`. Use the symbolic name because values can differ between platforms or releases.
"""

JULY: Month.JULY
"""
Declared as `JULY = Month.JULY`. Use the symbolic name because values can differ between platforms or releases.
"""

AUGUST: Month.AUGUST
"""
Declared as `AUGUST = Month.AUGUST`. Use the symbolic name because values can differ between platforms or releases.
"""

SEPTEMBER: Month.SEPTEMBER
"""
Declared as `SEPTEMBER = Month.SEPTEMBER`. Use the symbolic name because values can differ between platforms or releases.
"""

OCTOBER: Month.OCTOBER
"""
Declared as `OCTOBER = Month.OCTOBER`. Use the symbolic name because values can differ between platforms or releases.
"""

NOVEMBER: Month.NOVEMBER
"""
Declared as `NOVEMBER = Month.NOVEMBER`. Use the symbolic name because values can differ between platforms or releases.
"""

DECEMBER: Month.DECEMBER
"""
Declared as `DECEMBER = Month.DECEMBER`. Use the symbolic name because values can differ between platforms or releases.
"""

class Day:
  """
  Enum where members are also (and must be) ints
  """

  MONDAY: int
  """
  Declared as `MONDAY = 0`. Use the symbolic name because values can differ between platforms or releases.
  """

  TUESDAY: int
  """
  Declared as `TUESDAY = 1`. Use the symbolic name because values can differ between platforms or releases.
  """

  WEDNESDAY: int
  """
  Declared as `WEDNESDAY = 2`. Use the symbolic name because values can differ between platforms or releases.
  """

  THURSDAY: int
  """
  Declared as `THURSDAY = 3`. Use the symbolic name because values can differ between platforms or releases.
  """

  FRIDAY: int
  """
  Declared as `FRIDAY = 4`. Use the symbolic name because values can differ between platforms or releases.
  """

  SATURDAY: int
  """
  Declared as `SATURDAY = 5`. Use the symbolic name because values can differ between platforms or releases.
  """

  SUNDAY: int
  """
  Declared as `SUNDAY = 6`. Use the symbolic name because values can differ between platforms or releases.
  """

MONDAY: Day.MONDAY
"""
Declared as `MONDAY = Day.MONDAY`. Use the symbolic name because values can differ between platforms or releases.
"""

TUESDAY: Day.TUESDAY
"""
Declared as `TUESDAY = Day.TUESDAY`. Use the symbolic name because values can differ between platforms or releases.
"""

WEDNESDAY: Day.WEDNESDAY
"""
Declared as `WEDNESDAY = Day.WEDNESDAY`. Use the symbolic name because values can differ between platforms or releases.
"""

THURSDAY: Day.THURSDAY
"""
Declared as `THURSDAY = Day.THURSDAY`. Use the symbolic name because values can differ between platforms or releases.
"""

FRIDAY: Day.FRIDAY
"""
Declared as `FRIDAY = Day.FRIDAY`. Use the symbolic name because values can differ between platforms or releases.
"""

SATURDAY: Day.SATURDAY
"""
Declared as `SATURDAY = Day.SATURDAY`. Use the symbolic name because values can differ between platforms or releases.
"""

SUNDAY: Day.SUNDAY
"""
Declared as `SUNDAY = Day.SUNDAY`. Use the symbolic name because values can differ between platforms or releases.
"""

MONDAY: int
"""
Declared as `MONDAY = 0`. Use the symbolic name because values can differ between platforms or releases.
"""

TUESDAY: int
"""
Declared as `TUESDAY = 1`. Use the symbolic name because values can differ between platforms or releases.
"""

WEDNESDAY: int
"""
Declared as `WEDNESDAY = 2`. Use the symbolic name because values can differ between platforms or releases.
"""

THURSDAY: int
"""
Declared as `THURSDAY = 3`. Use the symbolic name because values can differ between platforms or releases.
"""

FRIDAY: int
"""
Declared as `FRIDAY = 4`. Use the symbolic name because values can differ between platforms or releases.
"""

SATURDAY: int
"""
Declared as `SATURDAY = 5`. Use the symbolic name because values can differ between platforms or releases.
"""

SUNDAY: int
"""
Declared as `SUNDAY = 6`. Use the symbolic name because values can differ between platforms or releases.
"""

EPOCH: int
"""
Declared as `EPOCH = 1970`. Use the symbolic name because values can differ between platforms or releases.
"""

standalone_month_name: _localized_month
"""
Access `calendar.standalone_month_name` as a `_localized_month` value after importing `calendar`.
"""

standalone_month_abbr: _localized_month
"""
Access `calendar.standalone_month_abbr` as a `_localized_month` value after importing `calendar`.
"""
