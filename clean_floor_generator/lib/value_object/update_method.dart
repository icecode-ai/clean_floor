import 'package:clean_floor_generator/value_object/change_method.dart';

class UpdateMethod extends ChangeMethod {
  final String onConflict;

  UpdateMethod(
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
          other is UpdateMethod &&
          runtimeType == other.runtimeType &&
          onConflict == other.onConflict;

  @override
  int get hashCode => super.hashCode ^ onConflict.hashCode;

  @override
  String toString() {
    return 'UpdateMethod{methodElement: $methodElement, name: $name, returnType: $returnType, flattenedReturnType: $flattenedReturnType, parameterElement: $parameterElement, entity: $entity, onConflict: $onConflict}';
  }
}
