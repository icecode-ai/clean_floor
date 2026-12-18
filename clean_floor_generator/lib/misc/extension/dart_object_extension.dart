import 'package:analyzer/dart/constant/value.dart';
import 'package:analyzer/dart/element/type.dart';
import 'package:clean_floor_annotation/clean_floor_annotation.dart';

extension DartObjectExtension on DartObject {
  /// get the String representation of the enum value,
  /// or `null` if the enum was not valid
  String? toEnumValueString() {
    final InterfaceType interfaceType = type as InterfaceType;
    final String enumName = interfaceType.getDisplayString();

    final String? enumValue = getField('_name')?.toStringValue();
    if (enumValue == null) {
      return null;
    }

    return '$enumName.$enumValue';
  }

  /// get the ForeignKeyAction this enum represents,
  /// or the result of `null` if the enum did not contain a valid value
  ForeignKeyAction? toForeignKeyAction() {
    final int? enumIndex = getField('index')?.toIntValue();

    return enumIndex != null ? ForeignKeyAction.values[enumIndex] : null;
  }
}
