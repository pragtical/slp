/** The DateTools class contains some extra functionalities for handling `Date` instances and timestamps. */
class DateTools {

  /** Format the date `d` according to the format `f`. The format is compatible with the `strftime` standard format, except that there is no support in Flash and JS for day and months names (due to lack of proper internationalization API). On Haxe/Neko/Windows, some formats are not supported. */
  static function format(d:Date, f:String): String

  /** Returns the result of adding timestamp `t` to Date `d`. */
  static function delta(d:Date, t:Float): Date

  /** Returns the number of days in the month of Date `d`. */
  static function getMonthDays(d:Date): Int

  /** Returns the day of the year of Date `d`, starting with 1 for January 1st. */
  static function getDayOfYear(d:Date): Int

  /** Converts a number of seconds to a timestamp. */
  static function seconds(n:Float): Float

  /** Converts a number of minutes to a timestamp. */
  static function minutes(n:Float): Float

  /** Converts a number of hours to a timestamp. */
  static function hours(n:Float): Float

  /** Converts a number of days to a timestamp. */
  static function days(n:Float): Float

  /** Retrieve Unix timestamp value from Date components. Takes same argument sequence as the Date constructor. */
  static function makeUtc(year:Int, month:Int, day:Int, hour:Int, min:Int, sec:Int): Float
}
