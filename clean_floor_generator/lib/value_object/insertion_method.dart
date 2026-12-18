import 'package:clean_floor_generator/value_object/change_method.dart';

class InsertionMethod extends ChangeMethod {
  final String onConflict;

  InsertionMethod(
    super.methodElement,
    super.name,
    super.returnType,
    super.flattenedReturnType,
    super.parameterElement,
    super.entity,
    this.onConflict,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      super == other &&
          other is InsertionMethod &&
          runtimeType == other.runtimeType &&
          onConflict == other.onConflict;

  @override
  int get hashCode => super.hashCode ^ onConflict.hashCode;

  @override
  String toString() {
    return 'InsertionMethod{methodElement: $methodElement, name: $name, returnType: $returnType, flattenedReturnType: $flattenedReturnType, parameterElement: $parameterElement, entity: $entity, onConflict: $onConflict}';
  }
}
