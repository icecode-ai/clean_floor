import 'package:clean_floor_generator/misc/extension/string_extension.dart';
import 'package:clean_floor_generator/writer/writer.dart';
import 'package:code_builder/code_builder.dart';

class TypeConverterFieldWriter extends Writer {
  final String _typeConverterName;

  TypeConverterFieldWriter(String typeConverterName)
    : _typeConverterName = typeConverterName;

  @override
  Spec write() {
    return Field(
      (builder) => builder
        ..name = '_${_typeConverterName.decapitalize()}'
        ..modifier = FieldModifier.final$
        ..assignment = Code('$_typeConverterName()'),
    );
  }
}
