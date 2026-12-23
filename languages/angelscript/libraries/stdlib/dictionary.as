/// Store values by string key. Check `get` before using the output value. Available when
/// the host registers this SDK add-on.
class dictionary {
  /// Store a value of the supplied type under `key`. Setting an existing key replaces its
  /// previous value.
  void set(const string &in key, ? &in value);

  /// Store a 64-bit integer under `key`. Setting an existing key replaces its previous value.
  void set(const string &in key, int64 &in value);

  /// Store a floating-point number under `key`. Setting an existing key replaces its previous
  /// value.
  void set(const string &in key, double &in value);

  /// Retrieve a value of the supplied type into `value`. Check the boolean result before
  /// reading the output. Missing keys or incompatible types can fail.
  bool get(const string &in key, ? &out value);

  /// Retrieve a 64-bit integer into `value`. Check the boolean result before reading the
  /// output. Missing keys or incompatible types can fail.
  bool get(const string &in key, int64 &out value);

  /// Retrieve a floating-point number into `value`. Check the boolean result before reading
  /// the output. Missing keys or incompatible types can fail.
  bool get(const string &in key, double &out value);

  /// This method returns an array with all of the existing keys in the dictionary. The order
  /// of the keys in the array is undefined.
  array<string>@ getKeys();

  /// Returns true if the key exists in the dictionary.
  bool exists(const string &in key);

  /// Removes the key and the corresponding value from the dictionary. Returns false if the
  /// key wasn't found.
  bool delete(const string &in key);

  /// Removes all entries in the dictionary.
  void deleteAll();

  /// Returns true if the dictionary doesn't hold any entries.
  bool isEmpty();

  /// Returns the number of keys in the dictionary.
  uint getSize();
}

/// An entry accessed with the index operator. Convert it to the expected value type before use.
class dictionaryValue {
}
