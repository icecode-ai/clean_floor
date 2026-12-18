import 'package:clean_floor_annotation/clean_floor_annotation.dart'
    as annotations;
import 'package:clean_floor_generator/misc/constants.dart';
import 'package:clean_floor_generator/misc/type_utils.dart';
import 'package:clean_floor_generator/processor/error/view_processor_error.dart';
import 'package:clean_floor_generator/processor/queryable_processor.dart';
import 'package:clean_floor_generator/value_object/view.dart';

class ViewProcessor extends QueryableProcessor<View> {
  final ViewProcessorError _processorError;

  ViewProcessor(super.classElement, super.typeConverters)
    : _processorError = ViewProcessorError(classElement);

  @override
  View process() {
    final fields = getFields();
    return View(
      classElement,
      _getName(),
      fields,
      _getQuery(),
      getConstructor(fields),
    );
  }

  String _getName() {
    return classElement
            .getAnnotation(annotations.DatabaseView)
            ?.getField(AnnotationField.viewName)
            ?.toStringValue() ??
        classElement.displayName;
  }

  String _getQuery() {
    final query = classElement
        .getAnnotation(annotations.DatabaseView)
        ?.getField(AnnotationField.viewQuery)
        ?.toStringValue();

    if (query == null || !(query.isSelectQuery || query.isCteWithSelect)) {
      throw _processorError.missingQuery;
    }
    return query;
  }
}

extension on String {
  bool get isSelectQuery => toLowerCase().trimLeft().startsWith('select');

  /// whether the string is a common table expression
  /// followed by a `SELECT` query
  bool get isCteWithSelect {
    final lowerCasedString = toLowerCase();
    return lowerCasedString.trimLeft().startsWith('with') &&
        'select'.allMatches(lowerCasedString).length >= 2;
  }
}
