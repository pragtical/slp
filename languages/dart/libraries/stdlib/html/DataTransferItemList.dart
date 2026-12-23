import 'dart:html';

/// Use `DataTransferItemList` from `dart:html` as a class type.
class DataTransferItemList {

  /// Declared by `dart:html`. Use `DataTransferItem? add(dynamic data_OR_file, [ String? type ]);` on `DataTransferItemList`.
  DataTransferItem? add(dynamic data_OR_file, [ String? type ]);

  /// Declared by `dart:html`. Use `DataTransferItem? addData(String data, String type);` on `DataTransferItemList`.
  DataTransferItem? addData(String data, String type);

  /// Declared by `dart:html`. Use `DataTransferItem? addFile(File file);` on `DataTransferItemList`.
  DataTransferItem? addFile(File file);

  /// Declared by `dart:html`. Use `void clear();` on `DataTransferItemList`.
  void clear();

  /// Declared by `dart:html`. Use `DataTransferItem item(int index);` on `DataTransferItemList`.
  DataTransferItem item(int index);

  /// Declared by `dart:html`. Use `int? length;` on `DataTransferItemList`.
  int? length;

  /// Declared by `dart:html`. Use `DataTransferItem operator [](int index);` on `DataTransferItemList`.
  DataTransferItem operator [](int index);

  /// Declared by `dart:html`. Use `void remove(int index);` on `DataTransferItemList`.
  void remove(int index);

}
