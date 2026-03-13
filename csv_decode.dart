import 'deserialization.dart';

class CsvDecode implements Deserialization {
  @override
  List<List<String>> decoding(String deserializationString) {
    final rows = deserializationString.split("\n");

    List<List<String>> rowsOfelement = [];
    for (var element in rows) {
      rowsOfelement.add(element.split(","));
    }
    return rowsOfelement;
  }
}
