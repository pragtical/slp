/// Qualify names in `std::chrono` after including `<chrono>`.
namespace std {
  /// Qualify names in `std::chrono` after including `<chrono>`.
  namespace chrono {
    /// Include `<chrono>` to use `std::chrono::April`.
    class April;
    /// Include `<chrono>` to use `std::chrono::August`.
    class August;
    /// Include `<chrono>` to use `std::chrono::December`.
    class December;
    /// Include `<chrono>` to use `std::chrono::February`.
    class February;
    /// Include `<chrono>` to use `std::chrono::Friday`.
    class Friday;
    /// Include `<chrono>` to use `std::chrono::January`.
    class January;
    /// Include `<chrono>` to use `std::chrono::July`.
    class July;
    /// Include `<chrono>` to use `std::chrono::June`.
    class June;
    /// Include `<chrono>` to use `std::chrono::March`.
    class March;
    /// Include `<chrono>` to use `std::chrono::May`.
    class May;
    /// Include `<chrono>` to use `std::chrono::Monday`.
    class Monday;
    /// Include `<chrono>` to use `std::chrono::November`.
    class November;
    /// Include `<chrono>` to use `std::chrono::October`.
    class October;
    /// Include `<chrono>` to use `std::chrono::Saturday`.
    class Saturday;
    /// Include `<chrono>` to use `std::chrono::September`.
    class September;
    /// Include `<chrono>` to use `std::chrono::Sunday`.
    class Sunday;
    /// Include `<chrono>` to use `std::chrono::Thursday`.
    class Thursday;
    /// Include `<chrono>` to use `std::chrono::Tuesday`.
    class Tuesday;
    /// Include `<chrono>` to use `std::chrono::Wednesday`.
    class Wednesday;
    /// Include `<chrono>` to use `std::chrono::abs`.
    class abs;
    /// Defines a type of object to be thrown as exception to report that an attempt was made to convert an ambiguous std::chrono::local_time to a std::chrono::sys_time without specifying a std::chrono::choose (such as choose::earliest or choose::latest).
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/ambiguous_local_time)
    class ambiguous_local_time {
      /// Returns the explanatory string.
      /// [cppreference](https://en.cppreference.com/w/cpp/error/exception/what)
      virtual const char* what();
    };
    /// Include `<chrono>` to use `std::chrono::ceil`.
    class ceil;
    /// Include `<chrono>` to use `std::chrono::choose`.
    class choose;
    /// Converts the time point t of a clock Source to an equivalent time point of the clock Dest, using std::chrono::system_clock and/or std::chrono::utc_clock as intermediaries if necessary.
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/clock_cast)
    auto clock_cast(const std::chrono::time_point<Source, Duration>& t);
    /// std::chrono::clock_time_conversion is a trait that specifies how to convert a std::chrono::time_point of the Source clock to that of the Dest clock. 
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/clock_time_conversion)
    class clock_time_conversion {
    };
    /// Convenience function for obtaining local time zone from the time zone database. Equivalent to std::chrono::get_tzdb().current_zone().
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/current_zone)
    const std::chrono::time_zone* current_zone();
    /// The class day represents a day in a month. Its normal range is [1, 31], but it may hold any number in [​0​, 255].
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/day)
    class day {
      /// Checks if the day value stored in *this is in the valid range, i.e., [1, 31].
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/day/ok)
      bool ok();
    };
    /// Class template std::chrono::duration represents a time interval.
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/duration)
    class duration {
      /// Returns the number of ticks for this duration.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/duration/count)
      rep count();
      /// Returns a duration with the largest possible value.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/duration/max)
      static constexpr duration max();
      /// Returns a duration with the lowest possible value.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/duration/min)
      static constexpr duration min();
      /// Returns a zero-length duration.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/duration/zero)
      static constexpr duration zero();
    };
    /// Converts a std::chrono::duration to a duration of different type ToDuration.
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/duration/duration_cast)
    ToDuration duration_cast(const std::chrono::duration<Rep, Period>& d);
    /// The std::chrono::duration_values type defines three common durations:
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/duration_values)
    class duration_values {
      /// Returns the largest possible representation.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/duration_values/max)
      static constexpr Rep max();
      /// Returns the lowest possible representation.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/duration_values/min)
      static constexpr Rep min();
      /// Returns a zero-length representation.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/duration_values/zero)
      static constexpr Rep zero();
    };
    /// std::chrono::file_clock is an alias for the clock used for std::filesystem::file_time_type. Its epoch is unspecified.
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/file_clock)
    class file_clock {
      /// Converts the file_time t to a sys_time representing the same point in time.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/file_clock/to_from_sys)
      static std::chrono::file_time</*see below*/> from_sys(const std::chrono::sys_time<Duration>& t);
      /// Converts the file_time t to a utc_time representing the same point in time.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/file_clock/to_from_utc)
      static std::chrono::file_time</* see below */> from_utc(const std::chrono::utc_time<Duration>& t);
      /// Returns a time point representing the current point in time.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/file_clock/now)
      static std::chrono::time_point<std::chrono::file_clock> now();
      /// Converts the file_time t to a sys_time representing the same point in time.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/file_clock/to_from_sys)
      static std::chrono::sys_time</*see below*/> to_sys(const std::chrono::file_time<Duration>& t);
      /// Converts the file_time t to a utc_time representing the same point in time.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/file_clock/to_from_utc)
      static std::chrono::utc_time</* see below */> to_utc(const std::chrono::file_time<Duration>& t);
    };
    /// Include `<chrono>` to use `std::chrono::file_seconds`.
    class file_seconds;
    /// std::chrono::file_clock is an alias for the clock used for std::filesystem::file_time_type. Its epoch is unspecified.
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/file_clock)
    class file_time {
    };
    /// Include `<chrono>` to use `std::chrono::floor`.
    class floor;
    /// Include `<chrono>` to use `std::chrono::from_stream`.
    class from_stream;
    /// Obtains a std::chrono::leap_second_info whose is_leap_second and elapsed indicate whether ut is during a positive leap second insertion and the sum of leap seconds between 1 January 1970 and ut, respectively.
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/utc_clock/get_leap_second_info)
    class get_leap_second_info {
    };
    /// The clock std::chrono::gps_clock is a Clock that represents Global Positioning System (GPS) time. It measures time since 00:00:00, 6 January 1980 UTC.
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/gps_clock)
    class gps_clock {
      /// Converts the utc_time t to a gps_time representing the same point in time.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/gps_clock/from_utc)
      static std::chrono::gps_time<std::common_type_t<Duration, std::chrono::seconds>> from_utc(const std::chrono::utc_time<Duration>&);
      /// Returns a time point representing the current point in time. The result is calculated as if by std::chrono::gps_clock::from_utc(std::chrono::utc_clock::now()). Implementations may use a more accurate value of GPS time.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/gps_clock/now)
      static std::chrono::time_point<std::chrono::gps_clock> now();
      /// Converts the gps_time t to a utc_time representing the same point in time.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/gps_clock/to_utc)
      static std::chrono::utc_time<std::common_type_t<Duration, std::chrono::seconds>> to_utc(const std::chrono::gps_time<Duration>& t);
    };
    /// The clock std::chrono::gps_clock is a Clock that represents Global Positioning System (GPS) time. It measures time since 00:00:00, 6 January 1980 UTC.
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/gps_clock)
    class gps_seconds {
    };
    /// The clock std::chrono::gps_clock is a Clock that represents Global Positioning System (GPS) time. It measures time since 00:00:00, 6 January 1980 UTC.
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/gps_clock)
    class gps_time {
    };
    /// The class template hh_mm_ss splits a std::chrono::duration into a "broken down" time such as hours:minutes:seconds, with the precision of the split determined by the Duration template parameter. It is primarily a formatting tool.
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/hh_mm_ss)
    class hh_mm_ss {
      /// Obtains the components of the stored "broken down" time.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/hh_mm_ss/accessors)
      std::chrono::hours hours();
      /// Obtains the components of the stored "broken down" time.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/hh_mm_ss/accessors)
      bool is_negative();
      /// Obtains the components of the stored "broken down" time.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/hh_mm_ss/accessors)
      std::chrono::minutes minutes();
      /// Obtains the components of the stored "broken down" time.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/hh_mm_ss/accessors)
      std::chrono::seconds seconds();
      /// Obtains the components of the stored "broken down" time.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/hh_mm_ss/accessors)
      precision subseconds();
      /// Returns the represented duration.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/hh_mm_ss/duration)
      precision to_duration();
    };
    /// Class std::chrono::high_resolution_clock represents the clock with the smallest tick period provided by the implementation. It may be an alias of std::chrono::system_clock or std::chrono::steady_clock, or a third, independent clock.
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/high_resolution_clock)
    class high_resolution_clock {
      /// Returns a time point representing the current point in time.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/high_resolution_clock/now)
      static std::chrono::time_point<std::chrono::high_resolution_clock> now();
    };
    /// Class template std::chrono::duration represents a time interval.
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/duration)
    class hours {
      /// Returns the number of ticks for this duration.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/duration/count)
      rep count();
      /// Returns a duration with the largest possible value.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/duration/max)
      static constexpr duration max();
      /// Returns a duration with the lowest possible value.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/duration/min)
      static constexpr duration min();
      /// Returns a zero-length duration.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/duration/zero)
      static constexpr duration zero();
    };
    /// These functions aid in translating between a 12-hour format time of day, and a 24-hour format time of day.
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/hour_fun)
    bool is_am(const std::chrono::hours& h);
    /// If T satisfies the Clock requirements, provides the member constant value equal true. For any other type, value is false.
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/is_clock)
    class is_clock {
    };
    /// Include `<chrono>` to use `std::chrono::is_clock_v`.
    extern auto is_clock_v;
    /// These functions aid in translating between a 12-hour format time of day, and a 24-hour format time of day.
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/hour_fun)
    bool is_pm(const std::chrono::hours& h);
    /// last_spec is an empty tag type that is used in conjunction with other calendar types to indicate the last thing in a sequence. 
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/last_spec)
    class last {
    };
    /// last_spec is an empty tag type that is used in conjunction with other calendar types to indicate the last thing in a sequence. 
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/last_spec)
    class last_spec {
    };
    /// The class leap_second represents the date and time of a leap second insertion.
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/leap_second)
    class leap_second {
      /// Obtains the date and time of the leap second insertion.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/leap_second/date)
      std::chrono::sys_seconds date();
    };
    /// A leap_second_info indicates whether a UTC time is during a positive leap second insertion and the total number of leap seconds between 1 January 1970 and the UTC time.
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/utc_clock/leap_second_info)
    class leap_second_info {
    };
    /// The class local_info describes the result of converting a std::chrono::local_time to a std::chrono::sys_time.
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/local_info)
    class local_info {
    };
    /// The class local_t is a pseudo-clock that is used as the first template argument to std::chrono::time_point to indicate that the time point represents local time with respect of a not-yet-specified time zone. local_time supports streaming and the full set of time point arithmetic.
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/local_t)
    class local_seconds {
    };
    /// The class local_t is a pseudo-clock that is used as the first template argument to std::chrono::time_point to indicate that the time point represents local time with respect of a not-yet-specified time zone. local_time supports streaming and the full set of time point arithmetic.
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/local_t)
    class local_t {
    };
    /// The class local_t is a pseudo-clock that is used as the first template argument to std::chrono::time_point to indicate that the time point represents local time with respect of a not-yet-specified time zone. local_time supports streaming and the full set of time point arithmetic.
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/local_t)
    class local_time {
    };
    /// Include `<chrono>` to use `std::chrono::local_time_format`.
    class local_time_format;
    /// Convenience function for locating a time zone in the time zone database. Equivalent to std::chrono::get_tzdb().locate_zone(tz_name).
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/locate_zone)
    const std::chrono::time_zone* locate_zone(std::string_view tz_name);
    /// These functions aid in translating between a 12-hour format time of day, and a 24-hour format time of day.
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/hour_fun)
    std::chrono::hours make12(const std::chrono::hours& h);
    /// These functions aid in translating between a 12-hour format time of day, and a 24-hour format time of day.
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/hour_fun)
    std::chrono::hours make24(const std::chrono::hours& h, bool is_pm);
    /// Class template std::chrono::duration represents a time interval.
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/duration)
    class microseconds {
      /// Returns the number of ticks for this duration.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/duration/count)
      rep count();
      /// Returns a duration with the largest possible value.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/duration/max)
      static constexpr duration max();
      /// Returns a duration with the lowest possible value.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/duration/min)
      static constexpr duration min();
      /// Returns a zero-length duration.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/duration/zero)
      static constexpr duration zero();
    };
    /// Class template std::chrono::duration represents a time interval.
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/duration)
    class milliseconds {
      /// Returns the number of ticks for this duration.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/duration/count)
      rep count();
      /// Returns a duration with the largest possible value.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/duration/max)
      static constexpr duration max();
      /// Returns a duration with the lowest possible value.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/duration/min)
      static constexpr duration min();
      /// Returns a zero-length duration.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/duration/zero)
      static constexpr duration zero();
    };
    /// Class template std::chrono::duration represents a time interval.
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/duration)
    class minutes {
      /// Returns the number of ticks for this duration.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/duration/count)
      rep count();
      /// Returns a duration with the largest possible value.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/duration/max)
      static constexpr duration max();
      /// Returns a duration with the lowest possible value.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/duration/min)
      static constexpr duration min();
      /// Returns a zero-length duration.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/duration/zero)
      static constexpr duration zero();
    };
    /// The class month represents a month in a year. Its normal range is [1, 12], but it may hold any number in [​0​, 255]. Twelve named constants are predefined in the std::chrono namespace for the twelve months of the year.
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/month)
    class month {
      /// Checks if the month value stored in *this is in the valid range, i.e., [1, 12].
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/month/ok)
      bool ok();
    };
    /// The class month_day represents a specific day of a specific month, of some yet to be specified year.
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/month_day)
    class month_day {
      /// Retrieves the month and day values stored in this month_day object.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/month_day/accessors)
      std::chrono::day day();
      /// Retrieves the month and day values stored in this month_day object.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/month_day/accessors)
      std::chrono::month month();
      /// Determines whether this month_day stores a valid month-day combination.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/month_day/ok)
      bool ok();
    };
    /// The class month_day_last represents the last day of a specific month, of some yet to be specified year.
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/month_day_last)
    class month_day_last {
      /// Retrieves a copy of the std::chrono::month object stored in *this.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/month_day_last/month)
      std::chrono::month month();
      /// Checks if the month object stored in *this is valid.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/month_day_last/ok)
      bool ok();
    };
    /// The class month_weekday represents the nth weekday of a specific month, of some yet to be specified year.
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/month_weekday)
    class month_weekday {
      /// Retrieves a copy of the month and weekday_indexed objects stored in *this.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/month_weekday/accessors)
      std::chrono::month month();
      /// Checks if the contained month and weekday_indexed objects are valid.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/month_weekday/ok)
      bool ok();
      /// Retrieves a copy of the month and weekday_indexed objects stored in *this.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/month_weekday/accessors)
      std::chrono::weekday_indexed weekday_indexed();
    };
    /// The class month_weekday_last represents the last weekday of a specific month, of some yet to be specified year.
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/month_weekday_last)
    class month_weekday_last {
      /// Retrieves a copy of the month and weekday_last objects stored in *this.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/month_weekday_last/accessors)
      std::chrono::month month();
      /// Checks if the contained month and weekday_last objects are valid.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/month_weekday_last/ok)
      bool ok();
      /// Retrieves a copy of the month and weekday_last objects stored in *this.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/month_weekday_last/accessors)
      std::chrono::weekday_last weekday_last();
    };
    /// Class template std::chrono::duration represents a time interval.
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/duration)
    class nanoseconds {
      /// Returns the number of ticks for this duration.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/duration/count)
      rep count();
      /// Returns a duration with the largest possible value.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/duration/max)
      static constexpr duration max();
      /// Returns a duration with the lowest possible value.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/duration/min)
      static constexpr duration min();
      /// Returns a zero-length duration.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/duration/zero)
      static constexpr duration zero();
    };
    /// Defines a type of object to be thrown as exception to report that an attempt was made to convert a nonexistent std::chrono::local_time to a std::chrono::sys_time without specifying a std::chrono::choose (such as choose::earliest or choose::latest).
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/nonexistent_local_time)
    class nonexistent_local_time {
      /// Returns the explanatory string.
      /// [cppreference](https://en.cppreference.com/w/cpp/error/exception/what)
      virtual const char* what();
    };
    /// Returns an object manip of unspecified type such that, given a std::basic_istream<CharT, Traits> object is, the expression is >> manip calls from_stream (unqualified, to enable argument-dependent lookup) as follows:
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/parse)
    /* unspecified */ parse(const CharT* fmt, Parsable& tp);
    /// Returns an object manip of unspecified type such that, given a std::basic_istream<CharT, Traits> object is, the expression is >> manip calls from_stream (unqualified, to enable argument-dependent lookup) as follows:
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/parse)
    /* unspecified */ parse(const std::basic_string<CharT, Traits, Alloc>& fmt, Parsable& tp);
    /// Returns an object manip of unspecified type such that, given a std::basic_istream<CharT, Traits> object is, the expression is >> manip calls from_stream (unqualified, to enable argument-dependent lookup) as follows:
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/parse)
    /* unspecified */ parse(const CharT* fmt, Parsable& tp, std::basic_string<CharT, Traits, Alloc>& abbrev);
    /// Returns an object manip of unspecified type such that, given a std::basic_istream<CharT, Traits> object is, the expression is >> manip calls from_stream (unqualified, to enable argument-dependent lookup) as follows:
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/parse)
    /* unspecified */ parse(const std::basic_string<CharT, Traits, Alloc>& fmt, Parsable& tp, std::basic_string<CharT, Traits, Alloc>& abbrev);
    /// Returns an object manip of unspecified type such that, given a std::basic_istream<CharT, Traits> object is, the expression is >> manip calls from_stream (unqualified, to enable argument-dependent lookup) as follows:
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/parse)
    /* unspecified */ parse(const CharT* fmt, Parsable& tp, std::chrono::minutes& offset);
    /// Returns an object manip of unspecified type such that, given a std::basic_istream<CharT, Traits> object is, the expression is >> manip calls from_stream (unqualified, to enable argument-dependent lookup) as follows:
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/parse)
    /* unspecified */ parse(const std::basic_string<CharT, Traits, Alloc>& fmt, Parsable& tp, std::chrono::minutes& offset);
    /// Returns an object manip of unspecified type such that, given a std::basic_istream<CharT, Traits> object is, the expression is >> manip calls from_stream (unqualified, to enable argument-dependent lookup) as follows:
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/parse)
    /* unspecified */ parse(const CharT* fmt, Parsable& tp, std::basic_string<CharT, Traits, Alloc>& abbrev, std::chrono::minutes& offset);
    /// Returns an object manip of unspecified type such that, given a std::basic_istream<CharT, Traits> object is, the expression is >> manip calls from_stream (unqualified, to enable argument-dependent lookup) as follows:
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/parse)
    /* unspecified */ parse(const std::basic_string<CharT, Traits, Alloc>& fmt, Parsable& tp, std::basic_string<CharT, Traits, Alloc>& abbrev, std::chrono::minutes& offset);
    /// Include `<chrono>` to use `std::chrono::round`.
    class round;
    /// Class template std::chrono::duration represents a time interval.
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/duration)
    class seconds {
      /// Returns the number of ticks for this duration.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/duration/count)
      rep count();
      /// Returns a duration with the largest possible value.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/duration/max)
      static constexpr duration max();
      /// Returns a duration with the lowest possible value.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/duration/min)
      static constexpr duration min();
      /// Returns a zero-length duration.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/duration/zero)
      static constexpr duration zero();
    };
    /// Class std::chrono::steady_clock represents a monotonic clock. The time points of this clock cannot decrease as physical time moves forward and the time between ticks of this clock is constant. This clock is not related to wall clock time (for example, it can be time since last reboot), and is most suitable for measuring intervals.
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/steady_clock)
    class steady_clock {
      /// Returns a time point representing the current point in time.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/steady_clock/now)
      static std::chrono::time_point<std::chrono::steady_clock> now();
    };
    /// Class std::chrono::system_clock represents the system-wide real time wall clock.
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/system_clock)
    class sys_days {
    };
    /// The class sys_info describes time zone information associated with a time zone at a particular point in time (represented as either a std::chrono::sys_time or a std::chrono::local_time). This is a low-level data structure typically not used directly by user code.
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/sys_info)
    class sys_info {
    };
    /// Class std::chrono::system_clock represents the system-wide real time wall clock.
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/system_clock)
    class sys_seconds {
    };
    /// Class std::chrono::system_clock represents the system-wide real time wall clock.
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/system_clock)
    class sys_time {
    };
    /// Class std::chrono::system_clock represents the system-wide real time wall clock.
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/system_clock)
    class system_clock {
      /// Converts t to a time point type, using the coarser precision of the two types.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/system_clock/from_time_t)
      static std::chrono::system_clock::time_point from_time_t(std::time_t t);
      /// Returns a time point representing the current point in time.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/system_clock/now)
      static std::chrono::time_point<std::chrono::system_clock> now();
      /// Converts t to a std::time_t type.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/system_clock/to_time_t)
      static std::time_t to_time_t(const time_point& t);
    };
    /// The clock std::chrono::tai_clock is a Clock that represents International Atomic Time (TAI). It measures time since 00:00:00, 1 January 1958, and is offset 10 seconds ahead of UTC at that date (i.e., its epoch, 1958-01-01 00:00:00 TAI, is 1957-12-31 23:59:50 UTC).
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/tai_clock)
    class tai_clock {
      /// Converts the utc_time t to a tai_time representing the same point in time.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/tai_clock/from_utc)
      static std::chrono::tai_time<std::common_type_t<Duration, std::chrono::seconds>> from_utc(const std::chrono::utc_time<Duration>&);
      /// Returns a time point representing the current point in time. The result is calculated as if by std::chrono::tai_clock::from_utc(std::chrono::utc_clock::now()). Implementations may use a more accurate value of TAI time.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/tai_clock/now)
      static std::chrono::time_point<std::chrono::tai_clock> now();
      /// Converts the tai_time t to a utc_time representing the same point in time.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/tai_clock/to_utc)
      static std::chrono::utc_time<std::common_type_t<Duration, std::chrono::seconds>> to_utc(const std::chrono::tai_time<Duration>& t);
    };
    /// The clock std::chrono::tai_clock is a Clock that represents International Atomic Time (TAI). It measures time since 00:00:00, 1 January 1958, and is offset 10 seconds ahead of UTC at that date (i.e., its epoch, 1958-01-01 00:00:00 TAI, is 1957-12-31 23:59:50 UTC).
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/tai_clock)
    class tai_seconds {
    };
    /// The clock std::chrono::tai_clock is a Clock that represents International Atomic Time (TAI). It measures time since 00:00:00, 1 January 1958, and is offset 10 seconds ahead of UTC at that date (i.e., its epoch, 1958-01-01 00:00:00 TAI, is 1957-12-31 23:59:50 UTC).
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/tai_clock)
    class tai_time {
    };
    /// Class template std::chrono::time_point represents a point in time. It is implemented as if it stores a value of type Duration indicating the time interval from the start of the Clock's epoch.
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/time_point)
    class time_point {
      /// Returns a time_point with the largest possible duration, i.e. time_point(duration::max()).
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/time_point/max)
      static constexpr time_point max();
      /// Returns a time_point with the smallest possible duration, i.e. time_point(duration::min()).
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/time_point/min)
      static constexpr time_point min();
      /// Returns a duration representing the amount of time between *this and the clock's epoch.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/time_point/time_since_epoch)
      duration time_since_epoch();
    };
    /// Converts a std::chrono::time_point from one duration to another.
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/time_point/time_point_cast)
    std::chrono::time_point<Clock, ToDuration> time_point_cast(const std::chrono::time_point<Clock, Duration> &t);
    /// The class time_zone represents all time zone transitions for a specific geographic area.
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/time_zone)
    class time_zone {
      /// Obtains information about this time zone at the time point tp.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/time_zone/get_info)
      std::chrono::sys_info get_info(const std::chrono::sys_time<Duration>& tp);
      /// Obtains information about this time zone at the time point tp.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/time_zone/get_info)
      std::chrono::local_info get_info(const std::chrono::local_time<Duration>& tp);
      /// Obtains the name of this time zone.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/time_zone/name)
      std::string_view name();
      /// Converts the sys_time tp to the corresponding local_time in this time zone.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/time_zone/to_local)
      auto to_local(const std::chrono::sys_time<Duration>& tp);
      /// Converts the local_time tp in this time zone to the corresponding sys_time.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/time_zone/to_sys)
      auto to_sys(const std::chrono::local_time<Duration>& tp);
      /// Converts the local_time tp in this time zone to the corresponding sys_time.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/time_zone/to_sys)
      auto to_sys(const std::chrono::local_time<Duration>& tp, std::chrono::choose z);
    };
    /// The class time_zone_link represents an alternative name for a time zone.
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/time_zone_link)
    class time_zone_link {
      /// Accesses the name and target of this time_zone_link object.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/time_zone_link/accessors)
      std::string_view name();
      /// Accesses the name and target of this time_zone_link object.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/time_zone_link/accessors)
      std::string_view target();
    };
    /// The std::chrono::treat_as_floating_point trait helps determine if a duration can be converted to another duration with a different tick period.
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/treat_as_floating_point)
    class treat_as_floating_point {
    };
    /// The std::chrono::treat_as_floating_point trait helps determine if a duration can be converted to another duration with a different tick period.
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/treat_as_floating_point)
    extern auto treat_as_floating_point_v;
    /// The class tzdb represents a copy of the IANA time zone database. Users cannot construct a tzdb and can only obtain read-only access to one via the free functions std::chrono::get_tzdb_list and std::chrono::get_tzdb.
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/tzdb)
    class tzdb {
      /// Obtains a pointer to a std::chrono::time_zone in this database that represents the local time zone of the computer.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/tzdb/current_zone)
      const std::chrono::time_zone* current_zone();
      /// Obtains a pointer to a std::chrono::time_zone in this database that represents the time zone designated by tz_name. If p is the returned pointer, then either p->name() == tz_name or that there is a std::chrono::time_zone_link l in this database such that p->name() == l.target() && l.name() == tz_name.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/tzdb/locate_zone)
      const std::chrono::time_zone* locate_zone(std::string_view tz_name);
    };
    /// tzdb_list is a singleton list of std::chrono::tzdbs, each of which represents a copy of the IANA time zone database. Users cannot construct a tzdb_list and can only obtain access to one via the std::chrono::get_tzdb_list free function.
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/tzdb_list)
    class tzdb_list {
      /// Returns an iterator referring to the first std::chrono::tzdb in the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/tzdb_list/begin)
      const_iterator begin();
      /// Returns an iterator referring to the first std::chrono::tzdb in the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/tzdb_list/begin)
      const_iterator cbegin();
      /// Returns the past-the-end iterator of the tzdb_list. Attempting to dereference this iterator results in undefined behavior.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/tzdb_list/end)
      const_iterator cend();
      /// Returns the past-the-end iterator of the tzdb_list. Attempting to dereference this iterator results in undefined behavior.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/tzdb_list/end)
      const_iterator end();
      /// Erases the std::chrono::tzdb referred to by the iterator following p. The behavior is undefined if that iterator is not dereferenceable. No pointers, references, or iterators are invalidated except for those referring to the erased element.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/tzdb_list/erase_after)
      const_iterator erase_after(const_iterator p);
      /// Obtains a reference to the first std::chrono::tzdb in the list. Simultaneous calls to this function and std::chrono::reload_tzdb() does not introduce a data race.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/tzdb_list/front)
      const std::chrono::tzdb& front();
    };
    /// The clock std::chrono::utc_clock is a Clock that represents Coordinated Universal Time (UTC). It measures time since 00:00:00 UTC, Thursday, 1 January 1970, including leap seconds.
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/utc_clock)
    class utc_clock {
      /// Converts a sys_time t to a utc_time u that represents the same point in time.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/utc_clock/from_sys)
      static std::chrono::utc_time<std::common_type_t<Duration, std::chrono::seconds>> from_sys(const std::chrono::sys_time<Duration>& t);
      /// Returns a time point representing the current point in time. The result is calculated as if by std::chrono::utc_clock::from_sys(std::chrono::system_clock::now()). Implementations may use a more accurate value of UTC time.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/utc_clock/now)
      static std::chrono::time_point<std::chrono::utc_clock> now();
      /// Converts a utc_time t to a sys_time representing the same point in time (if possible).
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/utc_clock/to_sys)
      static std::chrono::sys_time<std::common_type_t<Duration, std::chrono::seconds>> to_sys(const std::chrono::utc_time<Duration>& t);
    };
    /// The clock std::chrono::utc_clock is a Clock that represents Coordinated Universal Time (UTC). It measures time since 00:00:00 UTC, Thursday, 1 January 1970, including leap seconds.
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/utc_clock)
    class utc_seconds {
    };
    /// The clock std::chrono::utc_clock is a Clock that represents Coordinated Universal Time (UTC). It measures time since 00:00:00 UTC, Thursday, 1 January 1970, including leap seconds.
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/utc_clock)
    class utc_time {
    };
    /// The class weekday represent a day of the week in the proleptic Gregorian calendar. Its normal range is [​0​, 6], for Sunday through Saturday, but it can hold any value in the range [​0​, 255]. Seven named constants are predefined in the std::chrono namespace for the seven days of the week.
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/weekday)
    class weekday {
      /// Returns the weekday value stored in *this.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/weekday/encoding)
      unsigned c_encoding();
      /// Returns the weekday value stored in *this.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/weekday/encoding)
      unsigned iso_encoding();
      /// Checks if the weekday value stored in *this is in the valid range, i.e., [​0​, 6].
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/weekday/ok)
      bool ok();
    };
    /// The class weekday_indexed combines a weekday, representing a day of the week in the proleptic Gregorian calendar, with a small index n in the range [1, 5]. It represents the first, second, third, fourth, or fifth weekday of some month.
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/weekday_indexed)
    class weekday_indexed {
      /// Accesses the index stored in *this.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/weekday_indexed/index)
      unsigned index();
      /// Checks if the weekday object and the index stored in *this are both valid.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/weekday_indexed/ok)
      bool ok();
      /// Retrieves a copy of the std::chrono::weekday object stored in *this.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/weekday_indexed/weekday)
      std::chrono::weekday weekday();
    };
    /// The class weekday_last represents the last weekday of some month.
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/weekday_last)
    class weekday_last {
      /// Checks if the weekday object stored in *this is valid.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/weekday_last/ok)
      bool ok();
      /// Retrieves a copy of the std::chrono::weekday object stored in *this.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/weekday_last/weekday)
      std::chrono::weekday weekday();
    };
    /// The class year represents a year in the proleptic Gregorian calendar. Its range is [-32767, 32767].
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/year)
    class year {
      /// Determines if *this represents a leap year in the proleptic Gregorian calendar.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/year/is_leap)
      bool is_leap();
      /// Returns the largest possible year, that is, std::chrono::year(32767).
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/year/max)
      static constexpr year max();
      /// Returns the smallest possible year, that is, std::chrono::year(-32767).
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/year/min)
      static constexpr std::chrono::year min();
      /// Checks if the year value stored in *this is in the valid range, i.e., [-32767, 32767].
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/year/ok)
      bool ok();
    };
    /// The class year_month represents a specific month of a specific year, but with an unspecified day. It is a field-based time point, with a resolution of std::chrono::months.
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/year_month)
    class year_month {
      /// Retrieves the year and month values stored in this year_month object.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/year_month/accessors)
      std::chrono::month month();
      /// Checks if the year and month values stored in this object are valid.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/year_month/ok)
      bool ok();
      /// Retrieves the year and month values stored in this year_month object.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/year_month/accessors)
      std::chrono::year year();
    };
    /// The class year_month_day represents a specific year, month, and day. It is a field-based time point, with a resolution of std::chrono::days. std::chrono::years- and std::chrono::months-oriented arithmetic are supported directly. An implicit conversion to and from std::chrono::sys_days allows std::chrono::days-oriented arithmetic to be performed efficiently.
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/year_month_day)
    class year_month_day {
      /// Retrieves the year, month and day values stored in this year_month_day object.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/year_month_day/accessors)
      std::chrono::day day();
      /// Retrieves the year, month and day values stored in this year_month_day object.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/year_month_day/accessors)
      std::chrono::month month();
      /// Checks if this year_month_day object represents a valid calendar date.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/year_month_day/ok)
      bool ok();
      /// Retrieves the year, month and day values stored in this year_month_day object.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/year_month_day/accessors)
      std::chrono::year year();
    };
    /// The class year_month_day_last represents the last day of a specific year and month. It is a field-based time point, with a resolution of std::chrono::days, subject to the limit that it can only represent the last day of a month.
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/year_month_day_last)
    class year_month_day_last {
      /// Retrieves the field values stored in this year_month_day_last object.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/year_month_day_last/accessors)
      std::chrono::day day();
      /// Retrieves the field values stored in this year_month_day_last object.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/year_month_day_last/accessors)
      std::chrono::month month();
      /// Retrieves the field values stored in this year_month_day_last object.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/year_month_day_last/accessors)
      std::chrono::month_day_last month_day_last();
      /// Checks if *this represents a valid date. Because a year_month_day_last represents the last day of a particular month, it represents a valid date as long as the year and month are valid.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/year_month_day_last/ok)
      bool ok();
      /// Retrieves the field values stored in this year_month_day_last object.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/year_month_day_last/accessors)
      std::chrono::year year();
    };
    /// The class year_month_weekday represents the nth weekday of a specific year and month. 
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/year_month_weekday)
    class year_month_weekday {
      /// Retrieves the field values stored in this year_month_weekday object.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/year_month_weekday/accessors)
      unsigned index();
      /// Retrieves the field values stored in this year_month_weekday object.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/year_month_weekday/accessors)
      std::chrono::month month();
      /// Checks if this year_month_weekday object represents a valid date.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/year_month_weekday/ok)
      bool ok();
      /// Retrieves the field values stored in this year_month_weekday object.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/year_month_weekday/accessors)
      std::chrono::weekday weekday();
      /// Retrieves the field values stored in this year_month_weekday object.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/year_month_weekday/accessors)
      std::chrono::weekday_indexed weekday_indexed();
      /// Retrieves the field values stored in this year_month_weekday object.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/year_month_weekday/accessors)
      std::chrono::year year();
    };
    /// The class year_month_weekday_last represents the last weekday of a specific year and month. 
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/year_month_weekday_last)
    class year_month_weekday_last {
      /// Retrieves the field values stored in this year_month_weekday_last object.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/year_month_weekday_last/accessors)
      std::chrono::month month();
      /// Checks if this object represents a valid date. Since a year_month_weekday_last represents the last weekday of a particular month, it is valid as long as the year, month and weekday are valid.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/year_month_weekday_last/ok)
      bool ok();
      /// Retrieves the field values stored in this year_month_weekday_last object.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/year_month_weekday_last/accessors)
      std::chrono::weekday weekday();
      /// Retrieves the field values stored in this year_month_weekday_last object.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/year_month_weekday_last/accessors)
      std::chrono::weekday_last weekday_last();
      /// Retrieves the field values stored in this year_month_weekday_last object.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/year_month_weekday_last/accessors)
      std::chrono::year year();
    };
    /// Include `<chrono>` to use `std::chrono::zoned_seconds`.
    class zoned_seconds;
    /// The class zoned_time represents a logical pairing of a time zone and a std::chrono::time_point whose resolution is Duration.
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/zoned_time)
    class zoned_time {
      /// Obtains the std::chrono::sys_info containing information about the time zone at the time point stored in *this.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/zoned_time/get_info)
      std::chrono::sys_info get_info();
      /// Obtains a std::chrono::local_time<duration> representing the local time in the time zone corresponding to the time point *this represents.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/zoned_time/get_local_time)
      std::chrono::local_time<duration> get_local_time();
      /// Obtains a std::chrono::sys_time<duration> representing the same point in time as this zoned_time object.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/zoned_time/get_sys_time)
      std::chrono::sys_time<duration> get_sys_time();
      /// Retrieves the stored time zone pointer.
      /// [cppreference](https://en.cppreference.com/w/cpp/chrono/zoned_time/get_time_zone)
      TimeZonePtr get_time_zone();
    };
    /// The class zoned_traits provides a way to customize the behavior of the constructors of std::chrono::zoned_time with custom time zone pointer types. 
    /// [cppreference](https://en.cppreference.com/w/cpp/chrono/zoned_traits)
    class zoned_traits {
    };
  }
}
