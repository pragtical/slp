"""
Specific date/time and related types.
"""

MINYEAR: int
"""
Declared as `MINYEAR = 1`. Use the symbolic name because values can differ between platforms or releases.
"""

MAXYEAR: int
"""
Declared as `MAXYEAR = 9999`. Use the symbolic name because values can differ between platforms or releases.
"""

class tzinfo:
  """
  Abstract base class for time zone info objects.
  """

  def tzname(self, dt: datetime | None, /) -> str | None:
    """
    datetime -> string name of time zone.
    """
    ...

  def utcoffset(self, dt: datetime | None, /) -> timedelta | None:
    """
    datetime -> timedelta showing offset from UTC, negative values indicating West of UTC
    """
    ...

  def dst(self, dt: datetime | None, /) -> timedelta | None:
    """
    datetime -> DST offset as timedelta positive east of UTC.
    """
    ...

  def fromutc(self, dt: datetime, /) -> datetime:
    """
    datetime in UTC -> datetime in local time.
    """
    ...

class timezone(tzinfo):
  """
  Fixed offset from UTC implementation of tzinfo.
  """

  utc: ClassVar[timezone]
  """
  The UTC time zone, `timezone(timedelta(0))`.
  """

  min: ClassVar[timezone]
  """
  Class attribute. Access it on the class with `datetime.timezone.min`.
  """

  max: ClassVar[timezone]
  """
  Class attribute. Access it on the class with `datetime.timezone.max`.
  """

  def tzname(self, dt: datetime | None, /) -> str:
    """
    If name is specified when timezone is created, returns the name. Otherwise returns offset as 'UTC(+|-)HH:MM'.
    """
    ...

  def utcoffset(self, dt: datetime | None, /) -> timedelta:
    """
    Return fixed offset.
    """
    ...

  def dst(self, dt: datetime | None, /) -> None:
    """
    Return None.
    """
    ...

UTC: timezone
"""
Alias for the UTC time zone singleton `datetime.timezone.utc`.
"""

class date:
  """
  date(year, month, day) --> date object
  """

  min: ClassVar[date]
  """
  The earliest representable date, `date(MINYEAR, 1, 1)`.
  """

  max: ClassVar[date]
  """
  The latest representable date, `date(MAXYEAR, 12, 31)`.
  """

  resolution: ClassVar[timedelta]
  """
  The smallest possible difference between non-equal date objects, `timedelta(days=1)`.
  """

  def fromtimestamp(self, timestamp: float, /) -> date:
    """
    Create a date from a POSIX timestamp.
    """
    ...

  def today(self) -> date:
    """
    Current date or datetime: same as self.__class__.fromtimestamp(time.time()).
    """
    ...

  def fromordinal(self, n: int, /) -> date:
    """
    int -> date corresponding to a proleptic Gregorian ordinal.
    """
    ...

  def fromisoformat(self, string: str, /) -> date:
    """
    str -> Construct a date from a string in ISO 8601 format.
    """
    ...

  def fromisoformat(self, date_string: str, /) -> date:
    """
    str -> Construct a date from a string in ISO 8601 format.
    """
    ...

  def fromisocalendar(self, year: int, week: int, day: int) -> date:
    """
    int, int, int -> Construct a date from the ISO year, week number and weekday.
    """
    ...

  year: int
  """
  Between `MINYEAR` and `MAXYEAR` inclusive.
  """

  month: int
  """
  Between 1 and 12 inclusive.
  """

  day: int
  """
  Between 1 and the number of days in the given month of the given year.
  """

  def ctime(self) -> str:
    """
    Return ctime() style string.
    """
    ...

  def strptime(self, string: str, format: str, /) -> date:
    """
    string, format -> new date parsed from a string (like time.strptime()).
    """
    ...

  def strptime(self, date_string: str, format: str, /) -> date:
    """
    string, format -> new date parsed from a string (like time.strptime()).
    """
    ...

  def strftime(self, format: str) -> str:
    """
    format -> strftime() style string.
    """
    ...

  def strftime(self, format: str, /) -> str:
    """
    format -> strftime() style string.
    """
    ...

  def isoformat(self) -> str:
    """
    Return string in ISO 8601 format, YYYY-MM-DD.
    """
    ...

  def timetuple(self) -> struct_time:
    """
    Return time tuple, compatible with time.localtime().
    """
    ...

  def toordinal(self) -> int:
    """
    Return proleptic Gregorian ordinal. January 1 of year 1 is day 1.
    """
    ...

  def replace(self, year: SupportsIndex=..., month: SupportsIndex=..., day: SupportsIndex=...) -> date:
    """
    Return date with new specified fields.
    """
    ...

  def weekday(self) -> int:
    """
    Return the day of the week represented by the date. Monday == 0 ... Sunday == 6
    """
    ...

  def isoweekday(self) -> int:
    """
    Return the day of the week represented by the date. Monday == 1 ... Sunday == 7
    """
    ...

  def isocalendar(self) -> _IsoCalendarDate:
    """
    Return a named tuple containing ISO year, week number, and weekday.
    """
    ...

class time:
  """
  All arguments are optional. tzinfo may be None, or an instance of a tzinfo subclass. The remaining arguments may be ints.
  """

  min: ClassVar[time]
  """
  The earliest representable `.time`, `time(0, 0, 0, 0)`.
  """

  max: ClassVar[time]
  """
  The latest representable `.time`, `time(23, 59, 59, 999999)`.
  """

  resolution: ClassVar[timedelta]
  """
  The smallest possible difference between non-equal `.time` objects, `timedelta(microseconds=1)`, although note that arithmetic on
  """

  hour: int
  """
  In `range(24)`.
  """

  minute: int
  """
  In `range(60)`.
  """

  second: int
  """
  In `range(60)`.
  """

  microsecond: int
  """
  In `range(1000000)`.
  """

  tzinfo: _TzInfo | None
  """
  The object passed as the tzinfo argument to the `.time` constructor, or `None` if none was passed.
  """

  fold: int
  """
  In `[0, 1]`. Used to disambiguate wall times during a repeated interval. (A repeated interval occurs when clocks are rolled back at the end of daylight saving time or when the UTC offset for the current zone is decreased for political reasons.) The values 0 and 1 represent, respectively, the earlier and later of the two moments with the same wall time representation.
  """

  def isoformat(self, timespec: str='auto') -> str:
    """
    Return string in ISO 8601 format, [HH[:MM[:SS[.mmm[uuu]]]]][+HH:MM].
    """
    ...

  def fromisoformat(self, string: str, /) -> time:
    """
    string -> time from a string in ISO 8601 format
    """
    ...

  def fromisoformat(self, time_string: str, /) -> time:
    """
    string -> time from a string in ISO 8601 format
    """
    ...

  def strptime(self, string: str, format: str, /) -> time:
    """
    string, format -> new time parsed from a string (like time.strptime()).
    """
    ...

  def strptime(self, date_string: str, format: str, /) -> time:
    """
    string, format -> new time parsed from a string (like time.strptime()).
    """
    ...

  def strftime(self, format: str) -> str:
    """
    format -> strftime() style string.
    """
    ...

  def strftime(self, format: str, /) -> str:
    """
    format -> strftime() style string.
    """
    ...

  def utcoffset(self) -> timedelta | None:
    """
    Return self.tzinfo.utcoffset(self).
    """
    ...

  def tzname(self) -> str | None:
    """
    Return self.tzinfo.tzname(self).
    """
    ...

  def dst(self) -> timedelta | None:
    """
    Return self.tzinfo.dst(self).
    """
    ...

  def replace(self, hour: SupportsIndex=..., minute: SupportsIndex=..., second: SupportsIndex=..., microsecond: SupportsIndex=..., tzinfo: _TzInfo | None=..., *, fold: int=...) -> time:
    """
    Return time with new specified fields.
    """
    ...

class timedelta:
  """
  Difference between two datetime values.
  """

  min: ClassVar[timedelta]
  """
  The most negative `timedelta` object, `timedelta(-999999999)`.
  """

  max: ClassVar[timedelta]
  """
  The most positive `timedelta` object, `timedelta(days=999999999, hours=23, minutes=59, seconds=59, microseconds=999999)`.
  """

  resolution: ClassVar[timedelta]
  """
  The smallest possible difference between non-equal `timedelta` objects, `timedelta(microseconds=1)`.
  """

  days: int
  """
  Number of days.
  """

  seconds: int
  """
  Number of seconds (>= 0 and less than 1 day).
  """

  microseconds: int
  """
  Number of microseconds (>= 0 and less than 1 second).
  """

  def total_seconds(self) -> float:
    """
    Total seconds in the duration.
    """
    ...

class datetime(date):
  """
  The year, month and day arguments are required. tzinfo may be None, or an instance of a tzinfo subclass. The remaining arguments may be ints.
  """

  min: ClassVar[datetime]
  """
  Class attribute. Access it on the class with `datetime.datetime.min`.
  """

  max: ClassVar[datetime]
  """
  Class attribute. Access it on the class with `datetime.datetime.max`.
  """

  hour: int
  """
  Hour exposed by `datetime`. Read it from the instance as `obj.hour`.
  """

  minute: int
  """
  Minute exposed by `datetime`. Read it from the instance as `obj.minute`.
  """

  second: int
  """
  Second exposed by `datetime`. Read it from the instance as `obj.second`.
  """

  microsecond: int
  """
  Microsecond exposed by `datetime`. Read it from the instance as `obj.microsecond`.
  """

  tzinfo: _TzInfo | None
  """
  timezone info object
  """

  fold: int
  """
  Returns `self._fold`.
  """

  def fromtimestamp(self, timestamp: float, tz: _TzInfo | None=None) -> datetime:
    """
    timestamp[, tz] -> tz's local time from POSIX timestamp.
    """
    ...

  def fromtimestamp(self, timestamp: float, /, tz: _TzInfo | None=None) -> datetime:
    """
    timestamp[, tz] -> tz's local time from POSIX timestamp.
    """
    ...

  def utcfromtimestamp(self, t: float, /) -> datetime:
    """
    Construct a naive UTC datetime from a POSIX timestamp.
    """
    ...

  def now(self, tz: _TzInfo | None=None) -> datetime:
    """
    Returns new datetime object representing current time local to tz.
    """
    ...

  def utcnow(self) -> datetime:
    """
    Return a new datetime representing UTC day and time.
    """
    ...

  def combine(self, date: _Date, time: _Time, tzinfo: _TzInfo | None=...) -> datetime:
    """
    Construct a datetime from a given date and a given time.
    """
    ...

  def fromisoformat(self, string: str, /) -> datetime:
    """
    string -> datetime from a string in most ISO 8601 formats
    """
    ...

  def timestamp(self) -> float:
    """
    Return POSIX timestamp as float.
    """
    ...

  def utctimetuple(self) -> struct_time:
    """
    Return UTC time tuple, compatible with time.localtime().
    """
    ...

  def date(self) -> _Date:
    """
    Return date object with same year, month and day.
    """
    ...

  def time(self) -> _Time:
    """
    Return time object with same time but with tzinfo=None.
    """
    ...

  def timetz(self) -> _Time:
    """
    Return time object with same time and tzinfo.
    """
    ...

  def replace(self, year: SupportsIndex=..., month: SupportsIndex=..., day: SupportsIndex=..., hour: SupportsIndex=..., minute: SupportsIndex=..., second: SupportsIndex=..., microsecond: SupportsIndex=..., tzinfo: _TzInfo | None=..., *, fold: int=...) -> datetime:
    """
    Return datetime with new specified fields.
    """
    ...

  def astimezone(self, tz: _TzInfo | None=None) -> datetime:
    """
    tz -> convert to local time in new timezone tz
    """
    ...

  def isoformat(self, sep: str='T', timespec: str='auto') -> str:
    """
    [sep] -> string in ISO 8601 format, YYYY-MM-DDT[HH[:MM[:SS[.mmm[uuu]]]]][+HH:MM]. sep is used to separate the year from the time, and defaults to 'T'. The optional argument timespec specifies the number of additional terms of the time to include. Valid options are 'auto', 'hours', 'minutes', 'seconds', 'milliseconds' and 'microseconds'.
    """
    ...

  def strptime(self, string: str, format: str, /) -> datetime:
    """
    string, format -> new datetime parsed from a string (like time.strptime()).
    """
    ...

  def strptime(self, date_string: str, format: str, /) -> datetime:
    """
    string, format -> new datetime parsed from a string (like time.strptime()).
    """
    ...

  def utcoffset(self) -> timedelta | None:
    """
    Return self.tzinfo.utcoffset(self).
    """
    ...

  def tzname(self) -> str | None:
    """
    Return self.tzinfo.tzname(self).
    """
    ...

  def dst(self) -> timedelta | None:
    """
    Return self.tzinfo.dst(self).
    """
    ...

datetime_CAPI: CapsuleType
"""
Access `datetime.datetime_CAPI` as a `CapsuleType` value after importing `datetime`.
"""
