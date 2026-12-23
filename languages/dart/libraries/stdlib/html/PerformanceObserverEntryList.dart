import 'dart:html';

/// Use `PerformanceObserverEntryList` from `dart:html` as a class type.
class PerformanceObserverEntryList {

  /// Declared by `dart:html`. Use `List<PerformanceEntry> getEntries();` on `PerformanceObserverEntryList`.
  List<PerformanceEntry> getEntries();

  /// Declared by `dart:html`. Use `List<PerformanceEntry> getEntriesByName(String name, String? entryType);` on `PerformanceObserverEntryList`.
  List<PerformanceEntry> getEntriesByName(String name, String? entryType);

  /// Declared by `dart:html`. Use `List<PerformanceEntry> getEntriesByType(String entryType);` on `PerformanceObserverEntryList`.
  List<PerformanceEntry> getEntriesByType(String entryType);

}
