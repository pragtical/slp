import 'dart:html';

/// Use `DataTransfer` from `dart:html` as a class type.
class DataTransfer {

  /// Declared by `dart:html`. Use `DataTransfer();` on `DataTransfer`.
  DataTransfer();

  /// Declared by `dart:html`. Use `void clearData([ String? format ]);` on `DataTransfer`.
  void clearData([ String? format ]);

  /// Declared by `dart:html`. Use `String? dropEffect;` on `DataTransfer`.
  String? dropEffect;

  /// Declared by `dart:html`. Use `String? effectAllowed;` on `DataTransfer`.
  String? effectAllowed;

  /// Declared by `dart:html`. Use `List<File>? files;` on `DataTransfer`.
  List<File>? files;

  /// Declared by `dart:html`. Use `String getData(String format);` on `DataTransfer`.
  String getData(String format);

  /// Declared by `dart:html`. Use `DataTransferItemList? items;` on `DataTransfer`.
  DataTransferItemList? items;

  /// Declared by `dart:html`. Use `void setData(String format, String data);` on `DataTransfer`.
  void setData(String format, String data);

  /// Declared by `dart:html`. Use `void setDragImage(Element image, int x, int y);` on `DataTransfer`.
  void setDragImage(Element image, int x, int y);

  /// Declared by `dart:html`. Use `List<String>? types;` on `DataTransfer`.
  List<String>? types;

}
