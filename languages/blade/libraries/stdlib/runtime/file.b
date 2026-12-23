/** Methods available on `file` values. */
class file {

  /**
   * Use `value.exists()`. Returns `bool`.
   */
  exists() {}

  /**
   * Use `value.close()`.
   */
  close() {}

  /**
   * Use `value.open()`.
   */
  open() {}

  /**
   * Use `value.is_open(...)`. Returns `bool`.
   */
  is_open(...) {}

  /**
   * Use `value.is_closed(...)`. Returns `bool`.
   */
  is_closed(...) {}

  /**
   * Use `value.read(...)`. Returns `error`.
   */
  read(...) {}

  /**
   * Use `value.gets(...)`. Returns `error`.
   */
  gets(...) {}

  /**
   * Use `value.write(string)`. Returns `error`.
   */
  write(string) {}

  /**
   * Use `value.puts(string)`. Returns `error`.
   */
  puts(string) {}

  /**
   * Use `value.number()`. Returns `number`.
   */
  number() {}

  /**
   * Use `value.is_tty()`. Returns `bool`.
   */
  is_tty() {}

  /**
   * Use `value.flush()`. Returns `error`.
   */
  flush() {}

  /**
   * Use `value.stats()`. Returns `error`.
   */
  stats() {}

  /**
   * Use `value.symlink(string)`. Returns `error`.
   */
  symlink(string) {}

  /**
   * Use `value.delete()`. Returns `error`.
   */
  delete() {}

  /**
   * Use `value.rename(string)`. Returns `error`.
   */
  rename(string) {}

  /**
   * Use `value.path()`. Returns `obj`.
   */
  path() {}

  /**
   * Use `value.mode()`. Returns `obj`.
   */
  mode() {}

  /**
   * Use `value.name()`. Returns `string`.
   */
  name() {}

  /**
   * Use `value.abs_path()`. Returns `string`.
   */
  abs_path() {}

  /**
   * Use `value.copy(string)`. Returns `error`.
   */
  copy(string) {}

  /**
   * Use `value.truncate(...)`. Returns `status`.
   */
  truncate(...) {}

  /**
   * Use `value.chmod(number)`. Returns `status`.
   */
  chmod(number) {}

  /**
   * Use `value.set_times(number1, number2)`. Returns `status`.
   */
  set_times(number1, number2) {}

  /**
   * Use `value.seek(number1, number2)`. Returns `status`.
   */
  seek(number1, number2) {}

  /**
   * Use `value.tell()`. Returns `number`.
   */
  tell() {}

}
