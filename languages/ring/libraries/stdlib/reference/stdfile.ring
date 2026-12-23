load "stdfile.ring"

# Create an instance with `new file` after loading `stdfile.ring`.
class file

  # Call `file.read(cFileName)` on a `file` instance.
  func read cFileName

  # Call `file.write(cFileName,cStr)` on a `file` instance.
  func write cFileName,cStr

  # Call `file.dir(cFolderPath)` on a `file` instance.
  func dir cFolderPath

  # Call `file.rename(cOld,cNew)` on a `file` instance.
  func rename cOld,cNew

  # Call `file.remove(cFileName)` on a `file` instance.
  func remove cFileName

  # Call `file.open(cFileName,cMode)` on a `file` instance.
  func open cFileName,cMode

  # Call `file.close()` on a `file` instance.
  func close

  # Call `file.flush()` on a `file` instance.
  func flush

  # Call `file.reopen(cFileName,cMode)` on a `file` instance.
  func reopen cFileName,cMode

  # Call `file.tempfile()` on a `file` instance.
  func tempfile

  # Call `file.seek(noffset,nwhence)` on a `file` instance.
  func seek noffset,nwhence

  # Call `file.tell()` on a `file` instance.
  func tell

  # Call `file.rewind()` on a `file` instance.
  func rewind

  # Call `file.getpos()` on a `file` instance.
  func getpos

  # Call `file.setpos(poshandle)` on a `file` instance.
  func setpos poshandle

  # Call `file.clearerr()` on a `file` instance.
  func clearerr

  # Call `file.eof()` on a `file` instance.
  func eof

  # Call `file.error()` on a `file` instance.
  func error

  # Call `file.perror(cErrorMessage)` on a `file` instance.
  func perror cErrorMessage

  # Call `file.getc()` on a `file` instance.
  func getc

  # Call `file.gets(nsize)` on a `file` instance.
  func gets nsize

  # Call `file.putc(cchar)` on a `file` instance.
  func putc cchar

  # Call `file.puts(cStr)` on a `file` instance.
  func puts cStr

  # Call `file.ungetc(cchar)` on a `file` instance.
  func ungetc cchar

  # Call `file.fread(nsize)` on a `file` instance.
  func fread nsize

  # Call `file.fwrite(cString)` on a `file` instance.
  func fwrite cString

  # Call `file.exists(cFileName)` on a `file` instance.
  func exists cFileName
