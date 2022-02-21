import 'package:floor/floor.dart';
import 'package:flutter_clean_architecture/src/domain/entities/source.dart';

class SourceTypeConverter extends TypeConverter<Source, String> {
  @override
  Source decode(String? databaseValue) {
    List<String> results = databaseValue?.split(',') ?? const ['non', 'non'];
    return Source(id: results.first, name: results.last);
  }

  @override
  String encode(Source value) {
    String result = '${value.id}, ${value.name}';
    return result;
  }
}
