/** The DateTools class contains some extra functionalities for handling Date instances and timestamps. */
class DateTools {

  /** Converts a number of days to a timestamp. */
  static function days(n:Float): Float

  /** Returns the result of adding timestamp t to Date d. */
  static function delta(d:Date, t:Float): Date

  /** Format the date d according to the format f. The format is compatible with the strftime standard format, except that there is no support in Flash and JS for day and months names (due to lack of proper internationalization API). On Haxe/Neko/Windows, some formats are not supported. */
  static function format(d:Date, f:String): String

  /** Returns the number of days in the month of Date d. */
  static function getMonthDays(d:Date): Int

  /** Converts a number of hours to a timestamp. */
  static function hours(n:Float): Float

  /** Build a date-time from several components */
  static function make(o:{seconds:Int, ms:Float, minutes:Int, hours:Int, days:Int}): Float

  /** Available on js, python, flash, php, cpp */
  static function makeUtc(year:Int, month:Int, day:Int, hour:Int, min:Int, sec:Int): Float

  /** Converts a number of minutes to a timestamp. */
  static function minutes(n:Float): Float

  /** Separate a date-time into several components */
  static function parse(t:Float): {seconds:Int, ms:Float, minutes:Int, hours:Int, days:Int}

  /** Converts a number of seconds to a timestamp. */
  static function seconds(n:Float): Float

}
