import 'dart:html';

/// Use `CharacterData` from `dart:html` as a class type.
class CharacterData extends Node implements ChildNode, NonDocumentTypeChildNode {

  /// Declared by `dart:html`. Use `void after(Object nodes);` on `CharacterData`.
  void after(Object nodes);

  /// Declared by `dart:html`. Use `void appendData(String data);` on `CharacterData`.
  void appendData(String data);

  /// Declared by `dart:html`. Use `void before(Object nodes);` on `CharacterData`.
  void before(Object nodes);

  /// Declared by `dart:html`. Use `String? data;` on `CharacterData`.
  String? data;

  /// Declared by `dart:html`. Use `void deleteData(int offset, int count);` on `CharacterData`.
  void deleteData(int offset, int count);

  /// Declared by `dart:html`. Use `void insertData(int offset, String data);` on `CharacterData`.
  void insertData(int offset, String data);

  /// Declared by `dart:html`. Use `int? length;` on `CharacterData`.
  int? length;

  /// Declared by `dart:html`. Use `Element? nextElementSibling;` on `CharacterData`.
  Element? nextElementSibling;

  /// Declared by `dart:html`. Use `Element? previousElementSibling;` on `CharacterData`.
  Element? previousElementSibling;

  /// Declared by `dart:html`. Use `void replaceData(int offset, int count, String data);` on `CharacterData`.
  void replaceData(int offset, int count, String data);

  /// Declared by `dart:html`. Use `String substringData(int offset, int count);` on `CharacterData`.
  String substringData(int offset, int count);

}
