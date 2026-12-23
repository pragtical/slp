load "stddatetime.ring"

# Create an instance with `new datetime` after loading `stddatetime.ring`.
class datetime

  # Call `datetime.clock()` on a `datetime` instance.
  func clock

  # Call `datetime.time()` on a `datetime` instance.
  func time

  # Call `datetime.date()` on a `datetime` instance.
  func date

  # Call `datetime.timelist()` on a `datetime` instance.
  func timelist

  # Call `datetime.adddays(cDate,nDays)` on a `datetime` instance.
  func adddays cDate,nDays

  # Call `datetime.diffdays(cdate1,cdate2)` on a `datetime` instance.
  func diffdays cdate1,cdate2
