import 'serialization.dart';

class CsvEncode implements Serialization {
  @override
  String encoding(List<List<String>> csvString) {
    String sumString = "";
    for (var rows in csvString) {
      for (var elementIndex = 0; elementIndex < rows.length; elementIndex++) {
        sumString += rows[elementIndex];
        if (elementIndex != rows.length - 1) {
          sumString += ",";
        } else {
          sumString += "\n";
        }
      }
    }
    return sumString;
  }
}
