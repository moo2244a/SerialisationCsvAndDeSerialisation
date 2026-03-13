import 'csv_decode.dart';
import 'csv_encode.dart';

main() {
  final String csv = """
name,age,email,phone
mohamed,15,moo22,0102
elsayed,52,moo2244a@gmail.com,010253654""";
  CsvDecode csvDecode = CsvDecode();
  final decoding = csvDecode.decoding(csv);
  print(decoding);
  CsvEncode csvEncode = CsvEncode();

  print(csvEncode.encoding(decoding));
}
