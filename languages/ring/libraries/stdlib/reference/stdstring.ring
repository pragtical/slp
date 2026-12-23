load "stdstring.ring"

# Create an instance with `new String` after loading `stdstring.ring`.
class String from StdBase

  # Call `String.Init(x)` on a `String` instance.
  func Init x

  # Call `String.Lower()` on a `String` instance.
  func Lower

  # Call `String.Upper()` on a `String` instance.
  func Upper

  # Call `String.Left(x)` on a `String` instance.
  func Left x

  # Call `String.Right(x)` on a `String` instance.
  func Right x

  # Call `String.Lines()` on a `String` instance.
  func Lines

  # Call `String.Trim()` on a `String` instance.
  func Trim

  # Call `String.Copy(x)` on a `String` instance.
  func Copy x

  # Call `String.strcmp(cStr)` on a `String` instance.
  func strcmp cStr

  # Call `String.tolist()` on a `String` instance.
  func tolist

  # Call `String.tofile(cFile)` on a `String` instance.
  func tofile cFile

  # Call `String.mid(nPos1,nPos2)` on a `String` instance.
  func mid nPos1,nPos2

  # Call `String.getfrom(nPos1)` on a `String` instance.
  func getfrom nPos1

  # Call `String.pos(cStr)` on a `String` instance.
  func pos cStr

  # Call `String.replace(cStr1,cStr2,lCase)` on a `String` instance.
  func replace cStr1,cStr2,lCase

  # Call `String.Split()` on a `String` instance.
  func Split

  # Call `String.startswith(substr)` on a `String` instance.
  func startswith substr

  # Call `String.endswith(substr)` on a `String` instance.
  func endswith substr

  # Call `String.operator(cOperator,Para)` on a `String` instance.
  func operator cOperator,Para
